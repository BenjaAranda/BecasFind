import { useEffect, useState, type RefObject } from 'react';

/**
 * Patrón de tienda móvil (Mercado Libre): al bajar se ocultan menú, buscador y filtros
 * para dejar solo los resultados; al subir vuelven a aparecer.
 * Nada se esconde hasta que `start` (la línea «N becas encontradas») pasa bajo el borde
 * inferior de `edge` (la barra fija del buscador).
 */
export function useHideOnScroll(enabled: boolean, start: RefObject<HTMLElement | null>, edge: RefObject<HTMLElement | null>) {
  const [hidden, setHidden] = useState(false);
  useEffect(() => {
    if (!enabled) return;
    let last = window.scrollY;
    let frame = 0;
    const update = () => {
      frame = 0;
      const y = window.scrollY;
      const delta = y - last;
      if (Math.abs(delta) < 6) return;
      last = y;
      const line = start.current?.getBoundingClientRect();
      // Borde de la barra fija ya pegada bajo el menú (68 px); no depende de si está escondida.
      const limit = 68 + (edge.current?.offsetHeight ?? 0);
      const pastFirst = line ? line.top < limit : false;
      // Mientras se escribe en un campo no se esconde nada.
      const typing = document.activeElement instanceof HTMLInputElement || document.activeElement instanceof HTMLSelectElement;
      setHidden(delta > 0 && pastFirst && !typing);
    };
    const onScroll = () => { if (!frame) frame = requestAnimationFrame(update); };
    window.addEventListener('scroll', onScroll, { passive: true });
    return () => { window.removeEventListener('scroll', onScroll); if (frame) cancelAnimationFrame(frame); };
  }, [enabled, start, edge]);
  return enabled && hidden;
}
