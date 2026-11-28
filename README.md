# 🥭 Fresh Wheels Studio — a One-Person Food Truck Launch Agency

**CS4680 Prompt Engineering · Assignment 5 · Khine Zar Hein**

I'm the boss. A team of six AI agents — running side by side in **Herdr** with **Claude Code** and
**Codex** — launches a brand-new food truck, **Mango Tango**, from a one-paragraph request:
market research → brand kit → menu → a polished one-page website, with a strict creative director
sending work back until it's good.

🌐 **Live website (agency team):** <https://khine12.github.io/CS-4680_A5_food-truck-agency/output/site/>  
🧪 **Live website (single-prompt baseline):** <https://khine12.github.io/CS-4680_A5_food-truck-agency/baseline/output/>  
🎬 **Demo video:** <https://youtu.be/LnF6KtQoTGI> · 📊 **Results:** [comparison.md](comparison.md)

_Mango Tango and Rosa are fictional, made for a class project. The catering form does not send anything._

| Team result (laptop) | Team result (phone) |
|---|---|
| ![laptop](docs/compare/team-laptop-top.png) | ![phone](docs/compare/team-phone-top.png) |

---

## 1. Scenario

Small food-truck owners need a brand, a menu, and a website before opening day, but can't afford
an agency. That work naturally splits into specialists who depend on each other, and quality is
easy to see — which makes it a good test of whether a coordinated team beats one big prompt.

## 2. The team

| # | Role | AI tool | Instruction file | Delivers |
|---|---|---|---|---|
| 0 | **Account Manager** (coordinator — the only one I talk to) | Claude Code | [`roles/account-manager.md`](roles/account-manager.md) | `tasks/*.md`, `status.md`, `output/launch-summary.md` |
| 1 | Market Researcher | Codex | [`roles/market-researcher.md`](roles/market-researcher.md) | `output/research.md` |
| 2 | Brand Designer | Claude Code | [`roles/brand-designer.md`](roles/brand-designer.md) | `output/brand/brand.json`, `logo.svg`, `logo-mark.svg`, `brand-guide.md` |
| 3 | Menu Writer | Codex | [`roles/menu-writer.md`](roles/menu-writer.md) | `output/menu.json`, `menu.md` |
| 4 | Web Developer | Codex | [`roles/web-developer.md`](roles/web-developer.md) | `output/site/index.html` + screenshots |
| 5 | **Creative Director / Critic** (reviewer) | Claude Code | [`roles/critic.md`](roles/critic.md) | `output/reviews/round-N.md` |

Every instruction file has the same core sections: **job, inputs, outputs, quality bar**, plus process and rules.

## 3. Workflow

```
 Boss (me)
   │  one request
   ▼
 Account Manager ── writes tasks/01..05.md ── dispatches via `herdr agent prompt`
   │
   ├─► Researcher ──► research.md
   │        ├──────────────► Brand Designer ──► brand.json + logo.svg ─┐
   │        └──────────────► Menu Writer    ──► menu.json             ─┤  (parallel)
   │                                                                     ▼
   │                                              Web Developer ──► index.html
   │                                                                     ▼
   │                                              Critic ──► round-1.md: NEEDS_REVISION
   │                                                   │
   │◄──────────── revision tasks (*-r1.md) ◄───────────┘
   │  re-dispatch → fixes → Critic round 2 → APPROVED
   ▼
 launch-summary.md → Boss
```

- **Handoff is file-based.** Task files carry `status: todo → in_progress → done`. Agents read each
  other's outputs from `output/`; nothing is copy-pasted by hand.
- **Coordinator drives the team** with `herdr agent prompt`, `herdr agent wait`, and `herdr agent read`
  (each worker is a named Herdr agent: `researcher`, `designer`, `menu`, `webdev`, `critic`).
- **Review loop:** the critic must return at least 3 real issues in round 1; work is revised; round 2
  verifies each issue ID. Hard cap of 2 rounds.

## 4. Prompt-engineering techniques used

| Technique | Where |
|---|---|
| Role / persona prompting | Every `roles/*.md` opens with a specific expert identity |
| Structured output schemas | `brand.json` and `menu.json` schemas; review table format |
| Few-shot good vs. bad examples | Menu descriptions, task-file quality bar |
| Explicit acceptance criteria / checklists | Every task file; visual quality bar for web dev |
| Decomposition + dependency graph | Account Manager splits the request into ordered tasks |
| Plan-then-act | Web dev writes a 5-line plan before coding |
| Self-verification with tools | JSON validation, contrast script, screenshots before marking done |
| Separation of generator and critic | Critic reviews against the other roles' own quality bars |
| Constraints & scope limits | "Out of scope" + "only edit these files" in every role |
| Context minimization | Coordinator passes only the 3–5 facts each role needs |

## 5. Run it

**Requirements:** [Herdr](https://herdr.dev), Claude Code, Codex CLI, Node 18+, Python 3, `jq`.
On Windows, run everything inside WSL Ubuntu (`wsl --install -d Ubuntu`). The first time you start Codex,
trust Herdr's status hook once, or Codex's hook-review dialog swallows the first prompt.

```bash
git clone https://github.com/Khine12/CS-4680_A5_food-truck-agency.git food-truck-agency && cd food-truck-agency
npm install                     # installs Playwright for screenshots
npx playwright install chromium
herdr                           # start herdr, then open a workspace (ctrl+b, shift+n)
./scripts/launch-herdr.sh       # splits 5 panes, starts 5 named agents, then turns
                                # this pane into the Account Manager (Claude Code)
```

The script prints the first message to paste into the Account Manager:

> You are the Account Manager. Read `roles/account-manager.md` and `brief/client-brief.md`.
> Your team is already running as herdr agents: researcher, designer, menu, webdev, critic.
> Plan the tasks, dispatch them with `herdr agent prompt`, and report back when the
> launch kit is approved.

After the run, **commit `tasks/`, `status.md`, and `output/reviews/`** — they are the evidence
of the handoff and the review loop.

**Baseline:** follow [`baseline/prompt.md`](baseline/prompt.md) — same request, one prompt, one AI.

## 6. Results

| | Single prompt | Agency team |
|---|---|---|
| Score (critic rubric, /30; Claude's judgment) | 19 | **27** |
| Models | Sonnet 4.6 | Opus 5.5 + GPT-5.6-Luna |
| Final verdict | not reviewed | NEEDS_REVISION (1 medium, 1 low open) |
| Prices within $5–$14 | ❌ $2 and $4 items | ✅ all 12 items |
| Text contrast ≥ 4.5:1 | ❌ 2.61:1 white on orange | ✅ |
| Issues caught before delivery | 0 (no review) | 9 found in round 1 → 9 fixed |
| Time · tokens processed | ~13 min · ~0.5M | ~25 min · ~6.2M |

**What happened in the run** (evidence in [`tasks/`](tasks/), [`status.md`](status.md), [`output/reviews/`](output/reviews/)):
1. The Account Manager wrote 5 task files and dispatched them with `herdr agent prompt`. Brand and menu ran in parallel.
2. **Round 1:** the critic ran the checks and returned `NEEDS_REVISION` with 9 issues, including invisible
   white-on-white text, 190px of sideways scroll at every width, and failed contrast.
3. The Account Manager created revision tasks (`*-r1.md`), and the designer, menu writer, and web developer fixed all 9.
4. **Round 2:** all 9 were verified as fixed. One new medium issue (catering form cramped at 768px tablet width)
   was left open at the 2-round cap, and that is reported honestly in [`output/launch-summary.md`](output/launch-summary.md).

**Takeaway:** the single prompt was faster and cheaper but shipped unchecked errors. The team cost about 2× the time and
about 12× the tokens, but its critic caught real problems that then got fixed, and its JSON handoffs kept brand, menu, and site consistent.
**Limitation:** the two runs used different models, so the gap can't be credited to the team structure alone.
Full scorecard, screenshots, and the honest "worse" list are in [`comparison.md`](comparison.md).

## Repo map

```
brief/        client brief (the boss's request)
roles/        one instruction file per agent
templates/    task file template
tasks/        task files the coordinator writes (filled during the run)
output/       all deliverables + reviews
baseline/     single-prompt prompt + its output
scripts/      herdr launcher, screenshot + contrast checkers
status.md     live status board
comparison.md team vs. single-prompt scorecard
```
