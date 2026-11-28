# Team vs. Single Prompt — Comparison

Both runs got the same request and the same client facts (`brief/client-brief.md` = `baseline/prompt.md`).
**Single prompt:** one Claude Code session with one prompt and no follow-ups (`baseline/run-stats.md`).
**Agency team:** 6 agents in Herdr (3 Claude Code + 3 Codex), coordinated by the Account Manager, with 2 review rounds.

> **Limitation: the models differed.** The baseline ran on Claude Sonnet 4.6. The team's Claude agents ran on Opus 5.5 and its
> Codex agents on GPT-5.6-Luna. Part of the quality gap may come from the models rather than the teamwork, and it is one run of each.

## Scorecard (same rubric the critic uses, 1–5)

The scores below are Claude's judgment, informed by scripted checks and screenshots. Claude also helped set up this project, so they are not independent. (For reference, the critic's own round-2 scores for the team were 4/5/5/4/5/5 = 28.)

| Area | Single prompt | Agency team | Evidence |
|---|---|---|---|
| Research usefulness | 3 | 4 | Baseline states numbers as facts ("~27,000 students", "42% Hispanic/Latino") with 0 "(estimate)" labels. Team memo has 745 words in all 7 required sections, 6 "(estimate)" labels, and pricing bands tied to personas. |
| Brand distinctiveness | 3 | 5 | Baseline uses an orange gradient with a Pacifico script, a common "summer" look. Team has a retro postcard concept (Mango Gold / Tango Pink / Plum Ink, Shrikhand + DM Sans) and a sunburst mango mark. |
| Menu clarity & pricing | 3 | 5 | Baseline header says "All items $5–$14", but it lists a $2 water and a $4 limeade. Team has 12 items, all $5–$14, 2 combos with correct savings, and accurate tags. |
| Website visual polish | 3 | 4 | Baseline hero tagline overlaps the "g" in the logo text, and the white-on-orange hero fails contrast. Team: R2-01 is still open (cramped catering form at 768px), and the decorative dots crowd the phone headline. |
| Website mobile experience | 4 | 4 | Neither has horizontal scroll at 375px. Baseline shows one menu card per screen (lots of scrolling). Team has menu category chips and compact rows. |
| Cross-deliverable consistency | 3 | 5 | Baseline has 23 hex colors hard-coded outside `:root`, and its menu contradicts its own price claim. Team site renders `menu.json` directly, has 0 stray hex codes, and its schedule matches the brief. |
| **Total /30** | **19** | **27** | |

## Objective checks

| Check | Single prompt | Agency team |
|---|---|---|
| Menu file valid & every price $5–$14 | ❌ No structured menu file. `menu.md` has a $2 Bottled Water and a $4 Coconut Limeade. | ✅ `menu.json` valid; 12 items, $5.00–$14.00 |
| Combo savings math correct | n/a (no combos offered) | ✅ Campus Tango saves $2.50, Weekend Mango Run saves $2.00, both recomputed |
| Dietary tags accurate | No clear error found (the cotija snack is tagged V, not VG) | ✅ Chicken bowls are not VG; desserts use coconut cream |
| Text contrast ≥ 4.5:1 | ❌ White on brand orange (#FF7A00) = 2.61:1 (hero, price pills) | ✅ for the main pairs checked: body 14.25:1, muted 6.75:1, gold buttons 8.55:1, pink buttons 4.89:1 (gold-on-pink 2.71:1 was caught in round 1 and fixed) |
| No horizontal scroll at 375px | ✅ | ✅ after revision. Round 1 had 190px overflow at every width (R1-03), first noticed by the Account Manager. |
| Site menu matches menu file exactly | ❌ `menu.md` lists a $2 Bottled Water that is not on the site | ✅ The embedded data equals `menu.json` exactly |
| Weekly schedule matches brief | ✅ | ✅ |
| Placeholder text found | 0 | 0 |
| Hex colors outside `:root` | 23 | 0 |
| Critic issues: round 1 → fixed in round 2 | n/a | 9 found (3 high, 3 medium, 3 low) → **9 fixed**. Round 2 found 1 new medium + 1 low; stopped at the 2-round cap. |
| Wall-clock time | ~13 min | ~25 min (01:56 → 02:21) |
| Tokens processed (approx., incl. cache reads) | ~0.53M | ~6.2M (Claude ~4.7M, Codex ~1.4M) |
| Output tokens (approx.) | ~58k | ~91k |
| Models | Sonnet 4.6 | Opus 5.5 (Claude agents), GPT-5.6-Luna (Codex agents) |
| Boss input needed | 1 prompt | 1 kickoff + 2 permission approvals + 1 decision at the review cap |
| `index.html` size | 55 KB | 33 KB |

## Screenshots

| | Single prompt | Agency team |
|---|---|---|
| Laptop, first screen | ![](docs/compare/baseline-laptop-top.png) | ![](docs/compare/team-laptop-top.png) |
| Phone, first screen | ![](docs/compare/baseline-phone-top.png) | ![](docs/compare/team-phone-top.png) |
| Phone, menu | ![](docs/compare/baseline-phone-menu.png) | ![](docs/compare/team-phone-menu.png) |

Full-page shots: `baseline/output/screenshots/` and `output/site/screenshots/` (desktop, tablet, mobile).

## What the team did better
- **It caught its own mistakes.** The first website draft had invisible white-on-white text, 190px of sideways scroll at every width, and failed contrast. The critic logged these with specific fixes (the Account Manager had already noticed the scroll), and all were fixed. The single prompt has no second look, so its bugs shipped (overlapping hero text, $2/$4 items outside the brief's range, white-on-orange contrast at 2.61:1).
- **The deliverables fit together.** The designer's `brand.json` tokens and the menu writer's `menu.json` feed straight into the site, which leaves less room for drift. The baseline's menu page contradicts its own "All items $5–$14" line.
- **The brand is more distinctive.** Specialist instructions ("no plain orange-on-white", "make it ownable") produced a retro postcard identity. The single prompt defaulted to an orange gradient.
- **The research flags more of its guesses.** The team memo has 6 "(estimate)" labels. The baseline presented enrollment and demographic figures as facts.
- **The process left an audit trail.** Task files, `status.md`, and two review files show who did what and what changed between rounds.

## What the team did worse (be honest)
- **Slower and much more expensive:** about 2× the wall-clock time and about 12× the tokens processed (mostly agents re-reading shared files and role instructions).
- **Not fully approved:** the 2-round cap ended with one medium tablet issue (R2-01) still open. The phone and laptop views are fine.
- **Setup overhead:** it needed WSL, Herdr, two CLIs and two logins. Codex 0.172 had removed `--full-auto`, and a Codex hook-review dialog silently ate the first prompt until it was trusted.
- **Tool limits leaked into roles:** the Codex sandbox couldn't launch Chromium, so the web developer never saw its own screenshots. The critic had to run them, which is why round 1 found layout bugs a careful developer would have caught.
- **Parallelism cost consistency:** the menu ran in parallel with the brand, so the menu writer used a fallback voice before `brand.json` existed.
- **The baseline wrote more:** its research memo was longer (919 vs 745 words). The team's brand guide was longer (1,368 vs 1,189).

## Conclusion
The single prompt was faster and cheaper and produced a good-looking first draft, but nobody checked it, and it shipped with pricing, consistency and contrast errors. The agency team cost about 2× the time and about 12× the tokens, and did not reach final approval, but its separate critic caught 9 real problems and got them fixed, and its structured handoffs kept the brand, menu and site consistent. For a client-facing launch kit, the review loop looks worth the cost, though the model difference means this run can't prove the team structure alone caused the gap. For a quick draft, one prompt is enough.
