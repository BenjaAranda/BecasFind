import { Link } from 'react-router-dom';
import { Bookmark, CalendarDays, ChevronRight } from 'lucide-react';
import { estadoPostulacion } from '../../utils/estadoPostulacion';
import { type BecaSummary } from '../../types';
import { formatCalendarDate, todayInChile } from '../../utils/dates';
import EstadoPostulacion from './EstadoPostulacion';
import { focusRing } from '../ui/styles';

interface BecaCardProps {
  beca: BecaSummary;
  /** Ruta de la ficha. El título es un enlace real: Ctrl+clic abre otra pestaña. */
  href: string;
  isFavorito?: boolean;
  onToggleFavorito?: (id: string) => void;
  favoritoPending?: boolean;
}

const DAY = 24 * 60 * 60 * 1000;
const daysUntil = (date: string) => Math.round((Date.parse(`${date}T12:00:00Z`) - Date.parse(`${todayInChile()}T12:00:00Z`)) / DAY);

/** Qué fecha importa según el estado: cuándo cierra, cuándo abre o cuándo fue el último cierre. */
function calendario(beca: BecaSummary): { text: string; days?: number } {
  const cierre = beca.fechaCierrePostulacion;
  switch (estadoPostulacion(beca)) {
    case 'ABIERTA': {
      if (!cierre) return { text: 'Plazo vigente' };
      const days = daysUntil(cierre);
      return { text: `Cierra el ${formatCalendarDate(cierre, 'mes')}`, days: days <= 14 ? Math.max(0, days) : undefined };
    }
    case 'PROXIMA': return { text: beca.fechaInicioPostulacion ? `Abre el ${formatCalendarDate(beca.fechaInicioPostulacion, 'mes')}` : 'Abre pronto' };
    case 'CONVOCATORIA_ANUAL': return { text: cierre ? `Último cierre: ${formatCalendarDate(cierre, 'mes')}` : beca.periodoPostulacion || 'Se convoca cada año' };
    case 'CERRADA': return { text: cierre ? `Cerró el ${formatCalendarDate(cierre, 'mes')}` : 'Convocatoria cerrada' };
    default: return { text: 'Fechas en la ficha' };
  }
}

/**
 * Tarjeta de beca al estilo de una tienda. Desde dos columnas, todas tienen las mismas filas y alturas reservadas
 * (estado, institución, nombre en 2 líneas, tipo, beneficio en 3 líneas, fecha y botón), así en una misma fila
 * cada parte queda a la misma altura aunque el texto sea más corto.
 */
export default function BecaCard({ beca, href, isFavorito, onToggleFavorito, favoritoPending }: BecaCardProps) {
  const region = beca.nombreRegion && beca.nombreRegion !== 'Nacional' ? beca.nombreRegion : '';
  const fecha = calendario(beca);
  return (
    <article className="group @container relative flex h-full flex-col rounded-2xl border border-hairline bg-white p-4 shadow-[0_1px_2px_rgb(23_55_92/0.05)] transition-[border-color,box-shadow,transform] duration-200 ease-out hover:-translate-y-0.5 hover:border-primary-tint hover:shadow-[0_12px_28px_-12px_rgb(26_95_180/0.28)] focus-within:border-secondary motion-reduce:transition-none motion-reduce:hover:translate-y-0">
      <div className="flex h-7 items-center gap-2">
        <EstadoPostulacion beca={beca} />
        {fecha.days !== undefined && <span className="shrink-0 whitespace-nowrap rounded-full bg-pending-wash px-2 py-0.5 text-xs font-semibold text-pending tabular">{fecha.days === 0 ? 'Cierra hoy' : <><span className="sr-only @min-[19.5rem]:not-sr-only">{fecha.days === 1 ? 'Queda ' : 'Quedan '}</span>{fecha.days} {fecha.days === 1 ? 'día' : 'días'}</>}</span>}
        {onToggleFavorito && (
          <button
            type="button"
            disabled={favoritoPending}
            onClick={() => onToggleFavorito(beca.idBeca)}
            className={`relative z-10 -mr-2 ml-auto flex size-11 shrink-0 items-center justify-center rounded-full ${focusRing}`}
            aria-label={isFavorito ? 'Quitar de favoritos' : 'Guardar en favoritos'}
            aria-pressed={!!isFavorito}
            aria-busy={favoritoPending}
          >
            <span className={`flex size-8 items-center justify-center rounded-full border transition-[color,background-color,transform] duration-150 ease-out active:scale-90 motion-reduce:active:scale-100 ${isFavorito ? 'border-primary/30 bg-primary-wash text-primary' : 'border-hairline text-secondary hover:bg-primary-wash hover:text-primary'}`}>
              <Bookmark className={`size-4 ${isFavorito ? 'fill-current' : ''}`} />
            </span>
          </button>
        )}
      </div>

      <p className="mt-2.5 truncate text-xs font-semibold uppercase tracking-[0.08em] text-secondary">{beca.nombreInstitucion}</p>
      <h3 className="mt-1 sm:min-h-[2lh] text-base font-semibold leading-snug text-ink-deep sm:text-[1.0625rem]">
        <Link to={href} className={`line-clamp-2 rounded-lg break-words decoration-1 underline-offset-4 after:absolute after:inset-0 after:content-[''] group-hover:text-primary group-hover:underline ${focusRing}`}>{beca.nombre}</Link>
      </h3>
      <p className="mt-1.5 flex min-w-0 items-center gap-2 text-xs text-body">
        <span className="shrink-0 rounded-md bg-surface-muted px-2 py-0.5 font-medium text-slate-700">{beca.nombreTipoBeca}</span>
        {region && <span className="truncate"><span className="sr-only">Región: </span>{region}</span>}
      </p>

      <p className={`mt-2 line-clamp-3 sm:min-h-[3lh] text-sm leading-5 ${beca.descripcionCorta ? 'text-ink-deep' : 'text-body'}`}>
        {beca.descripcionCorta || 'Revisa el beneficio en la ficha.'}
      </p>

      <div className="mt-auto pt-3">
        <div className="flex items-center justify-between gap-2 border-t border-hairline pt-2.5 text-xs tabular">
          <p className="flex min-w-0 items-center gap-1.5 text-body">
            <CalendarDays aria-hidden="true" className="hidden size-3.5 shrink-0 @min-[17rem]:block text-secondary" />
            <span className="truncate">{fecha.text}</span>
          </p>
          {/* Parece botón de tienda, pero el clic lo recibe el enlace del título que cubre la tarjeta. */}
          <span aria-hidden="true" className="flex min-h-8 shrink-0 items-center gap-0.5 rounded-lg border border-primary/25 bg-primary-wash px-2 text-[0.8125rem] font-semibold text-primary transition-colors group-hover:border-primary group-hover:bg-primary group-hover:text-white">
            Ver beca <ChevronRight className="hidden size-4 @min-[17rem]:block transition-transform duration-200 group-hover:translate-x-0.5 motion-reduce:transition-none" />
          </span>
        </div>
      </div>
    </article>
  );
}
