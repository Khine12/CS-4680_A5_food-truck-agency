// Take desktop + mobile screenshots of a local HTML page and report horizontal overflow.
// Usage: node scripts/screenshot.mjs [htmlPath] [outDir]
// Defaults: output/site/index.html -> output/site/screenshots
// Needs Playwright: npm i -D playwright && npx playwright install chromium
import { createRequire } from "node:module";
import { mkdirSync } from "node:fs";
const { chromium } = createRequire(import.meta.url)("playwright");
import { resolve } from "node:path";
import { pathToFileURL } from "node:url";

const html = resolve(process.argv[2] ?? "output/site/index.html");
const out = resolve(process.argv[3] ?? "output/site/screenshots");
mkdirSync(out, { recursive: true });

const views = [
  { name: "desktop", width: 1280, height: 800 },
  { name: "tablet", width: 768, height: 1024 },
  { name: "mobile", width: 375, height: 812 },
];

const browser = await chromium.launch();
for (const v of views) {
  const page = await browser.newPage({ viewport: { width: v.width, height: v.height }, deviceScaleFactor: 2 });
  await page.goto(pathToFileURL(html).href, { waitUntil: "networkidle" });
  await page.emulateMedia({ reducedMotion: "reduce" });
  await page.waitForTimeout(500);
  const overflow = await page.evaluate(() => document.documentElement.scrollWidth - window.innerWidth);
  await page.screenshot({ path: `${out}/${v.name}.png`, fullPage: true });
  console.log(`${v.name.padEnd(8)} ${v.width}px  ->  ${out}/${v.name}.png  ${overflow > 0 ? `⚠ horizontal overflow ${overflow}px` : "✓ no horizontal scroll"}`);
  await page.close();
}
await browser.close();
