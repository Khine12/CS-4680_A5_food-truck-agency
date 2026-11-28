---
id: 03-menu
role: menu
status: done
round: 1
depends_on: [01-research]
inputs:
  - brief/client-brief.md
  - output/research.md
  - output/brand/brand.json (voice section, if it exists yet)
  - roles/menu-writer.md
outputs:
  - output/menu.json
  - output/menu.md
notes: "Created a bright, playful 12-item menu with verified dietary tags, pricing, descriptions, and combo math; no brand voice file existed, so fallback voice was used."
verdict: ""
---

# Task: Mango Tango menu

## Goal
Write `output/menu.json` (structured, schema in `roles/menu-writer.md`) and a matching `output/menu.md` with 10–14 items, correct prices, accurate dietary tags, and correct combo math.

## Context (only what this role needs)
- Concept items to include: mangonadas, mango sticky rice, chili-lime fruit cups, mango BBQ chicken bowls, mochi.
- Price range: $5–$14 per item; follow pricing bands in `output/research.md` section 3.
- Students want cheap, fast, Instagram-able; families come on weekends.
- Must-have dietary tags: V, VG, GF, spicy (allowed tags: V, VG, GF, spicy, nuts, dairy).
- Voice: use `output/brand/brand.json` voice if it exists; otherwise bright and playful, and say so in `notes:`.

## Deliverables
- `output/menu.json` — exact schema in `roles/menu-writer.md`.
- `output/menu.md` — same content as the JSON, human-readable, no drift.

## Acceptance criteria
- [ ] Is `menu.json` valid JSON (`python3 -m json.tool output/menu.json`)?
- [ ] Are there 3–4 categories, 10–14 items total, and 1–2 combos?
- [ ] Is every price between $5 and $14 and ending in `.00`, `.50`, or `.75`?
- [ ] Does every item have ≥ 1 tag, and is every VG/GF tag correct against the description's ingredients?
- [ ] Are there exactly 1–2 `signature: true` items, ≥ 3 VG items, and ≥ 2 items under $7?
- [ ] Does every combo's `savings` equal (sum of included item prices − combo price), and does every `includes` id exist?
- [ ] Is every description ≤ 18 words and specific/sensory (not "delicious mango drink")?
- [ ] Does `menu.md` match `menu.json` exactly (same items, prices, tags)?

## Out of scope
- Designing or building the website; changing brand colors or fonts.
- Editing any file other than `output/menu.json`, `output/menu.md`, and this task file.
