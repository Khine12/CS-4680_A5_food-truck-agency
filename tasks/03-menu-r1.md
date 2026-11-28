---
id: 03-menu-r1
role: menu
status: done
round: 2
depends_on: [05-review]
inputs:
  - output/reviews/round-1.md
  - output/menu.json
  - output/menu.md
  - output/brand/brand.json (voice section — now exists)
outputs:
  - output/menu.json
  - output/menu.md
notes: "Moved Classic Mangonada into Sips, corrected the sesame/nut allergen note, regenerated matching menu Markdown, and preserved approved pricing, tags, IDs, and combo math."
verdict: ""
---

# Task: Menu revision (round 1 feedback)

## Goal
Fix critic issues R1-08 and R1-09 in `output/menu.json` and regenerate `output/menu.md` to match.

## Context (only what this role needs)
- Prices, tags, and combo math all passed review; keep them.
- `output/brand/brand.json` now exists. Check that your blurbs and descriptions fit its `voice` do/don't lists, and adjust wording only if they clash.
- The website renders `menu.json` directly, so ids used by combos must not change.

## Deliverables
- `output/menu.json` and `output/menu.md` — same schema as before, kept in sync.

## Acceptance criteria
- [ ] R1-08: Is `classic-mangonada` in the `sips` category (Sips = 4 items, Street Snacks = 2), with its id unchanged?
- [ ] R1-09: Does the footnote read "No items contain nuts; Mango Sticky Rice contains sesame. Shared kitchen — ask us about allergens." (or equivalent and accurate)?
- [ ] Is `menu.json` still valid JSON (`python3 -m json.tool`), with combo `includes` ids that exist and savings still correct?
- [ ] Does `menu.md` match `menu.json` exactly?
- [ ] Is the copy consistent with the `voice` section of `brand.json`?

## Out of scope
- Changing prices, adding or removing items, or touching the website.

## Revision issues (revision rounds only)
- R1-08: Classic Mangonada is filed under "Street Snacks", not "Sips". Move it to `sips`, keep combo ids unchanged, and regenerate `menu.md`.
- R1-09: The footnote says "Nuts are listed", but no item has a nuts tag, and the sticky rice uses sesame. Replace it with an accurate allergen footnote and mirror it in `menu.md`.
