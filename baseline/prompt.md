# Baseline — Single AI, Single Prompt

Open **one** fresh Claude Code (or ChatGPT) session in `baseline/` and paste exactly this,
once. Do not follow up. Save whatever it produces into `baseline/output/`.

---

```
Launch a brand-new food truck called Mango Tango. Deliver a complete launch kit:
1. Short market research on the area and competitors
2. A brand kit (name treatment, logo, colors, fonts, voice)
3. A menu with prices and descriptions
4. A one-page website that looks amazing on a phone and on a laptop

Client facts:
- Owner: Rosa, ex-pastry cook, first business
- Concept: mango-forward street snacks and desserts: mangonadas, mango sticky rice,
  chili-lime fruit cups, mango BBQ chicken bowls, mochi
- Where: Pomona, CA, near Cal Poly Pomona, Pomona Farmers Market (Saturdays), Fairplex events
- Customers: college students and weekend families
- Price range: $5 to $14 per item
- Hours: Tue-Fri 11am-8pm near campus; Sat 8am-2pm farmers market; Sun events
- Vibe: bright, sunny, playful, a little retro; not generic Mexican-restaurant clip-art
- Must have: weekly schedule, menu with dietary tags (V, VG, GF, spicy), catering inquiry,
  Instagram @mangotango.truck
- Website must be one static HTML file

Save files to baseline/output/: research.md, brand-guide.md, logo.svg, menu.md, index.html
```

---

> The prompt is the same request + the same client facts the team gets — fair comparison.
> After it finishes run: `node scripts/screenshot.mjs baseline/output/index.html baseline/output/screenshots`
