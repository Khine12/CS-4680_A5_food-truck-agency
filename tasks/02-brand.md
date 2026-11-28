---
id: 02-brand
role: designer
status: done
round: 1
depends_on: [01-research]
inputs:
  - brief/client-brief.md
  - output/research.md
  - roles/brand-designer.md
outputs:
  - output/brand/brand.json
  - output/brand/logo.svg
  - output/brand/logo-mark.svg
  - output/brand/brand-guide.md
notes: "Retro fruit-stand postcard kit: Mango Gold/Tango Pink/Plum Ink on cream, Shrikhand + DM Sans, sunburst-mango logo + mark; all AA contrast checks pass (ink on gold 8.55:1)."
verdict: ""
---

# Task: Mango Tango brand kit

## Goal
Create the Mango Tango brand kit as exact design tokens, two hand-written SVG logos, and a human-readable guide that the Web Developer and Menu Writer can use without guessing.

## Context (only what this role needs)
- Vibe: bright, sunny, playful, a little bit retro — explicitly NOT generic "Mexican restaurant" clip-art (no sombreros/tacos/maracas).
- Audience: college students who want Instagram-able food, plus weekend families.
- Owner Rosa is an ex-pastry cook; the menu is mango-forward snacks and desserts.
- Instagram handle `@mangotango.truck`; the mark doubles as social avatar and favicon.
- Use `output/research.md` section 5 (brand direction hints) as the starting point.

## Deliverables
- `output/brand/brand.json` — exact schema in `roles/brand-designer.md`, all fields filled.
- `output/brand/logo.svg` — primary logo, pure SVG.
- `output/brand/logo-mark.svg` — square icon version.
- `output/brand/brand-guide.md` — concept, palette table with contrast ratios, type scale, logo do/don't, voice.

## Acceptance criteria
- [x] Is `brand.json` valid JSON (`python3 -m json.tool`) with every schema field present and the tagline ≤ 6 words?
- [x] Is `text` on `background` ≥ 4.5:1, and is the button text color on `primary` ≥ 4.5:1 (checked with `python3 scripts/contrast.py`), with actual ratios written in `brand-guide.md`?
- [x] Are both fonts on Google Fonts, with a display font that has personality and a highly readable body font?
- [x] Do both SVGs have `viewBox`, `<title>`, `role="img"`, no embedded images, and are they readable at 64px?
- [x] Does every color used in either SVG exist in `brand.json`?
- [x] Is the concept stated in one sentence and clearly avoids taco/sombrero clip-art and plain orange-on-white?
- [x] Does the voice section include 3 adjectives, do/don't lists, and 3 sample headlines?

## Out of scope
- Writing menu items or prices; writing website code.
- Editing any file outside `output/brand/` and this task file.
