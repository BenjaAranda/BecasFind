import type { BecaSummary } from '../../types';
import { estadoPostulacion } from '../../utils/estadoPostulacion';

type Fechas = Pick<BecaSummary, 'estadoActiva' | 'fechaCierrePostulacion' | 'fechaInicioPostulacion' | 'estadoPostulacion' | 'convocatoriaAnual'>;

const labels = { ABIERTA: 'Postulación abierta', CERRADA: 'Convocatoria cerrada', PROXIMA: 'Próxima convocatoria', CONVOCATORIA_ANUAL: 'Disponible todos los años', FECHAS_POR_CONFIRMAR: 'Fechas por confirmar', EN_REVISION: 'Información en revisión' };
/**
 * Un color por significado: verde se puede postular hoy, azul de la página se repite cada año, ámbar viene pronto,
 * rojo apagado ya cerró y gris aún no hay fechas. El punto lleva el color lleno para leerse de lejos.
 */
const tones = {
  ABIERTA: { pill: 'bg-open-wash text-open ring-open/30', dot: 'bg-green-600' },
  CONVOCATORIA_ANUAL: { pill: 'bg-primary-wash text-primary ring-primary/25', dot: 'bg-primary' },
  PROXIMA: { pill: 'bg-pending-wash text-pending ring-pending/30', dot: 'bg-amber-500' },
  CERRADA: { pill: 'bg-danger-wash text-danger ring-danger/20', dot: 'bg-red-500' },
  FECHAS_POR_CONFIRMAR: { pill: 'bg-surface-muted text-slate-700 ring-slate-400/35', dot: 'bg-slate-400' },
  EN_REVISION: { pill: 'bg-surface-muted text-slate-700 ring-slate-400/35', dot: 'bg-slate-400' },
};

export default function EstadoPostulacion({ beca }: { beca: Fechas }) {
  const state = estadoPostulacion(beca);
  return <span className={`inline-flex h-7 items-center gap-1.5 whitespace-nowrap rounded-full px-2.5 text-xs font-semibold ring-1 ring-inset ${tones[state].pill}`}>
    <span aria-hidden="true" className={`size-2 shrink-0 rounded-full ${tones[state].dot}`} />{labels[state]}
  </span>;
}
