import { useEffect } from 'react';

const BASE = 'BecasFind';

/** Título de la pestaña y de la vista previa al compartir: «Beca Indígena · BecasFind». */
export function usePageTitle(title?: string | null) {
  useEffect(() => {
    document.title = title ? `${title} · ${BASE}` : `${BASE} · Becas para estudiar en Chile`;
  }, [title]);
}
