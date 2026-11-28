# Mango Tango — Brand Guide

> Tokens live in `brand.json` (the source of truth). This guide explains how to use them.

## 1. Concept

**One sentence:** A 1960s roadside fruit-stand postcard come to life: a blushing mango on a hand-painted sunburst, sign-painter lettering, and hot-pink fun.

**Tagline:** *Every bite does the tango.*

Why it's ownable: the trio of **Mango Gold + Tango Pink + Plum Ink** on postcard cream is warm and retro without being "orange on white", and the mark is a fruit and a sunburst, not a taco, sombrero or maraca. The plum ink and hard offset shadows give it the hand-painted sign feel.

## 2. Palette

| Token | Name | Hex | Use |
|---|---|---|---|
| `primary` | Mango Gold | `#FFB000` | Main buttons/CTAs, sunburst, highlights, the mango |
| `secondary` | Tango Pink | `#D12A63` | Secondary buttons, "Tango" in wordmark, bands, signature/spicy badges |
| `accent` | Leaf Green | `#3FB352` | Small doses: leaf, V/VG/GF tags, "open now" dot |
| `background` | Postcard Cream | `#FFF3DC` | Page background |
| `surface` | Paper | `#FFFDF7` | Cards, menu panels, form fields |
| `text` | Plum Ink | `#3A1240` | Body and headings, outlines, shadows, text on gold |
| `text_muted` | Faded Plum | `#6B4A6E` | Captions, descriptions, helper text |

Rough mix: 60% cream/paper · 20% plum ink · 12% gold · 6% pink · 2% green.

### Contrast ratios (checked with `python3 scripts/contrast.py`)

| Pair | Ratio | WCAG |
|---|---|---|
| `text` #3A1240 on `background` #FFF3DC | **14.25:1** | AA ✅ |
| `text_muted` #6B4A6E on `background` #FFF3DC | **6.75:1** | AA ✅ |
| `text` #3A1240 on `surface` #FFFDF7 | **15.40:1** | AA ✅ |
| `text_muted` #6B4A6E on `surface` #FFFDF7 | **7.30:1** | AA ✅ |
| **Primary button:** `text` #3A1240 on `primary` #FFB000 | **8.55:1** | AA ✅ |
| White #FFFFFF on `primary` #FFB000 | 1.83:1 | ❌ never use |
| **Secondary button:** white #FFFFFF on `secondary` #D12A63 | **4.97:1** | AA ✅ |
| `secondary` #D12A63 as text on `background` #FFF3DC | **4.52:1** | AA ✅ (links, small labels OK) |
| `text` #3A1240 on `accent` #3FB352 (dietary tags) | **5.80:1** | AA ✅ |
| `primary` #FFB000 on `text` #3A1240 (dark footer / band) | **8.55:1** | AA ✅ |
| `background` #FFF3DC on `text` #3A1240 (dark footer) | **14.25:1** | AA ✅ |
| **Pink bands:** `surface` #FFFDF7 on `secondary` #D12A63 | **4.89:1** | AA ✅ (the approved text color on pink) |
| `background` #FFF3DC on `secondary` #D12A63 | **4.52:1** | AA ✅ (passes, but use `surface` for margin) |
| `primary` #FFB000 on `secondary` #D12A63 | 2.71:1 | ❌ **never for text**, even large (fails 3:1) |
| `text` #3A1240 on `secondary` #D12A63 | 3.15:1 | ⚠️ large text only. Don't use for text on pink; keep plum for outlines and shadows |

**Button rule:** gold buttons always use **Plum Ink** text. White text only goes on Tango Pink or Plum Ink.

### Text on Tango Pink bands: the one rule

> **On a Tango Pink (`secondary`) background, every piece of text (headings, eyebrows, prices, body, links) is Paper `surface` #FFFDF7 (4.89:1).** Mango Gold is never a text color on pink.

How to apply it:
- **Headings and prices** (Shrikhand): `color: var(--color-surface)`. If you want the retro gold, it can only be the hard offset *shadow* behind the Paper letters (`text-shadow: 3px 3px 0 var(--color-text)` or gold), never the letters themselves.
- **Eyebrows and small labels**: Paper text. If you want gold for emphasis, put it on a **Plum Ink chip**: gold text on plum is 8.55:1 ✅.
- **Tags/pills on pink** (spicy included): Plum Ink background with Paper text (15.40:1), or a 2px Paper border. A pink pill on a pink band disappears.
- **Cards on pink** (schedule cards, forms): a Paper card must reset its own text to Plum Ink (`color: var(--color-text)`). Inheriting Paper text from the band gives 1.00:1, which is invisible.
- **Buttons on pink**: gold button with Plum Ink text (8.55:1) and the plum border plus shadow. Never a pink button on a pink band.
- Gold is fine on pink as **decoration only**: sunburst rays, dividers, illustration fills.

## 3. Typography

| Role | Family (Google Fonts) | Weights | Fallback |
|---|---|---|---|
| Display | **Shrikhand** | 400 (its only weight, already ultra-heavy) | `'Cooper Black', 'Arial Rounded MT Bold', Georgia, serif` |
| Body | **DM Sans** | 400, 600 | `system-ui, -apple-system, 'Segoe UI', Roboto, sans-serif` |

Embed: `https://fonts.googleapis.com/css2?family=DM+Sans:wght@400;600&family=Shrikhand&display=swap`

> Note for the Web Developer: the role schema's example shows display weight 700, but Shrikhand ships only 400. Request 400 and set `font-weight: 400` on display text, or the browser will fake-bold it.

Shrikhand is a retro, italic, sign-painter display face (pure 60s fruit-stand). DM Sans is a clean geometric sans that stays easy to read at small sizes on phones.

### Type scale (mobile → desktop)

| Token | Font | Mobile | Desktop | Line height |
|---|---|---|---|---|
| `h1` / hero | Shrikhand 400 | 44px | 72px | 1.05 |
| `h2` / section | Shrikhand 400 | 32px | 48px | 1.1 |
| `h3` / menu category | Shrikhand 400 | 24px | 30px | 1.2 |
| price | Shrikhand 400 | 22px | 24px | 1 |
| body | DM Sans 400 | 16px | 18px | 1.55 |
| item name / button / nav | DM Sans 600 | 16px | 17px | 1.3 |
| small / caption / tag | DM Sans 600 | 13px | 14px | 1.4 |

Don't set Shrikhand below 22px or in long paragraphs. Buttons and tags use DM Sans 600, sentence case.

### Shape & depth
- Radius: `sm` 8px (tags, inputs), `lg` 24px (cards, images), `pill` 999px (buttons, dietary chips).
- Shadow: `4px 4px 0 #3A1240`, a hard offset "sticker" shadow with no blur. Pair it with a 2–3px Plum Ink border on cards and buttons. On hover/press, move the element 2px down and right and shrink the shadow to `2px 2px 0 #3A1240`.
- Optional motif: the 12-ray sunburst (gold rays on pink) behind the hero or as a section divider.

## 4. Logo

| File | Use |
|---|---|
| `logo.svg` (720×260) | Primary lockup: sunburst badge plus stacked "Mango / Tango" wordmark. Header, posters, truck wrap |
| `logo-mark.svg` (512×512) | Square mark: favicon, Instagram avatar (`@mangotango.truck`), stickers |

Both are hand-written SVG with `viewBox`, `<title>` and `role="img"`, no embedded images, and only brand colors (`#FFB000 #D12A63 #3FB352 #FFF3DC #3A1240`). The wordmark uses Shrikhand with a Cooper Black/Georgia fallback. When the SVG is used as an `<img>`, web fonts don't load and the fallback serif shows, so on the website inline the SVG (with Shrikhand loaded) to get the true letterforms. Checked at 64px: the mango, sunburst and both words stay legible.

**Do**
- Place it on Postcard Cream, Paper or Plum Ink.
- Keep clear space of at least half the badge's corner radius (≈ the mango leaf's height) on every side.
- Minimum size: lockup 160px wide, mark 32px (use the mark alone below that).
- Use the mark alone where space is square or tiny.

**Don't**
- Recolor, add gradients or soft drop shadows, or change the gold offset on the wordmark.
- Stretch, rotate, or re-letter the wordmark in another font.
- Put the lockup on Tango Pink or Mango Gold (the wordmark disappears). Use the mark there instead.
- Add tacos, sombreros, maracas or chili clip-art beside it.

## 5. Voice

**Adjectives:** sunny · playful · sweet-with-a-kick

**Do**
- Talk like a friend at the window: short, warm, second person ("you", "your crew").
- Use dance and sunshine wordplay lightly (one pun per block, max), and always state the practical facts: price, place, time.

**Don't**
- No Mexican-restaurant clichés (sombreros, maracas, fake Spanish, "fiesta" everything).
- No luxury-dessert fluff ("artisanal", "elevated", "curated") or ALL-CAPS shouting.

**Sample headlines**
1. Two steps, one mango, zero regrets.
2. Sweet first. Chili-lime second. Smiling always.
3. Find us by the sunshine: Tue–Fri near Cal Poly Pomona.

**Microcopy cues:** CTA buttons: "See the menu", "Find the truck", "Book us for your event". Spicy tag: "🌶 Spicy". Sold out: "Danced off the shelf. Back tomorrow!"
