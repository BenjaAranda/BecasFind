import type { BecaSummary } from '../../types';
import { ESTADO_LABELS, estadoPostulacion } from '../../utils/estadoPostulacion';

type Fechas = Pick<BecaSummary, 'estadoActiva' | 'fechaCierrePostulacion' | 'fechaInicioPostulacion' | 'estadoPostulacion' | 'convocatoriaAnual'>;

/**
 * Un color por significado: verde se puede postular hoy, azul de la página se repite cada año, ámbar viene pronto,
 * rojo apagado ya cerró y gris aún no hay fechas.
 */
const tones = {
  ABIERTA: 'text-open',
  CONVOCATORIA_ANUAL: 'text-primary',
  PROXIMA: 'text-pending',
  CERRADA: 'text-danger',
  FECHAS_POR_CONFIRMAR: 'text-slate-700',
  EN_REVISION: 'text-slate-700',
};

/** Etiqueta sobria: fondo blanco y borde fino; el color va solo en el texto. */
export default function EstadoPostulacion({ beca }: { beca: Fechas }) {
  const state = estadoPostulacion(beca);
  return <span className={`inline-flex h-7 items-center whitespace-nowrap rounded-md border border-hairline bg-white px-2 text-[0.8125rem] font-semibold ${tones[state]}`}>{ESTADO_LABELS[state]}</span>;
}
