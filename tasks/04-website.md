---
id: 04-website
role: webdev
status: done
round: 1
depends_on: [02-brand, 03-menu]
inputs:
  - output/brand/brand.json
  - output/brand/logo.svg
  - output/brand/logo-mark.svg
  - output/menu.json
  - output/research.md
  - brief/client-brief.md
  - roles/web-developer.md
outputs:
  - output/site/index.html
  - output/site/screenshots/
notes: "Built the self-contained Mango Tango site with inline logos, data-driven menu, schedule, catering confirmation, and responsive styling; menu/data and file-size checks pass. Screenshot runner is blocked by the container Chromium sandbox (Operation not permitted)."
verdict: ""
---

# Task: Mango Tango one-page website

## Goal
Build `output/site/index.html`, one static self-contained page that renders the brand tokens and `menu.json` exactly and looks great at 375px, 768px, and 1280px.

## Context (only what this role needs)
- Weekly schedule: Tue–Fri 11am–8pm near Cal Poly Pomona · Sat 8am–2pm Pomona Farmers Market · Sun Fairplex events.
- Must have: menu with dietary-tag legend (V, VG, GF, spicy), weekly schedule, catering inquiry form, Instagram `@mangotango.truck`.
- Budget is tiny: one static HTML file, no paid services, no backend, no frameworks.
- Owner Rosa (ex-pastry cook, first business) — "About Rosa" section, 2–3 sentences in brand voice.
- Success = the boss shows it on a phone and is proud of it.

## Deliverables
- `output/site/index.html` — inline CSS + JS, both logos inlined as `<svg>`, menu JSON embedded in `<script type="application/json">` and rendered with JS; sections in the order listed in `roles/web-developer.md`.
- `output/site/screenshots/` — produced by `node scripts/screenshot.mjs`.

## Acceptance criteria
- [ ] Are all 7 sections present in order (hero, signature, menu, schedule, about, catering, footer)?
- [ ] Is every color/font/radius/shadow a CSS custom property from `brand.json`, with no hex codes outside `:root`?
- [ ] Is the embedded menu data identical to `output/menu.json` (every item and price shown)?
- [ ] Does the schedule match the brief and highlight today's day with JS?
- [ ] Is there no horizontal scroll at 375px, 768px, and 1280px, verified with `node scripts/screenshot.mjs` (screenshots reviewed at least twice)?
- [ ] Are there one `<h1>`, semantic landmarks, labeled form fields, visible focus rings, aria/title on logos, and `prefers-reduced-motion` support?
- [ ] Are there at least two custom brand-fitting visual touches, no placeholder text, and is the file < 150 KB?
- [ ] Does the catering form give a friendly confirmation (mailto or no-op) with no backend?

## Out of scope
- Changing brand colors, fonts, or menu content — if something is wrong, write it in `notes:` instead.
- Editing any file outside `output/site/` and this task file.
