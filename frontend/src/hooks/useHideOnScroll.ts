import { useEffect, useState, type RefObject } from 'react';

/**
 * Patrón de tienda móvil (Mercado Libre): al bajar se ocultan menú, buscador y filtros
 * para dejar solo los resultados; al subir vuelven a aparecer.
 * Nada se esconde hasta que las dos primeras becas de `list` salen por arriba de la pantalla.
 */
export function useHideOnScroll(enabled: boolean, list: RefObject<HTMLElement | null>) {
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
      const items = list.current?.children;
      const second = items?.[Math.min(1, items.length - 1)];
      const pastFirst = second ? second.getBoundingClientRect().bottom < 0 : false;
      // Mientras se escribe en un campo no se esconde nada.
      const typing = document.activeElement instanceof HTMLInputElement || document.activeElement instanceof HTMLSelectElement;
      setHidden(delta > 0 && pastFirst && !typing);
    };
    const onScroll = () => { if (!frame) frame = requestAnimationFrame(update); };
    window.addEventListener('scroll', onScroll, { passive: true });
    return () => { window.removeEventListener('scroll', onScroll); if (frame) cancelAnimationFrame(frame); };
  }, [enabled, list]);
  return enabled && hidden;
}
