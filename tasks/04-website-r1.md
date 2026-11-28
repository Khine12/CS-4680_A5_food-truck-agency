---
id: 04-website-r1
role: webdev
status: done
round: 2
depends_on: [02-brand-r1, 03-menu-r1]
inputs:
  - output/reviews/round-1.md
  - output/site/index.html
  - output/brand/brand.json
  - output/brand/brand-guide.md (updated pink-band text rule)
  - output/brand/logo.svg
  - output/brand/logo-mark.svg
  - output/menu.json (updated)
outputs:
  - output/site/index.html
  - output/site/screenshots/
notes: "Fixed R1-01 through R1-06, replaced redraws with the supplied inline brand SVGs, re-embedded the updated menu, and passed structural/token/contrast checks; screenshot runner remains blocked by the container Chromium sandbox."
verdict: ""
---

# Task: Website revision (round 1 feedback)

## Goal
Fix critic issues R1-01 through R1-06 in `output/site/index.html` and re-embed the updated `menu.json`, so the site is launch-ready on a phone and a laptop.

## Context (only what this role needs)
- The critic praised the palette, Shrikhand hero, menu tabs, token discipline, and the 28 KB size. Keep all of that.
- `output/menu.json` changed (mangonada moved to Sips, new footnote). Re-embed it exactly.
- `output/brand/brand-guide.md` now has a rule for text on Tango Pink bands. Follow it.
- Schedule must match the brief: Tue–Fri 11am–8pm near Cal Poly Pomona · Sat 8am–2pm Pomona Farmers Market · Sun Fairplex events.
- Your Codex sandbox could not launch Chromium last round. If `node scripts/screenshot.mjs` fails again, say so in `notes:`. The Account Manager and critic will run it.

## Deliverables
- `output/site/index.html` — fixed, still one self-contained file.
- `output/site/screenshots/` — re-generated if your environment allows.

## Acceptance criteria
- [ ] R1-01: Does every schedule card (including today) show day, place, and hours in `var(--color-text)` with ≥ 4.5:1 contrast?
- [ ] R1-02: Are all five catering form labels visible (`.form-card` text color = `var(--color-text)`) at 375px and 1280px?
- [ ] R1-03: Is the hero decoration clipped so that `node scripts/screenshot.mjs` reports `✓ no horizontal scroll` at 1280, 768, and 375px?
- [ ] R1-04: Are `output/brand/logo.svg` (hero) and `logo-mark.svg` (top bar, about, footer, signature) inlined as-is, with only hex values swapped for `var(--color-*)` and unique `<title>` ids?
- [ ] R1-05: Is no gold text on pink left, and does the spicy pill in pink sections stand out (≥ 3:1 against the section)?
- [ ] R1-06: Does the schedule grid lay out 6 cards without an orphan row, and does the footer include "Sun Fairplex events"?
- [ ] Is the embedded menu JSON identical to the updated `output/menu.json`?
- [ ] Do earlier passing checks still pass (no hex outside `:root`, no placeholder text, < 150 KB, reduced motion)?

## Out of scope
- Changing brand colors, fonts, or menu content; editing files outside `output/site/` and this task file.

## Revision issues (revision rounds only)
- R1-01 (high): Schedule text invisible (surface on surface). Add `color: var(--color-text)` to `.day-card`.
- R1-02 (high): Catering form labels invisible. Set `.form-card { color: var(--color-text); }`.
- R1-03 (high): 190px horizontal overflow from `.hero::before` (`right: -190px`). Add `overflow: clip` to `.hero`.
- R1-04 (medium): Site logos are redraws, not the brand SVGs. Inline the real logo.svg and logo-mark.svg.
- R1-05 (medium): Gold on pink is 2.71:1 (eyebrows, signature price), and the spicy pill disappears on pink. Use surface text and give the pill a plum background or surface border.
- R1-06 (medium): 6 cards in a 5-column grid orphans Sunday, and the footer drops Sunday. Fix the grid columns and add "Sun Fairplex events" to the footer.
