---
id: 05-review-r1
role: critic
status: done
round: 2
depends_on: [02-brand-r1, 03-menu-r1, 04-website-r1]
inputs:
  - output/reviews/round-1.md
  - brief/client-brief.md
  - output/ (everything)
  - roles/*.md
outputs:
  - output/reviews/round-2.md
notes: "Round 2: R1-01..R1-09 all fixed ✓. One new medium regression (R2-01: catering form Email/Guests only 89px wide at 768px) + one low (R2-02: cramped tablet schedule cards). Phone and desktop launch-ready. See output/reviews/round-2.md."
verdict: NEEDS_REVISION
---

# Task: Round 2 review of the Mango Tango launch kit

## Goal
Re-review every deliverable, verify each round-1 issue ID explicitly, and write `output/reviews/round-2.md` with scores and a final verdict.

## Context (only what this role needs)
- Revisions done: designer (R1-07), menu (R1-08, R1-09), webdev (R1-01 to R1-06).
- The web developer's sandbox still can't run Chromium. Run `node scripts/screenshot.mjs` yourself and look at all three PNGs.
- This is the last review round (hard cap: 2). Be strict and honest. Approve only if it is launch-ready.

## Deliverables
- `output/reviews/round-2.md` — format in `roles/critic.md`, with a fixed ✓ / still open ✗ line for every R1 issue.
- This task file: `status: done`, `verdict: APPROVED | NEEDS_REVISION`.

## Acceptance criteria
- [ ] Is every issue R1-01 to R1-09 listed as fixed ✓ or still open ✗, with the evidence you checked?
- [ ] Did you re-run JSON validation, screenshots (all 3 widths, PNGs viewed), combo math, contrast checks, and the stray-hex/placeholder grep?
- [ ] Did you check for regressions introduced by the revisions (new issues get IDs R2-NN)?
- [ ] Is the verdict `APPROVED` only if every high/medium issue is fixed and every score ≥ 4?

## Out of scope
- Fixing any work yourself; editing files other than `output/reviews/round-2.md` and this task file.
