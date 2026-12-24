import type { BecaSummary } from '../../types';
import { ESTADO_LABELS, estadoPostulacion } from '../../utils/estadoPostulacion';

type Fechas = Pick<BecaSummary, 'estadoActiva' | 'fechaCierrePostulacion' | 'fechaInicioPostulacion' | 'estadoPostulacion' | 'convocatoriaAnual'>;

/**
 * Un color por significado: verde se puede postular hoy, azul de la página se repite cada año, ámbar viene pronto,
 * rojo apagado ya cerró y gris aún no hay fechas.
 */
const tones = {
  ABIERTA: 'border-open/15 bg-open/8 text-open',
  CONVOCATORIA_ANUAL: 'border-primary/15 bg-primary/8 text-primary',
  PROXIMA: 'border-pending/15 bg-pending/8 text-pending',
  CERRADA: 'border-danger/15 bg-danger/8 text-danger',
  FECHAS_POR_CONFIRMAR: 'border-slate-700/15 bg-slate-700/6 text-slate-700',
  EN_REVISION: 'border-slate-700/15 bg-slate-700/6 text-slate-700',
};

/** Etiqueta con fondo y borde casi transparentes del color de su estado. */
export default function EstadoPostulacion({ beca }: { beca: Fechas }) {
  const state = estadoPostulacion(beca);
  return <span className={`inline-flex h-7 items-center whitespace-nowrap rounded-md border px-2 text-[0.8125rem] font-semibold ${tones[state]}`}>{ESTADO_LABELS[state]}</span>;
}
