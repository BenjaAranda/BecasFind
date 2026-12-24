import type { BecaSummary } from '../../types';
import { ESTADO_DOTS, ESTADO_LABELS, estadoPostulacion } from '../../utils/estadoPostulacion';

type Fechas = Pick<BecaSummary, 'estadoActiva' | 'fechaCierrePostulacion' | 'fechaInicioPostulacion' | 'estadoPostulacion' | 'convocatoriaAnual'>;

/**
 * Un color por significado: verde se puede postular hoy, azul de la página se repite cada año, ámbar viene pronto,
 * rojo apagado ya cerró y gris aún no hay fechas.
 */
const tones = {
  ABIERTA: 'bg-open-wash text-open ring-open/30',
  CONVOCATORIA_ANUAL: 'bg-primary-wash text-primary ring-primary/25',
  PROXIMA: 'bg-pending-wash text-pending ring-pending/30',
  CERRADA: 'bg-danger-wash text-danger ring-danger/20',
  FECHAS_POR_CONFIRMAR: 'bg-surface-muted text-slate-700 ring-slate-400/35',
  EN_REVISION: 'bg-surface-muted text-slate-700 ring-slate-400/35',
};

export default function EstadoPostulacion({ beca }: { beca: Fechas }) {
  const state = estadoPostulacion(beca);
  return <span className={`inline-flex h-7 items-center gap-1.5 whitespace-nowrap rounded-full px-2.5 text-xs font-semibold ring-1 ring-inset ${tones[state]}`}>
    <span aria-hidden="true" className={`size-2 shrink-0 rounded-full ${ESTADO_DOTS[state]}`} />{ESTADO_LABELS[state]}
  </span>;
}
