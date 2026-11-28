---
id: 05-review
role: critic
status: done
round: 1
depends_on: [04-website]
inputs:
  - brief/client-brief.md
  - output/ (everything)
  - roles/*.md (each role's quality bar)
outputs:
  - output/reviews/round-1.md
notes: "Round 1: 3 high (invisible schedule text, invisible form labels, 190px overflow), 3 medium (off-brand logos, gold-on-pink contrast, schedule grid/footer Sunday), 3 low. See output/reviews/round-1.md."
verdict: NEEDS_REVISION
---

# Task: Round 1 review of the Mango Tango launch kit

## Goal
Review every deliverable in `output/` against the brief and each role's quality bar, and write `output/reviews/round-1.md` with scores, numbered issues, and a verdict.

## Context (only what this role needs)
- Success = the boss can show the site on a phone proudly, read every price on the menu, and see the same colors/fonts/voice across every deliverable.
- Must-haves: weekly schedule, menu with V/VG/GF/spicy tags, catering inquiry, Instagram `@mangotango.truck`.
- Prices $5–$14; one static HTML file, no paid services.
- Vibe: bright, sunny, playful, a little retro; NOT generic "Mexican restaurant" clip-art.
- This is round 1: be strict. First drafts have real problems — look hardest at website visuals and mobile.

## Deliverables
- `output/reviews/round-1.md` — format in `roles/critic.md`.
- This task file: `status: done`, `verdict: APPROVED | NEEDS_REVISION`.

## Acceptance criteria
- [ ] Did you actually run: JSON validation on both JSON files, `node scripts/screenshot.mjs` (and look at the PNGs), combo-math recheck, `scripts/contrast.py` on text/bg and button colors, and a grep for stray hex / lorem / TODO?
- [ ] Does every issue have an ID (R1-NN), owner role, severity, file, problem, and a required fix concrete enough to do without asking?
- [ ] Are scores consistent with issues (no 5 in an area with a high-severity issue)?
- [ ] Did you check cross-deliverable consistency (tagline, colors, voice, site menu = `menu.json`, site schedule = brief)?
- [ ] Is the verdict `NEEDS_REVISION` if any high or medium issue exists?

## Out of scope
- Fixing any work yourself; editing any file other than `output/reviews/round-1.md` and this task file.
