/**
 * Deslizamiento del menú y la barra del explorador en móvil: suben juntos la distancia
 * --chrome-shift (menú + barra) y vuelven frenando suave hasta su lugar.
 */
export const chromeSlide = (hidden: boolean) => hidden
  ? 'max-lg:-translate-y-(--chrome-shift) duration-500 ease-[cubic-bezier(0.4,0,0.6,1)]'
  : 'duration-700 ease-[cubic-bezier(0.16,1,0.3,1)]';
