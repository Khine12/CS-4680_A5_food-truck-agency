#!/usr/bin/env bash
# Builds the agency inside the CURRENT Herdr workspace: 5 worker agents in their
# own panes, then turns this pane into the Account Manager (coordinator).
#
# Run from a plain shell pane inside `herdr`, at the repo root:
#   ./scripts/launch-herdr.sh
#
# Needs: herdr, jq, claude (Claude Code), codex.
# Syntax follows herdr's bundled skill (`herdr --skill`). If a command errors on
# your version, run `herdr --skill` and adjust.
set -euo pipefail
cd "$(dirname "$0")/.."
ROOT="$PWD"
command -v jq >/dev/null || { echo "Please install jq first."; exit 1; }
[ -n "${HERDR_PANE_ID:-}" ] || { echo "Run this inside a herdr pane."; exit 1; }

split() { # split <target-pane> <right|down>  -> prints new pane id
  herdr pane split "$1" --direction "$2" --cwd "$ROOT" --no-focus | jq -r '.result.pane.pane_id'
}

ME="$HERDR_PANE_ID"
# Layout (2 rows x 3 columns):
#  [account-manager] [researcher] [designer]
#  [menu]            [webdev]     [critic]
P_RESEARCH=$(split "$ME" right)
P_DESIGN=$(split "$P_RESEARCH" right)
P_MENU=$(split "$ME" down)
P_WEB=$(split "$P_RESEARCH" down)
P_CRITIC=$(split "$P_DESIGN" down)

# Start named agents. Two different AI tools: Claude Code + Codex.
# Args after `--` go to the agent itself; they reduce approval pop-ups so the
# team can run without you clicking "allow" in every pane. Remove them if you
# prefer to approve each action by hand.
# acceptEdits only auto-approves file edits; the allowed Bash commands let the
# critic/designer run the checks (json.tool, contrast.py, screenshot.mjs) without stalling.
CLAUDE_ARGS=(--permission-mode acceptEdits --allowedTools "Bash(python3 *)" "Bash(node *)" "Bash(grep *)" "Bash(ls *)" "Bash(cat *)")
# Codex 0.172+ removed --full-auto. Sandbox writes to the project; never stop for approval
# (a failed command goes back to the agent instead of a pop-up).
CODEX_ARGS=(--sandbox workspace-write --ask-for-approval never)

herdr agent start researcher --kind codex  --pane "$P_RESEARCH" -- "${CODEX_ARGS[@]}"
herdr agent start designer   --kind claude --pane "$P_DESIGN"   -- "${CLAUDE_ARGS[@]}"
herdr agent start menu       --kind codex  --pane "$P_MENU"     -- "${CODEX_ARGS[@]}"
herdr agent start webdev     --kind codex  --pane "$P_WEB"      -- "${CODEX_ARGS[@]}"
herdr agent start critic     --kind claude --pane "$P_CRITIC"   -- "${CLAUDE_ARGS[@]}"

# Codex shows a "hook needs review" dialog until herdr's status hook is trusted once.
# Herdr reports that screen as idle, so the first task prompt would be silently lost.
sleep 3
for a in researcher menu webdev; do
  if herdr agent read "$a" --source visible --lines 60 | grep -qi "needs review"; then
    echo "!! Codex agent '$a' is showing a hook-review dialog."
    read -r -p "   Click its pane, choose to trust the herdr hook, then press Enter here... " _
  fi
done

herdr agent list

cat <<'EOF'

Team is up. This pane now becomes the Account Manager (Claude Code).
Paste this as your first message:

  You are the Account Manager. Read roles/account-manager.md and brief/client-brief.md.
  Your team is already running as herdr agents: researcher, designer, menu, webdev, critic.
  Plan the tasks, dispatch them with `herdr agent prompt`, and report back when the
  launch kit is approved.

EOF
# Coordinator may run herdr + read files without asking each time.
exec claude --permission-mode acceptEdits --allowedTools "Bash(herdr *)" "Bash(cat *)" "Bash(ls *)" "Bash(grep *)" "Bash(jq *)"
