import { useEffect, useState, type RefObject } from 'react';

/**
 * Patrón de tienda móvil (Mercado Libre): al bajar se ocultan menú, buscador y filtros
 * para dejar solo los resultados; al subir vuelven a aparecer.
 * No reacciona a cualquier movimiento: hay que recorrer cierta distancia en una misma
 * dirección (hideAfter al bajar, showAfter al subir) y nada se esconde antes de que
 * `start` (el comienzo de los resultados) llegue a la parte de arriba de la pantalla.
 */
export function useHideOnScroll(enabled: boolean, start: RefObject<HTMLElement | null>, hideAfter = 56, showAfter = 72) {
  const [hidden, setHidden] = useState(false);
  useEffect(() => {
    if (!enabled) return;
    let last = window.scrollY;
    let travelled = 0;
    let frame = 0;
    const update = () => {
      frame = 0;
      const y = window.scrollY;
      const delta = y - last;
      last = y;
      if (delta === 0) return;
      // Si cambia la dirección, la distancia se cuenta de nuevo.
      travelled = Math.sign(delta) === Math.sign(travelled) ? travelled + delta : delta;
      const resultsTop = start.current ? start.current.getBoundingClientRect().top + y : 0;
      if (y < resultsTop) { setHidden(false); return; }
      // Mientras se escribe en un campo no se esconde nada.
      const typing = document.activeElement instanceof HTMLInputElement || document.activeElement instanceof HTMLSelectElement;
      if (travelled > hideAfter && !typing) setHidden(true);
      else if (travelled < -showAfter) setHidden(false);
    };
    const onScroll = () => { if (!frame) frame = requestAnimationFrame(update); };
    window.addEventListener('scroll', onScroll, { passive: true });
    return () => { window.removeEventListener('scroll', onScroll); if (frame) cancelAnimationFrame(frame); };
  }, [enabled, start, hideAfter, showAfter]);
  return enabled && hidden;
}
