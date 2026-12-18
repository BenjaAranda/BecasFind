import { useSyncExternalStore } from 'react';

/** Devuelve si la consulta de medios se cumple y se actualiza al cambiar el tamaño de la ventana. */
export function useMediaQuery(query: string) {
  return useSyncExternalStore(
    notify => { const media = window.matchMedia(query); media.addEventListener('change', notify); return () => media.removeEventListener('change', notify); },
    () => window.matchMedia(query).matches,
    () => false,
  );
}
