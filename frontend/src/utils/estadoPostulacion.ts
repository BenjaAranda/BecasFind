import type { BecaSummary } from '../types';
import { todayInChile } from './dates';

type Estado = 'ABIERTA' | 'CERRADA' | 'PROXIMA' | 'CONVOCATORIA_ANUAL' | 'FECHAS_POR_CONFIRMAR' | 'EN_REVISION';
type Fechas = Pick<BecaSummary, 'estadoActiva' | 'fechaCierrePostulacion' | 'fechaInicioPostulacion' | 'estadoPostulacion' | 'convocatoriaAnual'>;

export function estadoPostulacion(beca: Fechas): Estado {
  if (beca.estadoPostulacion) return beca.estadoPostulacion;
  const today = todayInChile();
  const anual = Boolean(beca.estadoActiva && beca.convocatoriaAnual);
  if (beca.fechaCierrePostulacion && beca.fechaCierrePostulacion < today) return anual ? 'CONVOCATORIA_ANUAL' : 'CERRADA';
  if (beca.fechaInicioPostulacion && beca.fechaCierrePostulacion && beca.fechaInicioPostulacion > today) return 'PROXIMA';
  if (beca.estadoActiva && beca.fechaCierrePostulacion) return 'ABIERTA';
  return anual ? 'CONVOCATORIA_ANUAL' : 'FECHAS_POR_CONFIRMAR';
}
