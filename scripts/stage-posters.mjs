// Telefondagi 3D sahnaning tayyor rasmlari (public/images/stage/<til>-<mavzu>.webp).
// Rasm telefondagidek oqimda olinadi: 3D tayyor bo'lib rasm o'rnini egallagan ondagi kadr (qopqoq ochiq,
// suzish hali boshlanmagan). Faqat canvas shaffof fonda suratga olinadi.
//
// Ishlatish: avval `npm run build` va `npm run preview` (8787), keyin
//   node scripts/stage-posters.mjs [http://127.0.0.1:8787] [tr,ru]
// Ikkinchi argument — faqat shu tillar (vergul bilan); berilmasa — hamma tillar.
// Brauzer: BROWSER o'zgaruvchisi yoki Windows'dagi Edge.
import { spawn } from "node:child_process";
import { mkdtempSync, mkdirSync, rmSync, writeFileSync } from "node:fs";
import { tmpdir } from "node:os";
import { join } from "node:path";
import sharp from "sharp";

const BASE = (process.argv[2] || "http://127.0.0.1:8787").replace(/\/$/, "");
const BROWSER = process.env.BROWSER || "C:/Program Files (x86)/Microsoft/Edge/Application/msedge.exe";
const PORT = 9473;
const OUT = "public/images/stage";
const LANGS = { uz: "/", ru: "/ru", en: "/en", tr: "/tr" };
const ONLY = process.argv[3]?.split(",");
const THEMES = ["light", "dark"];
// Telefon: 412 px eni, blok bo'yi 78vw — barcha telefonlarda nisbat bir xil.
const VIEW = { width: 412, height: 915, deviceScaleFactor: 2 };
// Sahifada faqat 3D canvas qoladi, rasm (poster) yashiriladi. Blok o'sha o'lchamda ekran tepasiga qotiriladi:
// aylantirmasdan ko'rinib turadi va kadr tayyor bo'lishi bilan olinadi (aylantirish va kutish kadrni o'zgartirardi).
const ONLY_CANVAS =
  "html, body { background: transparent !important; } body * { visibility: hidden !important; transition: none !important; } .stage, .stage canvas { visibility: visible !important; opacity: 1 !important; } .stage { position: fixed !important; top: 0 !important; left: 0 !important; width: 100vw !important; height: 78vw !important; margin: 0 !important; z-index: 9999 !important; } .stage-poster { display: none !important; }";

const sleep = (ms) => new Promise((r) => setTimeout(r, ms));
const profile = mkdtempSync(join(tmpdir(), "stage-posters-"));
const browser = spawn(BROWSER, [
  "--headless=new",
  `--remote-debugging-port=${PORT}`,
  `--user-data-dir=${profile}`,
  "--no-first-run",
  "--disable-extensions",
  "--disable-sync",
  "--hide-scrollbars",
  "about:blank",
], { stdio: "ignore" });

async function connect() {
  for (let i = 0; i < 100; i++) {
    try {
      const list = await (await fetch(`http://127.0.0.1:${PORT}/json`)).json();
      const page = list.find((t) => t.type === "page" && t.url === "about:blank");
      if (page) return new WebSocket(page.webSocketDebuggerUrl);
    } catch {
      /* brauzer hali ochilmagan */
    }
    await sleep(200);
  }
  throw new Error("Brauzer ochilmadi");
}

const ws = await connect();
await new Promise((r) => ws.addEventListener("open", r, { once: true }));
let seq = 0;
const pending = new Map();
ws.addEventListener("message", (e) => {
  const m = JSON.parse(e.data);
  if (m.id && pending.has(m.id)) {
    pending.get(m.id)(m);
    pending.delete(m.id);
  }
});
const send = (method, params = {}) =>
  new Promise((resolve, reject) => {
    const id = ++seq;
    pending.set(id, (m) => (m.error ? reject(new Error(`${method}: ${m.error.message}`)) : resolve(m.result)));
    ws.send(JSON.stringify({ id, method, params }));
  });
const evaluate = async (expression) =>
  (await send("Runtime.evaluate", { expression, awaitPromise: true, returnByValue: true })).result.value;

async function waitFor(expression, timeout = 30000) {
  const end = Date.now() + timeout;
  while (Date.now() < end) {
    if (await evaluate(expression)) return;
    await sleep(200);
  }
  const stage = await evaluate(`document.querySelector(".stage")?.className ?? "(blok yo'q)"`);
  throw new Error(`Kutilgan holat bo'lmadi: ${expression} — .stage: ${stage}`);
}

try {
  await send("Page.enable");
  await send("Runtime.enable");
  await send("Emulation.setDeviceMetricsOverride", { ...VIEW, mobile: true });
  await send("Emulation.setTouchEmulationEnabled", { enabled: true, maxTouchPoints: 5 });
  await send("Emulation.setDefaultBackgroundColorOverride", { color: { r: 0, g: 0, b: 0, a: 0 } });
  mkdirSync(OUT, { recursive: true });

  for (const [lang, path] of Object.entries(LANGS)) {
    if (ONLY && !ONLY.includes(lang)) continue;
    for (const theme of THEMES) {
      const init = await send("Page.addScriptToEvaluateOnNewDocument", {
        source: `try { localStorage.setItem("alifbit-theme", ${JSON.stringify(theme)}); } catch {}
          document.addEventListener("DOMContentLoaded", () => { const s = document.createElement("style"); s.textContent = ${JSON.stringify(ONLY_CANVAS)}; document.head.appendChild(s); });`,
      });
      await send("Page.navigate", { url: BASE + path });
      await waitFor(`!!document.querySelector(".stage.is-live canvas")`, 60000);
      // Suzish tayyor bo'lgan ondan 2,5 s da kuchayadi: kadr darhol olinadi.
      const rect = await evaluate(`(() => { const r = document.querySelector(".stage").getBoundingClientRect(); return { x: r.left + scrollX, y: r.top + scrollY, width: r.width, height: r.height }; })()`);
      const shot = await send("Page.captureScreenshot", { format: "png", clip: { ...rect, scale: 1 }, captureBeyondViewport: false });
      const file = join(OUT, `${lang}-${theme}.webp`);
      const webp = await sharp(Buffer.from(shot.data, "base64")).webp({ quality: 88, alphaQuality: 90, effort: 6 }).toBuffer();
      writeFileSync(file, webp);
      console.log(`${file}  ${Math.round(rect.width)}x${Math.round(rect.height)} css  ${Math.round(webp.length / 1024)} KB`);
      await send("Page.removeScriptToEvaluateOnNewDocument", { identifier: init.identifier });
      // Oldingi sahifaning WebGL konteksti bo'shasin.
      await send("Page.navigate", { url: "about:blank" });
      await sleep(500);
    }
  }
} finally {
  ws.close();
  browser.kill();
  await sleep(1000);
  rmSync(profile, { recursive: true, force: true });
}
