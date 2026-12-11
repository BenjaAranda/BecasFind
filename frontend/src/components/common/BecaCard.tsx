import { Link } from 'react-router-dom';
import { Bookmark, CalendarDays } from 'lucide-react';
import { estadoPostulacion } from '../../utils/estadoPostulacion';
import { type BecaSummary } from '../../types';
import { formatCalendarDate } from '../../utils/dates';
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

function cierre(beca: BecaSummary) {
  if (beca.convocatoriaAnual && beca.estadoActiva && estadoPostulacion(beca) === 'CONVOCATORIA_ANUAL') {
    return beca.fechaCierrePostulacion ? `Último cierre: ${formatCalendarDate(beca.fechaCierrePostulacion)}` : 'Se convoca todos los años';
  }
  return `Cierre: ${formatCalendarDate(beca.fechaCierrePostulacion)}`;
}

export default function BecaCard({ beca, href, isFavorito, onToggleFavorito, favoritoPending }: BecaCardProps) {
  return (
    <article className="group relative flex h-full flex-col rounded-xl border border-hairline bg-white p-5 shadow-[0_1px_2px_rgb(15_23_42/0.04)] transition-[border-color,box-shadow] duration-200 ease-out hover:border-primary-tint hover:shadow-[0_6px_20px_-8px_rgb(11_60_117/0.18)] focus-within:border-secondary">
      <div className="flex items-start justify-between gap-3">
        <div className="flex min-w-0 flex-wrap items-center gap-x-2 gap-y-1">
          <EstadoPostulacion beca={beca} />
          <span className="min-w-0 break-words text-xs font-medium text-secondary">{beca.nombreTipoBeca}</span>
        </div>
        {onToggleFavorito && (
          <button
            type="button"
            disabled={favoritoPending}
            onClick={() => onToggleFavorito(beca.idBeca)}
            className={`relative z-10 -mr-2 -mt-2 flex min-h-11 min-w-11 shrink-0 items-center justify-center rounded-lg transition-colors ${focusRing} ${isFavorito ? 'bg-primary-wash text-primary hover:bg-primary-tint-soft' : 'text-secondary hover:bg-primary-wash hover:text-primary'}`}
            aria-label={isFavorito ? 'Quitar de favoritos' : 'Guardar en favoritos'}
            aria-pressed={!!isFavorito}
            aria-busy={favoritoPending}
          >
            <Bookmark className={`size-4 ${isFavorito ? 'fill-current' : ''}`} />
          </button>
        )}
      </div>

      <h3 className="mt-3 text-lg font-semibold leading-snug text-primary">
        <Link to={href} className={`rounded-lg break-words decoration-1 underline-offset-4 after:absolute after:inset-0 after:content-[''] group-hover:underline ${focusRing}`}>{beca.nombre}</Link>
      </h3>
      <p className="mt-1 truncate text-sm text-body">
        {beca.nombreInstitucion}{beca.nombreRegion && beca.nombreRegion !== 'Nacional' ? <><span aria-hidden="true"> · </span><span className="sr-only">, </span>{beca.nombreRegion}</> : null}
      </p>

      {beca.descripcionCorta && (
        <p className="mt-3 line-clamp-2 text-sm leading-relaxed text-body">{beca.descripcionCorta}</p>
      )}

      <div className="mt-auto pt-4"><div className="flex flex-wrap items-end justify-between gap-x-4 gap-y-1 border-t border-hairline pt-3 text-sm">
        {beca.montoCobertura
          ? <span className="min-w-0 break-words font-semibold text-primary">{beca.montoCobertura}</span>
          : <span className="text-body">Monto no publicado</span>}
        <span className="inline-flex items-center gap-1.5 text-body tabular">
          <CalendarDays className="size-4 shrink-0 text-secondary" />
          {cierre(beca)}
        </span>
      </div></div>
    </article>
  );
}
