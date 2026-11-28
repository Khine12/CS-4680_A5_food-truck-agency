# Verification Report — CS4680 Assignment 5 ("Your One-Person Company")

Reviewed: 2026-11-26 · Machine: Windows 11, Git Bash (MINGW64) + PowerShell · Repo is **not** a git repository yet.

Phases run: **1 (static) ✅ done · 2 (tools) ❌ failed · 3 (live Herdr smoke test) ⏭ skipped**, because Phase 2 failed and Herdr/Codex are not installed.

> **Final status, 2026-11-28, after Phase 3 + the full run + the baseline**
>
> | Req | Status | Evidence |
> |---|---|---|
> | R1 | PASS | Every `roles/*.md` has Job, Inputs, Outputs, Quality bar |
> | R2 | PASS | Boss talked only to the Account Manager (top-left pane) |
> | R3 | PASS | 6 agents in their own panes in one Herdr workspace, started by `scripts/launch-herdr.sh` |
> | R4 | PASS | Claude Code 2.1.332 (AM, designer, critic) + Codex 0.172 (researcher, menu, webdev) |
> | R5 | PASS | `tasks/01-research.md` … `05-review.md`, one per role |
> | R6 | PASS | All 9 task files `status: done`; deliverables in `output/` |
> | R7 | PASS | Dispatch via `herdr agent prompt`; handoff only through files (`status.md` log) |
> | R8 | PASS | `roles/critic.md`, `output/reviews/round-1.md`, `round-2.md` |
> | R9 | PASS | Round 1 NEEDS_REVISION, 9 issues → `*-r1.md` revision tasks → round 2 verified all 9 fixed. Final verdict stayed NEEDS_REVISION (R2-01, R2-02 open) |
> | R10 | PASS | `baseline/output/*`, `baseline/run-stats.md`. Limitation: baseline used Sonnet 4.6, team used Opus 5.5 + GPT-5.6-Luna |
> | R11 | PASS | `comparison.md` scorecard, objective checks, better/worse, conclusion. Scores are Claude's judgment, not independent |
> | R12 | READY | Public repo; 1:49 demo video: https://youtu.be/LnF6KtQoTGI. Submitting the links on the course site is the remaining step |
>
> The Phase 3 smoke test passed (Codex agent wrote `tasks/99-smoke.md` = `status: done`, then it was cleaned up). It found one issue: a Codex hook-review dialog that Herdr reports as idle, which silently ate the first prompt. That is fixed by trusting the hook once, and `launch-herdr.sh` now detects that dialog.

> **Update 2026-11-28: Phase 2 re-run in WSL Ubuntu 26.04**
> - Installed: herdr 0.9.5, Claude Code 2.1.332, codex-cli 0.172.0, Node v22.22.1, jq 1.8.1, Python 3, and Chromium system libs.
> - Every herdr command and the `.result.pane.pane_id` field in `launch-herdr.sh` and `account-manager.md` match `herdr --skill` ✅
> - `claude --permission-mode acceptEdits` and `--allowedTools` are valid ✅
> - **New high bug, fixed:** codex 0.172 rejects `--full-auto` ("unexpected argument"). It is replaced with `--sandbox workspace-write --ask-for-approval never`.
> - Fixes H1, H3, M1–M3, L1–L6 are applied (commit `709b7de`). The launch script is now executable, and `.gitattributes` forces LF line endings.
> - Still open: Playwright browser download and the 375px overflow test (need the Linux user account), and the Phase 3 smoke test (needs Codex login + a Herdr pane).

---

## 1. Requirement table

| Req | Status | Evidence | Fix needed |
|---|---|---|---|
| R1 ≥4 roles, each file has job / inputs / outputs / quality bar | **FAIL** (content is there, headings are missing) | 6 role files exist. Only `roles/account-manager.md:19` has a `## Job` heading; the 5 worker files have only a persona paragraph. `account-manager.md` has no `## Inputs` / `## Outputs`. `critic.md` has no `## Quality bar` (closest is `## Verdict rules`, line 56). `README.md:34` says every file has "job, inputs, outputs, quality bar, process, rules, done signal", which is false. | Add the missing headings (bug H1) |
| R2 One coordinator, the only agent the user talks to | **PASS** | `roles/account-manager.md:6`, `README.md:27`, `scripts/launch-herdr.sh:46-58` | — |
| R3 Herdr: each agent in its own pane, one workspace | **NOT YET** (blocked) | Design is in `launch-herdr.sh:25-42` (5 splits + 5 `agent start`). `herdr: command not found`, `HERDR_PANE_ID` unset. No Herdr command could be checked against `herdr --skill`. | Install Herdr, then re-run Phases 2–3 (bug H2) |
| R4 ≥2 AI tools (Claude Code + Codex) | **FAIL** (this machine) | Design uses both (`launch-herdr.sh:38-42`). `claude --version` → 2.1.195 ✅. `codex: command not found` ❌ | Install Codex CLI (bug H2) |
| R5 Coordinator writes one task file per role | **NOT YET** | Instructions are in `account-manager.md:22-23`, and the template is `templates/task-template.md`. `tasks/` holds only `.gitkeep`. | Full run |
| R6 Agents pick up tasks, save to output/, mark done | **NOT YET** | Every worker role has a "set `status: done`" step (e.g. `market-researcher.md:53`). `output/` is empty. Smoke test not run. | Full run + Phase 3 |
| R7 No copying between agents by hand | **NOT YET** (design PASS) | File-based handoff (`account-manager.md:50-62`, `README.md:58-59`). Not proven live. | Phase 3 / full run |
| R8 ≥1 reviewer checks others' work | **PASS** (design) | `roles/critic.md` reviews against every role's quality bar (lines 9-27) | Minor (bug L4) |
| R9 Work sent back & improved ≥1 time | **NOT YET** | A revision round is required by `account-manager.md:77` and `critic.md:57-59`. `output/reviews/round-1.md` does not exist. | Full run |
| R10 Same request to a single AI in one prompt | **NOT YET** + fixes | `baseline/prompt.md` exists, but it leaves out some brief facts (bug M1) and has a save-path bug (bug M2). No `baseline/output/`. | Fix prompt, then run baseline |
| R11 Results compared, better/worse explained | **NOT YET** | `comparison.md` is an empty template (lines 9-45) | Fill after both runs |
| R12 GitHub repo link + 1–2 min video | **NOT YET / FAIL** | The folder is not a git repo. `README.md:85` has a placeholder `<this repo>`. No video. | `git init`, push to GitHub, record video |

---

## 2. Bugs (ranked)

### High

**H1 — Role files are missing required section headings (R1).**
- `roles/market-researcher.md`, `brand-designer.md`, `menu-writer.md`, `web-developer.md`, `critic.md`: add `## Job` after the persona paragraph, with a 1–3 line job statement.
- `roles/account-manager.md`: add `## Inputs` (boss request, `brief/client-brief.md`, `templates/task-template.md`, task files, `output/reviews/*`) and `## Outputs` (`tasks/*.md`, `status.md`, `output/launch-summary.md`).
- `roles/critic.md`: add `## Quality bar` (every issue cites a file and a check that was run; ≥3 real issues in round 1, which `README.md:62` promises but `critic.md` never states; each fix is actionable without follow-up).
- Then either add a `## Done signal` to every file or change the wording in `README.md:34`.

**H2 — Required tools are missing on this machine.** `herdr`, `codex`, and `jq` are not found in Git Bash, PowerShell, or WSL (the only distro is `docker-desktop`). Herdr and the bash launcher assume a Unix shell. Most likely fix: install a WSL Ubuntu distro, then install herdr, codex, jq, node, python3 and Claude Code inside it, and run everything from there. Confirm that Herdr supports your platform first.

**H3 — Claude agents will stall on Bash approval prompts.** `launch-herdr.sh:35` uses `--permission-mode acceptEdits` (a valid flag, checked against `claude --help`). That mode auto-approves file edits only, not shell commands. The critic must run `python3`, `node`, and `grep` (`critic.md:20-24`), and the designer should run `contrast.py`. Each of these commands opens an approval dialog, which causes `agent_blocked`, and the coordinator is told to escalate those to you (`account-manager.md:64-66`). Fix in `scripts/launch-herdr.sh:35`:
```bash
CLAUDE_ARGS=(--permission-mode acceptEdits --allowedTools "Bash(python3 *)" "Bash(node *)" "Bash(grep *)" "Bash(ls *)" "Bash(cat *)")
```

**H4 — Playwright not installed, so `screenshot.mjs` crashes.** `Error: Cannot find module 'playwright'`, and there is no `node_modules/`. Because of this, the 500px overflow test could not run. By code review, the overflow logic (`screenshot.mjs:27`, `scrollWidth - innerWidth`) would report 125px at 375px. Fix: run `npm install && npx playwright install chromium` before the run, then re-run the test.

### Medium

**M1 — Baseline prompt is not the same set of facts (R10 fairness).** Compared with `brief/client-brief.md`:
- `:21` "College students **(cheap, fast, Instagram-able)**", and the baseline (`baseline/prompt.md:20`) drops the parenthetical
- `:26` "Budget: Tiny … **no paid services**", and the baseline (`:26`) keeps only "one static HTML file"
- `:28-32` the "Success =" criteria are missing entirely

Fix: paste the brief's Request, Client facts, and Success sections into `baseline/prompt.md` word for word.

**M2 — Baseline save path is wrong.** `baseline/prompt.md:3` says to open the session in `baseline/`, but `:28` says to save to `baseline/output/`, which would create `baseline/baseline/output/`. `:34` then runs the screenshot from the repo root. Fix: in `:3`, change "in `baseline/`" to "at the repo root".

**M3 — "Self-contained" contradicts the separate logo files.** `web-developer.md:16` says index.html is one self-contained file, and the brief says one static HTML file. But `:17` copies `logo.svg`/`logo-mark.svg` next to it, so the page would depend on external files. Fix: in `:17`, have the web developer inline both SVGs in `index.html` and drop the copy step.

**M4 — `python3` doesn't work on this Windows machine.** `python3` is the Microsoft Store stub (exit 49). `python scripts/contrast.py "#000000" "#FFFFFF"` gives `21.00:1 PASS AA` ✅. This only matters if you run natively on Windows; under WSL/Linux, `python3` is fine. If you stay on Windows, replace `python3` with `python` in `critic.md:20,23`, `menu-writer.md:58`, and `package.json:8`.

**M5 — Herdr command syntax is unverified.** `herdr --skill` could not run. These commands still need checking against it: `pane split <id> --direction right|down --cwd --no-focus`, the output field `.result.pane.pane_id` (`launch-herdr.sh:18`), `agent start <name> --kind codex|claude --pane <id> -- <args>` (`:38-42`), `agent prompt … --wait --timeout 120000`, `agent wait --timeout 1200000` (ms or s?), `agent read --source recent-unwrapped --lines 60`, `agent get`, and `agent list` (`account-manager.md:56-67`). Likewise, `codex --full-auto` (`launch-herdr.sh:36`) could not be checked.

### Low

- **L1** `account-manager.md:26` uses `needs_revision` (lowercase), but the critic writes `NEEDS_REVISION`. Make it uppercase.
- **L2** `account-manager.md:3` says the coordinator is the Herdr agent `account-manager`, but `launch-herdr.sh:58` just runs `exec claude` without registering it, so it may not show in `herdr agent list`. Reword to "runs in the root pane (not a named agent)".
- **L3** `menu-writer.md:55` "Every item has at least one tag check: is it really vegan?" is garbled. Split it into "Every item has ≥1 tag" and "Verify each VG/GF tag against the ingredients".
- **L4** `critic.md` never says how to pick `<N>` for `round-<N>.md`. Add "N = the `round` value in your task file".
- **L5** `README.md:29` lists the brand outputs without `logo-mark.svg`, which `brand-designer.md:17` produces.
- **L6** `launch-herdr.sh:58` uses the older `Bash(herdr:*)` pattern. Current help shows `Bash(git *)`. Switch to `"Bash(herdr *)"` to be safe.

**Consistency checks that passed:** agent names (`researcher/designer/menu/webdev/critic`) match across the 6 role files, the template, the README, and the launch script. Every output path is consumed by a downstream role: research.md → designer/menu/webdev; brand.json + logo SVGs → webdev; menu.json → webdev; brand-guide.md and menu.md → critic. Critic scorecard areas match `comparison.md`. `bash -n scripts/launch-herdr.sh` reports syntax OK. `contrast.py` math is correct.

---

## 3. Risks for the full run

1. **Approval stalls:** H3 for Claude agents. Codex `--full-auto` sandbox may block `npm`/Chromium launch, so the web developer may not be able to run screenshots inside its sandbox. Test this in Phase 3.
2. **Parallel brand + menu:** the menu writer reads `brand.json` voice "if it exists" (`menu-writer.md:12`). In parallel it usually won't exist yet, which causes voice drift and gives the critic an easy consistency issue.
3. **Timeouts:** `agent prompt --timeout 120000` may be too short if it waits for the task to finish rather than for acceptance, and units are unverified.
4. **Token cost:** the critic reads all roles plus all outputs and screenshots, twice. The web developer iterates on screenshots. Six concurrent agents in total.
5. **Manual inputs:** you must paste the kickoff message (`launch-herdr.sh:49-54`). Any `agent_blocked` goes to you by design.
6. **Revision ordering:** if brand changes in round 1, the web developer must be re-dispatched after the designer, and the coordinator instructions don't spell that out.

---

## 4. Your pre-submission checklist

- [ ] Install Herdr, Codex CLI, jq (and probably WSL Ubuntu). Re-run Phase 2 including `herdr --skill`, and fix any M5 mismatches
- [ ] `npm install && npx playwright install chromium`, then re-run the 500px overflow test
- [ ] Approve and apply fixes H1, H3, M1–M3 (+ M4 if staying on Windows, lows optional)
- [ ] Run the Phase 3 smoke test
- [ ] Full team run → `tasks/*.md`, `status.md`, `output/reviews/round-1.md` (NEEDS_REVISION) + `round-2.md`, `output/launch-summary.md`
- [ ] Baseline run → `baseline/output/*` + screenshots
- [ ] Fill in `comparison.md` and the README "Results" + screenshots
- [ ] `git init`, commit everything (including `tasks/`, `status.md`, `output/reviews/`), push to GitHub, and replace `<this repo>` in `README.md:85`
- [ ] Record a 1–2 minute demo video (Herdr panes running → review sent back → side-by-side results) and link it in the README
- [ ] Submit the repo link + video
