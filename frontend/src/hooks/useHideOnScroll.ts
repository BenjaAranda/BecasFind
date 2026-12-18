import { useEffect, useState } from 'react';

/**
 * Patrón de tienda móvil (Mercado Libre): al bajar se ocultan menú, buscador y filtros
 * para dejar solo los resultados; al subir vuelven a aparecer.
 */
export function useHideOnScroll(enabled: boolean, threshold = 120) {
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
      // Mientras se escribe en un campo no se esconde nada.
      const typing = document.activeElement instanceof HTMLInputElement || document.activeElement instanceof HTMLSelectElement;
      setHidden(delta > 0 && y > threshold && !typing);
      last = y;
    };
    const onScroll = () => { if (!frame) frame = requestAnimationFrame(update); };
    window.addEventListener('scroll', onScroll, { passive: true });
    return () => { window.removeEventListener('scroll', onScroll); if (frame) cancelAnimationFrame(frame); };
  }, [enabled, threshold]);
  return enabled && hidden;
}
