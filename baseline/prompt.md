# Baseline — Single AI, Single Prompt

Open **one** fresh Claude Code session **at the repo root** and paste exactly this, once.
Do not follow up. It saves its files into `baseline/output/`.

---

```
Launch a brand-new food truck called Mango Tango. Deliver a complete launch kit:
1. Short market research on the area and competitors
2. A brand kit (name treatment, logo, colors, fonts, voice)
3. A menu with prices and descriptions
4. A one-page website that looks amazing on a phone and on a laptop

Client facts:
- Owner: Rosa (fictional), ex-pastry cook, first business
- Concept: Mango-forward street snacks + desserts: mangonadas, mango sticky rice,
  chili-lime fruit cups, mango BBQ chicken bowls, mochi
- Where: Pomona, CA — near Cal Poly Pomona, Pomona Farmers Market (Saturdays), Fairplex events
- Customers: College students (cheap, fast, Instagram-able), families on weekends
- Price range: $5 – $14 per item
- Hours: Tue–Fri 11am–8pm near campus · Sat 8am–2pm farmers market · Sun events
- Vibe: Bright, sunny, playful, a little bit retro; NOT generic "Mexican restaurant" clip-art
- Must have: Weekly location schedule, menu with dietary tags (V, VG, GF, spicy),
  catering inquiry, Instagram handle @mangotango.truck
- Budget: Tiny. Website must be one static HTML file, no paid services

Success = the boss can:
- Show the website on a phone and be proud of it
- Read the menu and know every price
- See a consistent brand (same colors, fonts, voice) across every deliverable

Save files to baseline/output/: research.md, brand-guide.md, logo.svg, menu.md, index.html
Do not read or use any other files in this repository.
```

---

> The prompt is the same request + the same client facts + the same success criteria as
> `brief/client-brief.md`, word for word, for a fair comparison.
> After it finishes, run from the repo root:
> `node scripts/screenshot.mjs baseline/output/index.html baseline/output/screenshots`
