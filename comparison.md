# Team vs. Single Prompt — Comparison

Both runs got the same request and the same client facts (`brief/client-brief.md` = `baseline/prompt.md`).
**Single prompt:** one Claude Code session with one prompt and no follow-ups (`baseline/run-stats.md`).
**Agency team:** 6 agents in Herdr (3 Claude Code + 3 Codex), coordinated by the Account Manager, with 2 review rounds.

## Scorecard (same rubric the critic uses, 1–5)

The scores below come from a separate QA pass that checked both outputs with the same scripts. They are not the critic's self-grading. (For reference, the critic's own round-2 scores for the team were 4/5/5/4/5/5 = 28.)

| Area | Single prompt | Agency team | Evidence |
|---|---|---|---|
| Research usefulness | 3 | 4 | Baseline states numbers as facts ("~27,000 students", "42% Hispanic/Latino") with 0 "(estimate)" labels. Team memo has 745 words in all 7 required sections, 11 "(estimate)" labels, and pricing bands tied to personas. |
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
| Dietary tags accurate | ⚠️ One snack is "cotija cheese (or nutritional yeast to keep it VG)", so VG depends on a swap | ✅ Chicken bowls are not VG; desserts use coconut cream |
| Text contrast ≥ 4.5:1 | ❌ White on brand orange (#FF7A00) = 2.61:1 (hero, price pills) | ✅ Body 14.25:1, muted 6.75:1, buttons 8.55:1 (gold-on-pink 2.71:1 was caught in round 1 and fixed) |
| No horizontal scroll at 375px | ✅ | ✅ after revision. Round 1 had 190px overflow, which the critic caught (R1-02). |
| Site menu matches menu file exactly | Not verifiable: menu is hand-written HTML, with no data file | ✅ `menu.json` is embedded and rendered by JS |
| Weekly schedule matches brief | ✅ | ✅ |
| Placeholder text found | 0 | 0 |
| Hex colors outside `:root` | 23 | 0 |
| Critic issues: round 1 → fixed in round 2 | n/a | 9 found (3 high, 3 medium, 3 low) → **9 fixed**. Round 2 found 1 new medium + 1 low; stopped at the 2-round cap. |
| Wall-clock time | ~13 min | ~25 min (01:56 → 02:21) |
| Tokens processed (incl. cache reads) | ~0.53M | ~6.1M (Claude ~4.7M, Codex ~1.4M) |
| Output tokens | ~58k | ~95k |
| Boss input needed | 1 prompt | 1 kickoff + 1 decision at the review cap |
| `index.html` size | 55 KB | 33 KB |

## Screenshots

| | Single prompt | Agency team |
|---|---|---|
| Laptop, first screen | ![](docs/compare/baseline-laptop-top.png) | ![](docs/compare/team-laptop-top.png) |
| Phone, first screen | ![](docs/compare/baseline-phone-top.png) | ![](docs/compare/team-phone-top.png) |
| Phone, menu | ![](docs/compare/baseline-phone-menu.png) | ![](docs/compare/team-phone-menu.png) |

Full-page shots: `baseline/output/screenshots/` and `output/site/screenshots/` (desktop, tablet, mobile).

## What the team did better
- **It caught its own mistakes.** The first website draft had invisible white-on-white text, 190px of sideways scroll on phones, and failed contrast. The critic found all of these by running scripts, and they were fixed before delivery. The single prompt has no second look, so its bugs shipped (overlapping hero text, $2/$4 items outside the brief's range, white-on-orange contrast at 2.61:1).
- **The deliverables fit together.** The designer's `brand.json` tokens and the menu writer's `menu.json` feed straight into the site, so colors, fonts and prices can't drift. The baseline's menu page contradicts its own "All items $5–$14" line.
- **The brand is more distinctive.** Specialist instructions ("no plain orange-on-white", "make it ownable") produced a retro postcard identity. The single prompt defaulted to an orange gradient.
- **The research is more honest.** The team researcher labeled every invented number as an estimate. The baseline presented enrollment and demographic figures as facts.
- **The process left an audit trail.** Task files, `status.md`, and two review files show who did what and what changed between rounds.

## What the team did worse (be honest)
- **Slower and much more expensive:** about 2× the wall-clock time and about 11× the tokens processed (mostly agents re-reading shared files and role instructions).
- **Not fully approved:** the 2-round cap ended with one medium tablet issue (R2-01) still open. The phone and laptop views are fine.
- **Setup overhead:** it needed WSL, Herdr, two CLIs and two logins. Codex 0.172 had removed `--full-auto`, and a Codex hook-review dialog silently ate the first prompt until it was trusted.
- **Tool limits leaked into roles:** the Codex sandbox couldn't launch Chromium, so the web developer never saw its own screenshots. The critic had to run them, which is why round 1 found layout bugs a careful developer would have caught.
- **Parallelism cost consistency:** the menu ran in parallel with the brand, so the menu writer used a fallback voice before `brand.json` existed.
- **The baseline wrote more:** its research and brand guide were longer and more polished in tone. The extra length just wasn't checked.

## Conclusion
The single prompt was faster and cheaper and produced a good-looking first draft, but nobody checked it, and it shipped with factual, pricing and accessibility errors. The agency team cost about 2× the time and about 11× the tokens, but its separate critic caught 9 real problems and got them fixed, and its structured handoffs kept the brand, menu and site consistent. For a client-facing launch kit, the review loop was worth the cost. For a quick draft, one prompt is enough.
