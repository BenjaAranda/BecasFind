import { Link } from 'react-router-dom';
import { Bookmark, CalendarDays, ChevronRight } from 'lucide-react';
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

/**
 * Tarjeta de beca al estilo de una tienda: estado y favorito arriba, institución como «marca»,
 * nombre, el beneficio (descripción corta) en lugar del monto, el cierre y un «Ver beca».
 */
export default function BecaCard({ beca, href, isFavorito, onToggleFavorito, favoritoPending }: BecaCardProps) {
  const region = beca.nombreRegion && beca.nombreRegion !== 'Nacional' ? beca.nombreRegion : '';
  return (
    <article className="group relative flex h-full flex-col rounded-2xl border border-hairline bg-white p-4 shadow-[0_1px_2px_rgb(23_55_92/0.05)] transition-[border-color,box-shadow,transform] duration-200 ease-out hover:-translate-y-0.5 hover:border-primary-tint hover:shadow-[0_12px_28px_-12px_rgb(26_95_180/0.28)] focus-within:border-secondary motion-reduce:transition-none motion-reduce:hover:translate-y-0 sm:p-5">
      <div className={`flex min-h-9 items-start ${onToggleFavorito ? 'pr-10' : ''}`}><EstadoPostulacion beca={beca} /></div>
      {onToggleFavorito && (
        <button
          type="button"
          disabled={favoritoPending}
          onClick={() => onToggleFavorito(beca.idBeca)}
          className={`absolute right-2 top-2 z-10 flex size-11 items-center justify-center rounded-full sm:right-3 sm:top-3 ${focusRing}`}
          aria-label={isFavorito ? 'Quitar de favoritos' : 'Guardar en favoritos'}
          aria-pressed={!!isFavorito}
          aria-busy={favoritoPending}
        >
          <span className={`flex size-9 items-center justify-center rounded-full border transition-[color,background-color,transform] duration-150 ease-out active:scale-90 motion-reduce:active:scale-100 ${isFavorito ? 'border-primary/30 bg-primary-wash text-primary' : 'border-hairline text-secondary hover:bg-primary-wash hover:text-primary'}`}>
            <Bookmark className={`size-4 ${isFavorito ? 'fill-current' : ''}`} />
          </span>
        </button>
      )}

      <p className="mt-2 truncate text-xs font-semibold uppercase tracking-[0.08em] text-secondary">{beca.nombreInstitucion}</p>
      <h3 className="mt-1 text-base font-semibold leading-snug text-ink-deep sm:text-lg">
        <Link to={href} className={`line-clamp-2 rounded-lg break-words decoration-1 underline-offset-4 after:absolute after:inset-0 after:content-[''] group-hover:text-primary group-hover:underline ${focusRing}`}>{beca.nombre}</Link>
      </h3>
      <p className="mt-1 truncate text-xs text-body">
        {beca.nombreTipoBeca}{region ? <><span aria-hidden="true"> · </span><span className="sr-only">, </span>{region}</> : null}
      </p>

      {beca.descripcionCorta
        ? <p className="mt-3 line-clamp-3 text-sm leading-relaxed text-ink-deep">{beca.descripcionCorta}</p>
        : <p className="mt-3 text-sm text-body">Revisa el beneficio en la ficha.</p>}

      <div className="mt-auto pt-4">
        <p className="flex items-start gap-1.5 border-t border-hairline pt-3 text-xs text-body tabular">
          <CalendarDays aria-hidden="true" className="mt-px size-3.5 shrink-0 text-secondary" />
          <span>{cierre(beca)}</span>
        </p>
        {/* Parece botón de tienda, pero el clic lo recibe el enlace del título que cubre la tarjeta. */}
        <span aria-hidden="true" className="mt-3 flex min-h-10 items-center justify-center gap-1 rounded-xl border border-primary/25 bg-primary-wash text-sm font-semibold text-primary transition-colors group-hover:border-primary group-hover:bg-primary group-hover:text-white">
          Ver beca <ChevronRight className="size-4" />
        </span>
      </div>
    </article>
  );
}
