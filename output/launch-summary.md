# Mango Tango — Launch Summary

**Status: NOT YET APPROVED.** Round 2 of 2 (the hard cap) ended with `NEEDS_REVISION`. All 9 round-1 issues are fixed. One new **medium** issue remains, and it only shows at tablet width (768px). Phone (375px) and laptop (1280px) are launch-ready according to the critic.

## Deliverables
| Deliverable | Path | Owner |
|---|---|---|
| Market research memo | `output/research.md` | researcher |
| Brand tokens | `output/brand/brand.json` | designer |
| Primary logo | `output/brand/logo.svg` | designer |
| Logo mark (favicon / avatar) | `output/brand/logo-mark.svg` | designer |
| Brand guide | `output/brand/brand-guide.md` | designer |
| Menu (data) | `output/menu.json` | menu |
| Menu (readable) | `output/menu.md` | menu |
| One-page website | `output/site/index.html` | webdev |
| Site screenshots | `output/site/screenshots/` (desktop, tablet, mobile) | critic ran the script, because the webdev sandbox can't launch Chromium |
| Reviews | `output/reviews/round-1.md`, `output/reviews/round-2.md` | critic |

Brand at a glance: retro fruit-stand postcard look, with Mango Gold, Tango Pink and Plum Ink on Postcard Cream, set in Shrikhand and DM Sans. The menu has 12 items at $5–$14 and 2 combos with checked savings.

## Review rounds
### Round 1 — NEEDS_REVISION (3 high, 3 medium, 3 low)
- Website: schedule text and catering form labels were invisible (white on white). The hero had 190px of horizontal overflow. The site used redrawn logos instead of the brand SVGs. Gold-on-pink text failed contrast (2.71:1). Sunday was orphaned in the schedule grid and missing from the footer.
- Brand guide: it never tested gold-on-pink text.
- Menu: the Mangonada was filed under Street Snacks, and the allergen footnote was inaccurate.

### What changed between rounds
- **Website (R1-01 to R1-06):** text colors were fixed on schedule cards and form labels. The hero decoration is now clipped, so there's no sideways scroll at any width. The real brand logos are inlined everywhere. Pink sections now use cream text and the spicy pill is plum. The schedule is a 6-column grid, and the footer includes "Sun Fairplex events".
- **Brand guide (R1-07):** added the gold-on-pink (❌) and cream-on-pink (✅) contrast rows, plus a single rule for text on Tango Pink.
- **Menu (R1-08, R1-09):** the Mangonada moved to Sips and the allergen footnote was corrected. Prices, tags and combos are unchanged.

### Round 2 — NEEDS_REVISION
- R1-01 through R1-09: **all fixed ✓**.
- Scores: Research 4 · Brand 5 · Menu 5 · Web polish 4 · Mobile 5 · Consistency 5.
- Open issues:
  - **R2-01 (medium, webdev):** at 768px the catering form's Email and Guests fields are only 89px wide. The fix is CSS only: stack the catering section below 900px and use `repeat(2, minmax(0, 1fr))`.
  - **R2-02 (low, webdev):** schedule cards look cramped at 768px. Optional polish.

## Decision needed
The 2-round review cap has been reached. Options: (a) ship as is (the phone and laptop views are ready), or (b) authorize one extra webdev fix for R2-01/R2-02 plus a quick critic re-check.
