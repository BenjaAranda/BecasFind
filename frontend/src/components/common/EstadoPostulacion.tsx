import type { BecaSummary } from '../../types';
import { ESTADO_LABELS, estadoPostulacion } from '../../utils/estadoPostulacion';

type Fechas = Pick<BecaSummary, 'estadoActiva' | 'fechaCierrePostulacion' | 'fechaInicioPostulacion' | 'estadoPostulacion' | 'convocatoriaAnual'>;

/**
 * Un color por significado: verde se puede postular hoy, azul de la página se repite cada año, ámbar viene pronto,
 * rojo apagado ya cerró y gris aún no hay fechas.
 */
const tones = {
  ABIERTA: 'border-green-300 bg-green-100 text-open',
  CONVOCATORIA_ANUAL: 'border-blue-300 bg-primary-tint-soft text-primary',
  PROXIMA: 'border-amber-300 bg-amber-100 text-pending',
  CERRADA: 'border-red-300 bg-red-100 text-danger',
  FECHAS_POR_CONFIRMAR: 'border-slate-300 bg-slate-100 text-slate-700',
  EN_REVISION: 'border-slate-300 bg-slate-100 text-slate-700',
};

/** Etiqueta con fondo, borde y texto del color de su estado. */
export default function EstadoPostulacion({ beca }: { beca: Fechas }) {
  const state = estadoPostulacion(beca);
  return <span className={`inline-flex h-7 items-center whitespace-nowrap rounded-md border px-2 text-[0.8125rem] font-semibold ${tones[state]}`}>{ESTADO_LABELS[state]}</span>;
}
