import { useEffect, useRef, useState, type RefObject } from "react";
import { createPortal } from "react-dom";
import { afterIntro } from "../lib/motion";
import type { StageHandle, StageState } from "../three/types";
import { lang } from "../lib/i18n";
import { useTheme } from "../lib/theme";

/**
 * 3D ekranlardagi yozuv canvas'ga chiziladi: ruscha sahifada kirill, turkcha sahifada «ğ ş İ» harflari shrifti
 * yuklanmasdan chizilsa, zaxira shrift chiqadi. Shuning uchun sahna shriftlar tayyor bo'lgach yaratiladi
 * (yuklanmasa ham ko'pi bilan 3 soniya kutiladi).
 */
const FONT_SAMPLE: Partial<Record<typeof lang, string>> = { ru: "Жж", tr: "ğşİ" };
function screenFonts() {
  const sample = FONT_SAMPLE[lang];
  if (!sample || !document.fonts?.load) return Promise.resolve();
  const load = Promise.all(["600 40px Manrope", "700 40px Manrope", "500 20px Inter"].map((f) => document.fonts.load(f, sample)));
  return Promise.race([load, new Promise((r) => setTimeout(r, 3000))]).catch(() => undefined);
}

const DOCK_QUERY = "(min-width: 1024px)";
/** Shu enlikkacha blokning eni/bo'yi nisbati o'zgarmas (bo'yi 78vw): tayyor rasm 3D kadr bilan ustma-ust tushadi. */
const POSTER_QUERY = "(max-width: 512px)";
/** Mehmon shuncha vaqt ekranga tegmasa va aylantirmasa — og'ir ish (sahna yaratish, birinchi chizish) shu paytda qilinadi. */
const QUIET_MS = 1500;

/** WebGL ishlaydimi — sahna yuklanishidan oldin arzon tekshiruv. */
function webglAvailable() {
  try {
    const canvas = document.createElement("canvas");
    return !!(canvas.getContext("webgl2") || canvas.getContext("webgl"));
  } catch {
    return false;
  }
}

const isDocked = () => typeof window !== "undefined" && matchMedia(DOCK_QUERY).matches;
const posterMode = () => typeof window !== "undefined" && !isDocked() && matchMedia(POSTER_QUERY).matches;

/** Mehmon QUIET_MS davomida hech narsa qilmay turgach bajariladi; signal bekor qilinsa — hech qachon. */
function whenQuiet(signal: AbortSignal): Promise<void> {
  return new Promise((resolve) => {
    const events = ["scroll", "touchstart", "touchmove", "pointerdown", "keydown"] as const;
    let timer = 0;
    const stop = () => {
      clearTimeout(timer);
      events.forEach((e) => window.removeEventListener(e, arm, true));
    };
    function arm() {
      clearTimeout(timer);
      timer = window.setTimeout(() => {
        stop();
        if (!signal.aborted) resolve();
      }, QUIET_MS);
    }
    events.forEach((e) => window.addEventListener(e, arm, { passive: true, capture: true }));
    signal.addEventListener("abort", stop, { once: true });
    arm();
  });
}

/**
 * 3D noutbuk va telefon. Katta ekranda — hero va «Ishlar» bo'limlari ortida yopishib turadigan
 * qatlam (o'z joyida chiziladi, bo'limlar tugagach sahifa bilan birga chiqib ketadi);
 * telefonda — hero ichidagi `slot` blokka chiqariladi. three.js sahifa chizilgandan keyin
 * alohida yuklanadi; sahnaning canvas'i shu blokka ulanadi va sahifadan chiqilganda uziladi.
 *
 * Telefonda avval sahnaning tayyor rasmi turadi. Sahna mehmon tinch turgan paytda fonda
 * yaratiladi, modellar bilan birinchi kadri chizilgach rasm sekin so'nib, uning o'rnini egallaydi.
 */
export default function DeviceStage({ state, slot }: { state: StageState; slot: RefObject<HTMLDivElement | null> }) {
  const box = useRef<HTMLDivElement>(null);
  const handle = useRef<StageHandle | null>(null);
  const latest = useRef(state);
  const [docked, setDocked] = useState(isDocked);
  const [poster] = useState(posterMode);
  const [ready, setReady] = useState(false);
  const [live, setLive] = useState(false);
  const [failed, setFailed] = useState(false);
  const [slotEl, setSlotEl] = useState<HTMLDivElement | null>(null);
  const theme = useTheme();
  latest.current = state;

  // Hero ichidagi joy keyinroq chiziladi: u tayyor bo'lgach telefon ko'rinishi o'sha yerga ulanadi.
  useEffect(() => setSlotEl(slot.current), [slot]);

  // Sahna modulini bir marta yuklaydi.
  useEffect(() => {
    if (!webglAvailable()) {
      setFailed(true);
      return;
    }
    let cancelled = false;
    const quiet = new AbortController();
    const media = matchMedia(DOCK_QUERY);
    const onMedia = () => setDocked(media.matches);
    media.addEventListener("change", onMedia);
    const create = ({ getScene }: typeof import("../three/scene")) =>
      getScene({
        docked: media.matches,
        reducedMotion: matchMedia("(prefers-reduced-motion: reduce)").matches,
        startOpen: poster,
      });

    if (poster) {
      // Rasm turibdi: sahna yaratish va birinchi chizish mehmon tinch turgan paytlarga qo'yiladi.
      (async () => {
        await afterIntro();
        await whenQuiet(quiet.signal);
        const [mod] = await Promise.all([import("../three/scene"), screenFonts()]);
        if (cancelled) return;
        const h = create(mod);
        handle.current = h;
        await h.whenLoaded();
        await whenQuiet(quiet.signal);
        if (cancelled) return;
        setReady(true);
        await h.whenReady();
        if (!cancelled) setLive(true);
      })().catch(() => {
        // Sahna ishlamasa rasm o'z joyida qoladi.
      });
      return () => {
        cancelled = true;
        quiet.abort();
        media.removeEventListener("change", onMedia);
      };
    }

    // Sarlavha va savollar avval chiziladi; qurilmalar kirish animatsiyasi tugagach «ochiladi».
    const start = () =>
      Promise.all([import("../three/scene"), afterIntro(), screenFonts()])
        .then(([mod]) => {
          if (cancelled) return;
          handle.current = create(mod);
          setReady(true);
        })
        .catch(() => setFailed(true));
    const hasIdle = typeof window.requestIdleCallback === "function";
    const idle = hasIdle ? window.requestIdleCallback(start, { timeout: 1200 }) : window.setTimeout(start, 300);
    return () => {
      cancelled = true;
      if (hasIdle) window.cancelIdleCallback(idle);
      else clearTimeout(idle);
      media.removeEventListener("change", onMedia);
    };
  }, [poster]);

  // Canvas joriy blokka ulanadi; joylashuv o'zgarsa (telefon ↔ katta ekran) qayta ulanadi.
  useEffect(() => {
    const h = handle.current;
    if (!ready || !h || !box.current) return;
    h.setDocked(docked);
    h.set(latest.current);
    h.attach(box.current);
    return () => h.detach();
  }, [ready, docked]);

  useEffect(() => {
    handle.current?.set(state);
  }, [state]);

  if (failed && !poster) return null;
  const showPoster = poster && !docked;
  const stage = (
    <div
      ref={box}
      className={`stage ${ready || showPoster ? "is-ready" : ""} ${showPoster ? "has-poster" : ""} ${live ? "is-live" : ""}`}
      data-section={state.section}
      aria-hidden="true"
    >
      {showPoster && (
        <img className="stage-poster" src={`/images/stage/${lang}-${theme}.webp`} alt="" decoding="async" draggable={false} />
      )}
    </div>
  );
  // Katta ekranda sahna Hero+Ishlar bo'yi cho'zilgan qatlam ichida yopishadi va uning oxirida to'xtaydi.
  if (docked) return <div className="stage-rail">{stage}</div>;
  return slotEl ? createPortal(stage, slotEl) : null;
}
