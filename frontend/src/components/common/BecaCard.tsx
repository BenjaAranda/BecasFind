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
 * Tarjeta de producto sin imagen: estado, institución, nombre y el beneficio (descripción corta)
 * en lugar del monto, con el plazo al pie.
 */
export default function BecaCard({ beca, href, isFavorito, onToggleFavorito, favoritoPending }: BecaCardProps) {
  const region = beca.nombreRegion && beca.nombreRegion !== 'Nacional' ? beca.nombreRegion : '';
  return (
    <article className="group relative flex h-full flex-col rounded-2xl border border-hairline bg-white p-4 shadow-[0_1px_2px_rgb(23_55_92/0.05)] transition-[border-color,box-shadow] duration-200 ease-out hover:border-primary-tint hover:shadow-[0_12px_28px_-12px_rgb(26_95_180/0.28)] focus-within:border-secondary sm:p-5 motion-reduce:transition-none">
      {onToggleFavorito && (
        <button
          type="button"
          disabled={favoritoPending}
          onClick={() => onToggleFavorito(beca.idBeca)}
          className={`absolute right-2 top-2 z-10 flex size-11 items-center justify-center rounded-full ${focusRing}`}
          aria-label={isFavorito ? 'Quitar de favoritos' : 'Guardar en favoritos'}
          aria-pressed={!!isFavorito}
          aria-busy={favoritoPending}
        >
          <span className={`flex size-9 items-center justify-center rounded-full border border-hairline bg-white transition-[color,transform] duration-150 ease-out active:scale-90 motion-reduce:active:scale-100 ${isFavorito ? 'text-primary' : 'text-secondary hover:text-primary'}`}>
            <Bookmark className={`size-4 ${isFavorito ? 'fill-current' : ''}`} />
          </span>
        </button>
      )}

      <div className={`flex flex-wrap items-center gap-2 ${onToggleFavorito ? 'pr-10' : ''}`}>
        <EstadoPostulacion beca={beca} />
      </div>
      <p className="mt-3 truncate text-xs font-semibold uppercase tracking-[0.08em] text-secondary">{beca.nombreInstitucion}</p>
      <h3 className="mt-1 text-base font-semibold leading-snug text-ink-deep">
        <Link to={href} className={`line-clamp-2 rounded-lg break-words decoration-1 underline-offset-4 after:absolute after:inset-0 after:content-[''] group-hover:text-primary group-hover:underline ${focusRing}`}>{beca.nombre}</Link>
      </h3>
      <p className="mt-1 truncate text-xs text-body">
        {beca.nombreTipoBeca}{region ? <><span aria-hidden="true"> · </span><span className="sr-only">, </span>{region}</> : null}
      </p>

      <div className="mt-3 rounded-xl bg-canvas-soft px-3 py-2.5">
        <p className="text-[0.6875rem] font-semibold uppercase tracking-[0.08em] text-secondary">Beneficio</p>
        {beca.descripcionCorta
          ? <p className="mt-0.5 line-clamp-3 break-words text-sm leading-relaxed text-ink-deep">{beca.descripcionCorta}</p>
          : <p className="mt-0.5 text-sm text-body">Revisa la ficha para conocer el beneficio.</p>}
      </div>

      <div className="mt-auto flex items-center justify-between gap-3 pt-3">
        <p className="flex min-w-0 items-start gap-1.5 text-xs text-body tabular">
          <CalendarDays aria-hidden="true" className="mt-px size-3.5 shrink-0 text-secondary" />
          <span>{cierre(beca)}</span>
        </p>
        {/* Parece botón, pero el clic lo recibe el enlace del título que cubre la tarjeta. */}
        <span aria-hidden="true" className="inline-flex shrink-0 items-center gap-0.5 text-sm font-semibold text-primary">
          Ver beca <ChevronRight className="size-4 transition-transform group-hover:translate-x-0.5 motion-reduce:transition-none" />
        </span>
      </div>
    </article>
  );
}
