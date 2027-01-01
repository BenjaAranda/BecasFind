import { CalendarCheck, CalendarClock, CalendarSearch, FileSearch, Lock, RefreshCw, type LucideIcon } from 'lucide-react';
import type { BecaSummary } from '../../types';
import { ESTADO_LABELS, estadoPostulacion, type Estado } from '../../utils/estadoPostulacion';

type Fechas = Pick<BecaSummary, 'estadoActiva' | 'fechaCierrePostulacion' | 'fechaInicioPostulacion' | 'estadoPostulacion' | 'convocatoriaAnual'>;

/**
 * Un color y un icono por significado: verde se puede postular hoy, azul de la página se repite cada año, ámbar viene
 * pronto, rojo apagado ya cerró y gris aún no hay fechas.
 */
const looks: Record<Estado, { tone: string; Icon: LucideIcon }> = {
  ABIERTA: { tone: 'text-green-700', Icon: CalendarCheck },
  CONVOCATORIA_ANUAL: { tone: 'text-primary', Icon: RefreshCw },
  PROXIMA: { tone: 'text-yellow-800', Icon: CalendarClock },
  CERRADA: { tone: 'text-danger', Icon: Lock },
  FECHAS_POR_CONFIRMAR: { tone: 'text-slate-700', Icon: CalendarSearch },
  EN_REVISION: { tone: 'text-slate-700', Icon: FileSearch },
};

/** Icono y texto del color de su estado, sin fondo ni borde. `neutro` quita el color (panel de administración). */
export default function EstadoPostulacion({ beca, neutro }: { beca: Fechas; neutro?: boolean }) {
  const state = estadoPostulacion(beca);
  const { tone, Icon } = looks[state];
  return <span className={`inline-flex items-center gap-1.5 whitespace-nowrap text-[0.8125rem] font-semibold leading-5 ${neutro ? 'text-ink-deep' : tone}`}><Icon aria-hidden="true" className="size-4 shrink-0" />{ESTADO_LABELS[state]}</span>;
}
