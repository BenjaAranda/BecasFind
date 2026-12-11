import type { BecaSummary } from '../../types';
import { estadoPostulacion } from '../../utils/estadoPostulacion';

type Fechas = Pick<BecaSummary, 'estadoActiva' | 'fechaCierrePostulacion' | 'fechaInicioPostulacion' | 'estadoPostulacion' | 'convocatoriaAnual'>;

const labels = { ABIERTA: 'Postulación abierta', CERRADA: 'Convocatoria cerrada', PROXIMA: 'Próxima convocatoria', CONVOCATORIA_ANUAL: 'Disponible todos los años', FECHAS_POR_CONFIRMAR: 'Fechas por confirmar', EN_REVISION: 'Información en revisión' };
const tones = {
  ABIERTA: 'bg-open-wash text-open ring-open/25',
  CONVOCATORIA_ANUAL: 'bg-primary-wash text-primary ring-primary/20',
  CERRADA: 'bg-surface-muted text-slate-700 ring-slate-400/30',
  PROXIMA: 'bg-pending-wash text-pending ring-pending/25',
  FECHAS_POR_CONFIRMAR: 'bg-pending-wash text-pending ring-pending/25',
  EN_REVISION: 'bg-pending-wash text-pending ring-pending/25',
};

export default function EstadoPostulacion({ beca }: { beca: Fechas }) {
  const state = estadoPostulacion(beca);
  return <span className={`inline-flex items-center gap-1.5 rounded-full px-2 py-0.5 text-xs font-medium ring-1 ring-inset ${tones[state]}`}>
    <span aria-hidden="true" className="size-1.5 rounded-full bg-current" />{labels[state]}
  </span>;
}
