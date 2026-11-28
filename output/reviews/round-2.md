# Review — Round 2
Verdict: NEEDS_REVISION

All nine round-1 issues are fixed. The verdict is held back by **one new medium regression at tablet width (R2-01)**: the 2-column catering form gets squeezed so the Email and Guests fields are 89px wide. It's a two-line CSS fix. Phone (375px) and desktop (1280px) are launch-ready.

## What I actually ran
- `python3 -m json.tool` on `output/menu.json` and `output/brand/brand.json` → both valid.
- `node scripts/screenshot.mjs` → **✓ no horizontal scroll** at 1280 / 768 / 375. Viewed `desktop.png`, `tablet.png` and `mobile.png` in full. Then ran a separate Playwright pass at 768×1024 that screenshotted `#schedule .schedule-grid` and `#catering-form` and measured input widths (`name 178px, email 89px, date 178px, guests 89px`).
- Combo math recomputed from `menu.json`: Campus Tango 5.00 + 6.00 + 6.50 = 17.50 − 15.00 = **2.50 ✓**. Weekend Mango Run 7.50 + 9.00 + 13.00 = 29.50 − 27.50 = **2.00 ✓**. 12 items, all $5.00–$14.00, all ending .00/.50 ✓. 1 signature item ✓.
- Menu JSON embedded in `index.html` == `output/menu.json` (Python deep compare) ✓. `menu.md` matches (Mangonada under Sips, new allergen note) ✓.
- `scripts/contrast.py`: surface on secondary **4.89:1** ✓ (pink-band eyebrows, price, body). Plum on gold **8.55:1** ✓ (today card). Plum on surface **15.40:1** ✓ (schedule cards, form labels). Surface on plum **15.40:1** ✓ (spicy pill on pink). Gold on plum **8.55:1** ✓ (footer link). Secondary on background **4.52:1** ✓ (eyebrows on cream; passes, with little margin).
- Grep `lorem|todo|your text` → none ✓. Hex codes outside `:root` → none ✓. Duplicate `id` attributes → none ✓ (5 inline SVGs, each with a unique `<title>` id). File size 32.6 KB ✓.

## Round-1 issues
- **R1-01: fixed ✓.** `.day-card` now sets `color: var(--color-text)` (line 100). All six cards show day, place and hours at all three widths, and the Sat "today" card is plum on gold (8.55:1).
- **R1-02: fixed ✓.** `.form-card` now sets `color: var(--color-text)` (line 110). Name / Email / Date / Guests / "Tell us about it" labels show at 375, 768 and 1280.
- **R1-03: fixed ✓.** `.hero { overflow: clip }` (line 55). The screenshot script reports no horizontal scroll at any width, and the pink bands run full-bleed in `desktop.png`.
- **R1-04: fixed ✓.** The page's SVG paths match the brand files: the leaf path (`M240 148…`) appears in all 5 marks, the sunburst in the hero and in 4 marks, and the hero wordmark is the `logo.svg` artwork. The top bar, signature, about and footer marks are now the same mark.
- **R1-05: fixed ✓.** `.section--pink .eyebrow` and `.section--pink .price` now use `--color-surface` (4.89:1). `.section--pink .tag--spicy` is a plum pill (line 94), clearly visible in all three screenshots.
- **R1-06: fixed ✓.** Six columns at ≥900px puts all six days in one row on desktop, and 3 columns on tablet. The footer now reads "Tue–Fri 11am–8pm · Sat 8am–2pm · Sun Fairplex events".
- **R1-07: fixed ✓.** The `brand-guide.md` contrast table now has gold on pink (2.71 ❌ never for text), surface on pink (4.89 ✅), plum on pink (3.15 ⚠️), plus a "Text on Tango Pink bands: the one rule" section.
- **R1-08: fixed ✓.** `classic-mangonada` is in `sips` (4 items), Street Snacks has 2, the combo ids still resolve, and `menu.md` matches.
- **R1-09: fixed ✓.** The footnote reads "No items contain nuts; Mango Sticky Rice contains sesame. Shared kitchen — ask us about allergens." The same text is in `menu.md` and on the site.

## Scores (1–5)
| Area | Score | One-line reason |
|---|---|---|
| Research usefulness | 4 | Unchanged and solid: 7 sections, labeled estimates, persona-linked recommendations. |
| Brand distinctiveness | 5 | Ownable retro-postcard system. The guide now covers every pairing the site uses. |
| Menu clarity & pricing | 5 | Math, ranges, tags, categories and allergen note are all correct and in sync across JSON, MD and site. |
| Website visual polish | 4 | Consistent logos, readable pink bands and a full-bleed layout. Held back by the cramped 768px form and schedule (R2-01, R2-02). |
| Website mobile experience | 5 | At 375px: no sideways scroll, every schedule card readable, labeled single-column form, thumb-sized buttons. |
| Cross-deliverable consistency | 5 | Same tagline, tokens, fonts, logos and menu data everywhere. Schedule and footer match the brief, Sunday included. |

## Issues
| ID | Owner (role) | Severity | File | Problem | Required fix |
|---|---|---|---|---|---|
| R2-01 | webdev | medium | output/site/index.html (line 123 `.catering-grid` 2-column at ≥680px; line 126 `.form-grid { grid-template-columns: repeat(2, 1fr) }`) | **At 768px the catering form is squeezed.** The catering section splits copy and form 1.05fr / .95fr, which leaves the form card about 336px wide. Inside it, the form grid also goes 2-column. Because `1fr` won't shrink below the date input's minimum width, the columns come out unequal. Measured widths: **Email 89px and Guests 89px** next to Name and Date at 178px. An 89px email box shows about 10 characters (see `tablet.png` and the 768px element screenshot). The catering inquiry is a brief must-have. | Move `.catering-grid` out of the `min-width: 680px` rule into the `min-width: 900px` rule, so the form stacks under the copy (full width) on tablet. Change `.form-grid` to `grid-template-columns: repeat(2, minmax(0, 1fr))` so both columns are always equal. Re-run screenshots and check at 768px that Email and Guests are each at least 200px wide. |
| R2-02 | webdev | low | output/site/index.html (line 100 `.day-card` grid `72px 1fr auto` combined with line 137 `repeat(3, 1fr)` at 680–899px) | At 768px each schedule card is about 230px wide, but the row layout keeps a 72px day column and a `today` pill column. Result: "Near Cal / Poly / Pomona" wraps onto 3 lines, and on the Sat today card the hours break as "8am– / 2pm". Everything is readable, but it looks cramped. | In the 680–899px range, use the stacked card layout the desktop already uses (`display: flex; flex-direction: column; align-items: flex-start`), i.e. move that `.day-card` rule from `min-width: 900px` to `min-width: 680px`. Add `white-space: nowrap` to `.hours`. |

## What is working (keep it)
- Every round-1 fix landed cleanly with no side effects on phone or desktop. The phone experience is now something Rosa can proudly show.
- The plum spicy pill and white eyebrows/prices on the pink bands read crisply and still feel on-brand.
- One consistent mango-on-sunburst mark, from the top bar to the footer, ties the page to the brand kit.
- The desktop schedule as six cards in one row, with the rotated gold "today" card, is a highlight.
- The menu data pipeline (JSON → embedded → rendered, MD regenerated) stayed perfectly in sync through the revisions.

## Note for the Account Manager
This was the final review round (hard cap: 2). The only thing blocking approval is R2-01, a small CSS-only fix at tablet width. R2-02 is optional polish. Report it to the boss honestly: phone and desktop are launch-ready, and the tablet form needs about two lines of CSS.
