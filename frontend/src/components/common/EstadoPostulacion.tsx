import type { BecaSummary } from '../../types';
import { ESTADO_LABELS, estadoPostulacion } from '../../utils/estadoPostulacion';

type Fechas = Pick<BecaSummary, 'estadoActiva' | 'fechaCierrePostulacion' | 'fechaInicioPostulacion' | 'estadoPostulacion' | 'convocatoriaAnual'>;

/**
 * Un color por significado: verde se puede postular hoy, azul de la página se repite cada año, ámbar viene pronto,
 * rojo apagado ya cerró y gris aún no hay fechas.
 */
const tones = {
  ABIERTA: 'border-green-500/20 bg-green-500/5 text-green-700',
  CONVOCATORIA_ANUAL: 'border-primary/15 bg-primary/8 text-primary',
  PROXIMA: 'border-yellow-500/35 bg-yellow-400/12 text-yellow-800',
  CERRADA: 'border-danger/15 bg-danger/8 text-danger',
  FECHAS_POR_CONFIRMAR: 'border-slate-700/15 bg-slate-700/6 text-slate-700',
  EN_REVISION: 'border-slate-700/15 bg-slate-700/6 text-slate-700',
};

/** Etiqueta con fondo y borde casi transparentes del color de su estado. */
export default function EstadoPostulacion({ beca }: { beca: Fechas }) {
  const state = estadoPostulacion(beca);
  return <span className={`inline-flex h-7 items-center whitespace-nowrap rounded-2xl border px-2.5 text-[0.8125rem] font-semibold ${tones[state]}`}>{ESTADO_LABELS[state]}</span>;
}
