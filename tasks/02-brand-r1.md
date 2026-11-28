---
id: 02-brand-r1
role: designer
status: done
round: 2
depends_on: [05-review]
inputs:
  - output/reviews/round-1.md
  - output/brand/brand-guide.md
  - output/brand/brand.json
outputs:
  - output/brand/brand-guide.md
notes: "R1-07 fixed: added gold-on-pink (2.71 ❌), surface-on-pink (4.89 ✅) and related rows, plus one rule (all text on Tango Pink = Paper #FFFDF7, gold only as decoration or on a plum chip); palette, fonts and logos unchanged."
verdict: ""
---

# Task: Brand guide revision (round 1 feedback)

## Goal
Fix critic issue R1-07 so the brand guide documents the gold/pink text pairing rules and the web build can't misuse them again.

## Context (only what this role needs)
- The critic found the site put Mango Gold text on Tango Pink bands (2.71:1, fails AA), because the guide never tested that pair.
- The palette, fonts, and logos were praised; do not change them.
- The web developer will build the next version from your updated guide.

## Deliverables
- `output/brand/brand-guide.md` — updated contrast table and a rule for text on Tango Pink.

## Acceptance criteria
- [x] R1-07: Does the contrast table include `primary` on `secondary` (2.71:1, marked ❌ never for text) and `surface` on `secondary` (4.89:1, ✅), verified with `python3 scripts/contrast.py`?
- [x] R1-07: Does the guide give one explicit approved rule for headings, eyebrows, and prices on Tango Pink bands?
- [x] Are `brand.json` colors, fonts, and both logo SVGs unchanged (or, if changed, still consistent with each other)?

## Out of scope
- Redesigning the palette, fonts, or logos; editing files outside `output/brand/` and this task file.

## Revision issues (revision rounds only)
- R1-07: The guide makes gold + pink the hero pairing but never tests gold text on pink (2.71:1). Add rows for primary-on-secondary (❌) and surface-on-secondary (✅), and one approved rule for headings/eyebrows on Tango Pink bands.
