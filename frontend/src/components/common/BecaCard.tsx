import { Link } from 'react-router-dom';
import { Bookmark, CalendarDays, ChevronRight } from 'lucide-react';
import { estadoPostulacion } from '../../utils/estadoPostulacion';
import { type BecaSummary } from '../../types';
import { formatCalendarDate } from '../../utils/dates';
import EstadoPostulacion from './EstadoPostulacion';
import { tipoBecaVisual } from './tipoBecaVisual';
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
 * Tarjeta tipo «producto» de tienda: imagen arriba (icono del tipo de beca sobre fondo suave),
 * marca (institución), nombre, «precio» (monto) y plazo, como Falabella, Paris o Adidas.
 */
export default function BecaCard({ beca, href, isFavorito, onToggleFavorito, favoritoPending }: BecaCardProps) {
  const { icon: Icon, wash, ink } = tipoBecaVisual(beca.nombreTipoBeca);
  const region = beca.nombreRegion && beca.nombreRegion !== 'Nacional' ? beca.nombreRegion : '';
  return (
    <article className="group relative flex h-full overflow-hidden rounded-2xl border border-hairline bg-white shadow-[0_1px_2px_rgb(23_55_92/0.05)] transition-[border-color,box-shadow,transform] duration-200 ease-out hover:-translate-y-0.5 hover:border-primary-tint hover:shadow-[0_12px_28px_-12px_rgb(26_95_180/0.28)] focus-within:border-secondary sm:flex-col motion-reduce:transition-none motion-reduce:hover:translate-y-0">
      <div className={`relative flex w-28 shrink-0 items-center justify-center sm:aspect-[2/1] sm:w-auto ${wash}`}>
        <span aria-hidden="true" className={`flex size-14 items-center justify-center rounded-full bg-white/70 shadow-[0_8px_24px_-12px_rgb(23_55_92/0.35)] transition-transform duration-300 ease-out group-hover:scale-105 motion-reduce:transition-none sm:size-20 ${ink}`}>
          <Icon className="size-7 sm:size-10" strokeWidth={1.75} />
        </span>
      </div>

      {onToggleFavorito && (
        <button
          type="button"
          disabled={favoritoPending}
          onClick={() => onToggleFavorito(beca.idBeca)}
          className={`absolute right-1 top-1 z-10 flex size-11 items-center justify-center rounded-full sm:right-2 sm:top-2 ${focusRing}`}
          aria-label={isFavorito ? 'Quitar de favoritos' : 'Guardar en favoritos'}
          aria-pressed={!!isFavorito}
          aria-busy={favoritoPending}
        >
          <span className={`flex size-9 items-center justify-center rounded-full bg-white shadow-[0_2px_8px_-2px_rgb(23_55_92/0.3)] transition-[color,transform] duration-150 ease-out active:scale-90 motion-reduce:active:scale-100 ${isFavorito ? 'text-primary' : 'text-secondary hover:text-primary'}`}>
            <Bookmark className={`size-4 ${isFavorito ? 'fill-current' : ''}`} />
          </span>
        </button>
      )}
      <div className={`flex min-w-0 flex-1 flex-col p-3 sm:p-4 ${onToggleFavorito ? 'pr-11 sm:pr-4' : ''}`}>
        {/* Un solo estado: en móvil va sobre el nombre; desde sm flota sobre la «imagen», como la etiqueta de oferta de una tienda. */}
        <div className="mb-2 self-start sm:absolute sm:left-3 sm:top-3 sm:mb-0 sm:max-w-[calc(100%-4.5rem)] sm:rounded-full sm:bg-white sm:shadow-[0_2px_8px_-2px_rgb(23_55_92/0.25)]"><EstadoPostulacion beca={beca} /></div>
        <p className="truncate text-xs font-semibold uppercase tracking-[0.08em] text-secondary">{beca.nombreInstitucion}</p>
        <h3 className="mt-1 text-[0.9375rem] font-semibold leading-snug text-ink-deep sm:text-base">
          <Link to={href} className={`line-clamp-3 rounded-lg break-words decoration-1 underline-offset-4 after:absolute after:inset-0 after:content-[''] group-hover:text-primary group-hover:underline sm:line-clamp-2 ${focusRing}`}>{beca.nombre}</Link>
        </h3>
        <p className="mt-1 truncate text-xs text-body">
          {beca.nombreTipoBeca}{region ? <><span aria-hidden="true"> · </span><span className="sr-only">, </span>{region}</> : null}
        </p>

        <div className="mt-auto pt-3">
          {beca.montoCobertura
            ? <p className="line-clamp-2 break-words text-base font-bold leading-snug text-ink-deep sm:text-lg">{beca.montoCobertura}</p>
            : <p className="text-sm text-body">Monto no publicado</p>}
          <p className="mt-1 flex items-start gap-1.5 text-xs text-body tabular">
            <CalendarDays aria-hidden="true" className="mt-px size-3.5 shrink-0 text-secondary" />
            <span>{cierre(beca)}</span>
          </p>
          {/* Parece botón de tienda, pero el clic lo recibe el enlace del título que cubre la tarjeta. */}
          <span aria-hidden="true" className="mt-3 hidden min-h-10 items-center justify-center gap-1 rounded-xl border border-primary/25 bg-primary-wash text-sm font-semibold text-primary transition-colors group-hover:border-primary group-hover:bg-primary group-hover:text-white sm:flex">
            Ver beca <ChevronRight className="size-4" />
          </span>
        </div>
      </div>
    </article>
  );
}
