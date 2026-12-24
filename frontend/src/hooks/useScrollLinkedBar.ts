import { useEffect, type RefObject } from 'react';

/**
 * Barra fija del explorador en móvil: se esconde bajo el menú al bajar y vuelve al subir, siempre la misma
 * distancia que se desplazó la pantalla. No hay animación propia: si se sube un poco, aparece un poco y ahí queda.
 * Empieza a esconderse cuando `start` (la línea «N becas encontradas») llega al borde inferior de la barra.
 * Escribe directo en el elemento para no volver a dibujar la página en cada cuadro.
 */
export function useScrollLinkedBar(enabled: boolean, bar: RefObject<HTMLElement | null>, start: RefObject<HTMLElement | null>) {
  useEffect(() => {
    const element = bar.current;
    if (!enabled || !element) return;
    // El rebote de iOS lleva scrollY fuera de la página; sin acotarlo, la barra se movería sola al volver.
    const position = () => Math.max(0, Math.min(window.scrollY, document.documentElement.scrollHeight - window.innerHeight));
    let last = position();
    let offset = 0;
    let frame = 0;

    const apply = (next: number) => {
      if (next === offset) return;
      offset = next;
      element.style.translate = next ? `0 ${-next}px` : '';
      // Se recorta lo que queda detrás del menú, que es translúcido.
      element.style.clipPath = next ? `inset(${next}px 0 0 0)` : '';
    };
    const update = () => {
      frame = 0;
      const y = position();
      const delta = y - last;
      last = y;
      // Mientras se escribe en el buscador, la barra no se mueve.
      if (document.activeElement instanceof HTMLInputElement && element.contains(document.activeElement)) return apply(0);
      const height = element.offsetHeight;
      const edge = parseFloat(getComputedStyle(element).top) + height;
      // Nunca se esconde más de lo que la línea ya pasó: así, cerca del inicio, la barra siempre está completa.
      const passed = start.current ? edge - start.current.getBoundingClientRect().top : 0;
      apply(Math.max(0, Math.min(offset + delta, height, passed)));
    };
    const onScroll = () => { if (!frame) frame = requestAnimationFrame(update); };
    // Con teclado, el foco no puede quedar en algo escondido.
    const onFocus = (event: FocusEvent) => { if ((event.target as HTMLElement).matches(':focus-visible')) apply(0); };

    window.addEventListener('scroll', onScroll, { passive: true });
    element.addEventListener('focusin', onFocus);
    return () => {
      window.removeEventListener('scroll', onScroll);
      element.removeEventListener('focusin', onFocus);
      cancelAnimationFrame(frame);
      apply(0);
    };
  }, [enabled, bar, start]);
}
