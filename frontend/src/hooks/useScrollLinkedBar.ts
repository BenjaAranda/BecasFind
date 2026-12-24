import { useEffect, type RefObject } from 'react';

/** Al subir, la barra avanza 0,4 px por cada píxel de pantalla: aparece más lento que la página. */
const REVEAL_RATE = 0.4;
/** Suavizado (ms): la barra alcanza su lugar frenando, sin copiar los saltos del dedo o la rueda. */
const SMOOTHING = 120;

/**
 * Barra fija del explorador en móvil: se esconde bajo el menú al bajar y vuelve al subir, según cuánto se
 * desplaza la pantalla. No se completa sola: si se sube un poco, aparece un poco y ahí queda.
 * Empieza a esconderse cuando `start` (la línea «N becas encontradas») llega al borde inferior de la barra.
 * Escribe directo en el elemento para no volver a dibujar la página en cada cuadro.
 */
export function useScrollLinkedBar(enabled: boolean, bar: RefObject<HTMLElement | null>, start: RefObject<HTMLElement | null>) {
  useEffect(() => {
    const element = bar.current;
    if (!enabled || !element) return;
    const reducedMotion = window.matchMedia('(prefers-reduced-motion: reduce)');
    // El rebote de iOS lleva scrollY fuera de la página; sin acotarlo, la barra se movería sola al volver.
    const position = () => Math.max(0, Math.min(window.scrollY, document.documentElement.scrollHeight - window.innerHeight));
    let last = position();
    let target = 0; // Píxeles escondidos a los que va la barra.
    let shown = 0; // Píxeles escondidos en este cuadro.
    let frame = 0;
    let time = 0;

    const apply = (next: number) => {
      if (next === shown) return;
      shown = next;
      element.style.translate = next ? `0 ${-next}px` : '';
      // Se recorta lo que queda detrás del menú, que es translúcido.
      element.style.clipPath = next ? `inset(${next}px 0 0 0)` : '';
    };
    const showAll = () => { target = 0; apply(0); };
    const tick = (now: number) => {
      frame = 0;
      const elapsed = time ? Math.min(now - time, 50) : 16;
      time = now;
      const y = position();
      const delta = y - last;
      last = y;
      // Mientras se escribe en el buscador, la barra no se mueve.
      if (document.activeElement instanceof HTMLInputElement && element.contains(document.activeElement)) { time = 0; return showAll(); }
      const height = element.offsetHeight;
      const edge = parseFloat(getComputedStyle(element).top) + height;
      // Lo que la página ya pasó bajo la barra: al volver arriba, debe estar completa cuando llega a su lugar.
      const stuck = Math.max(0, edge - (element.nextElementSibling?.getBoundingClientRect().top ?? edge));
      if (delta > 0) {
        const passed = start.current ? edge - start.current.getBoundingClientRect().top : 0;
        target = Math.max(target, Math.min(target + delta, height, passed));
      } else target = Math.max(0, target + delta * REVEAL_RATE);
      target = Math.min(target, height, stuck);
      const next = reducedMotion.matches ? target : shown + (target - shown) * (1 - Math.exp(-elapsed / SMOOTHING));
      const settled = Math.abs(target - next) < 0.2;
      apply(Math.min(settled ? target : next, stuck));
      if (settled) time = 0;
      else frame = requestAnimationFrame(tick);
    };
    const onScroll = () => { if (!frame) frame = requestAnimationFrame(tick); };
    // Con teclado, el foco no puede quedar en algo escondido.
    const onFocus = (event: FocusEvent) => { if ((event.target as HTMLElement).matches(':focus-visible')) showAll(); };

    window.addEventListener('scroll', onScroll, { passive: true });
    element.addEventListener('focusin', onFocus);
    return () => {
      window.removeEventListener('scroll', onScroll);
      element.removeEventListener('focusin', onFocus);
      cancelAnimationFrame(frame);
      showAll();
    };
  }, [enabled, bar, start]);
}
