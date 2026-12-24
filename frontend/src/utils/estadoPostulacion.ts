import type { BecaSummary } from '../types';
import { todayInChile } from './dates';

export type Estado = 'ABIERTA' | 'CERRADA' | 'PROXIMA' | 'CONVOCATORIA_ANUAL' | 'FECHAS_POR_CONFIRMAR' | 'EN_REVISION';
type Fechas = Pick<BecaSummary, 'estadoActiva' | 'fechaCierrePostulacion' | 'fechaInicioPostulacion' | 'estadoPostulacion' | 'convocatoriaAnual'>;

export const ESTADO_LABELS: Record<Estado, string> = { ABIERTA: 'Postulación abierta', CERRADA: 'Convocatoria cerrada', PROXIMA: 'Próxima convocatoria', CONVOCATORIA_ANUAL: 'Disponible todos los años', FECHAS_POR_CONFIRMAR: 'Fechas por confirmar', EN_REVISION: 'Información en revisión' };
/** Punto de color lleno de cada estado, para leerse de lejos. */
export const ESTADO_DOTS: Record<Estado, string> = {
  ABIERTA: 'bg-green-600', CONVOCATORIA_ANUAL: 'bg-primary', PROXIMA: 'bg-amber-500',
  CERRADA: 'bg-red-500', FECHAS_POR_CONFIRMAR: 'bg-slate-400', EN_REVISION: 'bg-slate-400',
};

export function estadoPostulacion(beca: Fechas): Estado {
  if (beca.estadoPostulacion) return beca.estadoPostulacion;
  const today = todayInChile();
  const anual = Boolean(beca.estadoActiva && beca.convocatoriaAnual);
  if (beca.fechaCierrePostulacion && beca.fechaCierrePostulacion < today) return anual ? 'CONVOCATORIA_ANUAL' : 'CERRADA';
  if (beca.fechaInicioPostulacion && beca.fechaCierrePostulacion && beca.fechaInicioPostulacion > today) return 'PROXIMA';
  if (beca.estadoActiva && beca.fechaCierrePostulacion) return 'ABIERTA';
  return anual ? 'CONVOCATORIA_ANUAL' : 'FECHAS_POR_CONFIRMAR';
}
