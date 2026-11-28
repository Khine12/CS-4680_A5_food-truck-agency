# Review — Round 1
Verdict: NEEDS_REVISION

## What I actually ran
- `python3 -m json.tool output/menu.json` → valid. `python3 -m json.tool output/brand/brand.json` → valid.
- `node scripts/screenshot.mjs` → **⚠ horizontal overflow 190px at 1280, 768 and 375px.** Looked at `desktop.png`, `tablet.png`, `mobile.png`.
- Combo math: Campus Tango 5.00 + 6.00 + 6.50 = 17.50 − 15.00 = **2.50 ✓**. Weekend Mango Run 7.50 + 9.00 + 13.00 = 29.50 − 27.50 = **2.00 ✓**. All 12 item prices are between $5.00 and $14.00 and end in .00/.50 ✓. 1 signature item, 9 VG items, 4 items under $7 ✓.
- Embedded menu JSON in `index.html` compared to `output/menu.json` with Python → **identical ✓**.
- `scripts/contrast.py` on every pair the site uses (results quoted in the issues below). `--brand` check passes for every pair the brand guide lists.
- Grep for `lorem|todo|your text` → none ✓. Hex codes outside `:root` → none ✓ (all colors go through `var(--color-*)`). File size 28.3 KB ✓.
- Brand SVGs: both have `role="img"`, and every hex they use is in `brand.json` ✓.

## Scores (1–5)
| Area | Score | One-line reason |
|---|---|---|
| Research usefulness | 4 | All 7 sections, 748 words, estimates labeled, recommendations tied to personas/brief. |
| Brand distinctiveness | 4 | Gold/pink/plum retro postcard + Shrikhand is ownable and avoids clichés; the guide misses one contrast pair the palette invites (R1-07). |
| Menu clarity & pricing | 4 | Math, ranges, tags and price endings all check out; small category/footnote issues (R1-08, R1-09). |
| Website visual polish | 2 | Schedule cards and form labels render as blank boxes, the hero bleeds 190px off-canvas, and the logos are off-brand redraws. |
| Website mobile experience | 2 | Sideways scroll at 375px, five empty schedule cards on the phone, unlabeled form fields, footer missing Sunday. |
| Cross-deliverable consistency | 3 | Tagline, tokens, fonts and menu data match; the site's logos are not the brand logos and the footer hours drop Sunday. |

## Issues
| ID | Owner (role) | Severity | File | Problem | Required fix |
|---|---|---|---|---|---|
| R1-01 | webdev | high | output/site/index.html (line 99, `.day-card`; line 66, `.section--pink`) | **Schedule text is invisible.** `.section--pink` sets `color: var(--color-surface)`, and `.day-card` sets `background: var(--color-surface)` without resetting text color, so the text is #FFFDF7 on #FFFDF7 (contrast **1.00:1**). In all three screenshots, Tue/Wed/Thu/Fri/Sun show only the muted hours. Day names and places are blank. The "today" card is #FFFDF7 on gold #FFB000 = **1.80:1**. This is the brief's must-have weekly schedule. | Add `color: var(--color-text);` to `.day-card` (this covers the today card too: plum on gold = 8.55:1). Re-run the screenshots and confirm every card shows day, place and hours. |
| R1-02 | webdev | high | output/site/index.html (line 111, `label`; line 109, `.form-card`) | **Catering form labels are invisible.** The form sits in a pink section, so labels inherit #FFFDF7 on the #FFFDF7 card (**1.00:1**). Screenshots show five empty inputs with no visible "Name / Email / Date / Guests" text. A customer can't tell what goes where. | Set `.form-card { color: var(--color-text); }`. Check that all five labels show at 375px and 1280px. |
| R1-03 | webdev | high | output/site/index.html (line 56, `.hero::before`) | **190px horizontal overflow at every width** (screenshot script reports `⚠ horizontal overflow 190px` at 1280/768/375). The dotted circle uses `right: -190px`, so in `desktop.png` every pink band stops short and leaves a cream strip on the right. `body { overflow-x: hidden }` hides the scrollbar on desktop but doesn't stop the overflow, and iOS Safari still lets users pan sideways. | Add `overflow: clip` (or `overflow: hidden`) to `.hero` so the decoration stays inside it. Re-run `node scripts/screenshot.mjs` and get `✓ no horizontal scroll` on all three widths. |
| R1-04 | webdev | medium | output/site/index.html (line 169 hero logo, line 187 about-card mark, line 191 footer mark) | **The site doesn't use the brand logos.** The role file says to inline `output/brand/logo.svg` and `logo-mark.svg`. The hero logo is a redraw with no leaf (no `--color-accent` anywhere in it, while `logo.svg` has the #3FB352 leaf). The about-card and footer marks drop the sunburst and the leaf, and the footer swaps the plum outline for gold. Three different marks on one page. | Paste the markup of `output/brand/logo.svg` (hero) and `output/brand/logo-mark.svg` (top bar, about card, footer, signature art) as they are. Only change hex values to the matching `var(--color-*)` and make the `<title>` ids unique. |
| R1-05 | webdev | medium | output/site/index.html (line 79 `.section--pink .price`, line 67 `.section--pink .eyebrow`, line 93 `.tag--spicy`) | **Gold-on-pink text fails contrast.** `contrast.py "#FFB000" "#D12A63"` = **2.71:1**. That fails AA even for large text (3:1). This hits the signature price "$8.00", every pink-section eyebrow ("THE SIGNATURE STOP", "FIND US BY THE SUNSHINE", "BRING THE TANGO…"). Also, the signature item's `spicy` pill is pink (#D12A63) on the pink section, so the pill disappears and reads as plain text (see the screenshots). | In `.section--pink`, set eyebrows and `.price` to `var(--color-surface)` (4.89:1), or put them on a plum/gold chip. Give `.section--pink .tag--spicy` a `var(--color-text)` background with surface text, or a 2px surface border, so the pill shows up. |
| R1-06 | webdev | medium | output/site/index.html (line 131 `.schedule-grid` at ≥900px; line 191 footer) | **The schedule layout breaks and Sunday gets lost.** There are 6 cards in a `repeat(5, 1fr)` grid, so Sunday wraps alone onto a second row (desktop.png). The footer hours read "Tue–Fri 11am–8pm · Sat 8am–2pm" and leave out the brief's Sunday events. | Use `repeat(6, 1fr)` at ≥1100px and `repeat(3, 1fr)` from 680–1099px (or `repeat(auto-fit, minmax(150px,1fr))`). Change the footer to "Tue–Fri 11am–8pm · Sat 8am–2pm · Sun Fairplex events". |
| R1-07 | designer | low | output/brand/brand-guide.md (contrast table, lines 27–39) | The guide makes gold + pink the hero pairing but never tests gold text on pink (**2.71:1**, fails). The web build fell straight into it (R1-05). | Add rows for `primary` on `secondary` (2.71:1 ❌ never for text) and `surface` on `secondary` (4.89:1 ✅). Give one approved rule for headings/eyebrows on Tango Pink bands. |
| R1-08 | menu | low | output/menu.json (`street-snacks` → `classic-mangonada`) | The Classic Mangonada, the brief's lead drink, is filed under "Street Snacks", not "Sips". A student scanning the Sips tab won't find it. | Move `classic-mangonada` into `sips` (Sips becomes 4 items, Street Snacks 2). Keep the combo ids unchanged and regenerate `menu.md`. |
| R1-09 | menu | low | output/menu.json (`footnote`) | The footnote says "Nuts are listed", but no item has a `nuts` tag, and Mango Sticky Rice uses sesame without any allergen note. | Change the footnote to: "No items contain nuts; Mango Sticky Rice contains sesame. Shared kitchen — ask us about allergens." Mirror the change in `menu.md`. |

## What is working (keep it)
- The palette and type are good: Mango Gold / Tango Pink / Plum Ink on Postcard Cream with Shrikhand feels sunny, retro and nothing like taco clip-art. The hard plum offset shadows on buttons and cards are a strong, ownable touch.
- The hero headline "Every bite does the tango." in huge Shrikhand with a gold drop shadow is memorable on both phone and laptop.
- The menu renders from embedded JSON that exactly matches `menu.json`. Tabs, green tag pills, big display prices and the combo cards read clearly at 375px.
- Combo math, price range, price endings and the VG/GF checks are all correct.
- Token discipline in the CSS: no stray hex codes, fluid `clamp()` headings, 16px/1.6 body, reduced-motion handled, 28 KB total.
- The research memo is tight and well labeled. The positioning carries through into brand and site copy.
