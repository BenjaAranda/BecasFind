import { Link } from 'react-router-dom';
import { Bookmark } from 'lucide-react';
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
function calendario(beca: BecaSummary): { text: string; urgent?: string } {
  const cierre = beca.fechaCierrePostulacion;
  switch (estadoPostulacion(beca)) {
    case 'ABIERTA': {
      if (!cierre) return { text: 'Plazo vigente' };
      const days = daysUntil(cierre);
      const fecha = formatCalendarDate(cierre);
      // Con «Quedan N días» al lado, el año sobra y en móvil cortaba la fecha.
      return { text: `Cierra el ${days <= 14 ? fecha.replace(/ de \d{4}$/, '') : fecha}`, urgent: days <= 14 ? (days <= 0 ? 'Último día' : days === 1 ? 'Queda 1 día' : `Quedan ${days} días`) : undefined };
    }
    case 'PROXIMA': return { text: beca.fechaInicioPostulacion ? `Abre el ${formatCalendarDate(beca.fechaInicioPostulacion)}` : 'Abre pronto' };
    case 'CONVOCATORIA_ANUAL': {
      // Un periodo largo se cortaba en móvil: se muestra su primera frase si cabe; completo se lee en la ficha.
      const periodo = beca.periodoPostulacion?.split(/[.;](?:\s|$)|(?<=^No requiere postulación):/)[0].trim();
      return { text: cierre ? `Último cierre: ${formatCalendarDate(cierre)}` : periodo && periodo.length <= 45 ? periodo : 'Revisa las fechas en la ficha' };
    }
    case 'CERRADA': return { text: cierre ? `Cerró el ${formatCalendarDate(cierre)}` : 'Convocatoria cerrada' };
    default: return { text: 'Revisa el calendario en la ficha' };
  }
}

/**
 * Tarjeta de beca al estilo de una tienda. Desde dos columnas comparte tres filas con sus vecinas (estado, fecha
 * y nombre; tipo; beneficio), así cada parte queda a la misma altura sin reservar espacio vacío. Su `<li>` debe
 * llevar `becaCardItem`.
 */
export default function BecaCard({ beca, href, isFavorito, onToggleFavorito, favoritoPending }: BecaCardProps) {
  const region = beca.nombreRegion && beca.nombreRegion !== 'Nacional' ? beca.nombreRegion : '';
  const fecha = calendario(beca);
  return (
    <article className="group relative flex h-full flex-col rounded-2xl border border-hairline bg-white px-5 pb-5 pt-4 sm:row-span-3 sm:grid sm:grid-rows-subgrid sm:gap-0 shadow-[0_1px_2px_rgb(23_55_92/0.05)] transition-[border-color,box-shadow,transform] duration-200 ease-out hover:-translate-y-0.5 hover:border-primary-tint hover:shadow-[0_12px_28px_-12px_rgb(26_95_180/0.28)] focus-within:border-secondary motion-reduce:transition-none motion-reduce:hover:translate-y-0">
      <div>
        <div className="flex h-9 items-center justify-between gap-3">
          <div className="flex min-w-0 flex-col">
            <EstadoPostulacion beca={beca} />
            <p className="mt-0.5 truncate text-xs leading-4 text-body tabular">{fecha.text}{fecha.urgent && <> · <strong className="font-semibold text-pending">{fecha.urgent}</strong></>}</p>
          </div>
          {onToggleFavorito && (
            <button
              type="button"
              disabled={favoritoPending}
              onClick={() => onToggleFavorito(beca.idBeca)}
              className={`relative z-10 -mr-2 flex size-11 shrink-0 items-center justify-center rounded-full ${focusRing}`}
              aria-label={isFavorito ? 'Quitar de favoritos' : 'Guardar en favoritos'}
              aria-pressed={!!isFavorito}
              aria-busy={favoritoPending}
            >
              <span className={`flex size-9 items-center justify-center rounded-full border transition-[color,background-color,transform] duration-150 ease-out active:scale-90 motion-reduce:active:scale-100 ${isFavorito ? 'border-primary/30 bg-primary-wash text-primary' : 'border-hairline text-secondary hover:bg-primary-wash hover:text-primary'}`}>
                <Bookmark className={`size-4 ${isFavorito ? 'fill-current' : ''}`} />
              </span>
            </button>
          )}
        </div>
        <p className="mt-4 line-clamp-2 text-[0.9375rem] font-semibold uppercase leading-snug tracking-[0.04em] text-secondary">{beca.nombreInstitucion}</p>
        <h3 className="mt-1 text-base font-semibold leading-snug text-ink-deep sm:text-[1.0625rem]">
          <Link to={href} className={`line-clamp-2 rounded-lg break-words decoration-1 underline-offset-4 after:absolute after:inset-0 after:content-[''] group-hover:text-primary group-hover:underline ${focusRing}`}>{beca.nombre}</Link>
        </h3>
      </div>

      <p className="flex min-w-0 items-center gap-2 pt-2 text-xs text-body">
        <span className="shrink-0 rounded-md bg-surface-muted px-2 py-0.5 font-medium text-slate-700">{beca.nombreTipoBeca}</span>
        {region && <span className="truncate"><span className="sr-only">Región: </span>{region}</span>}
      </p>

      <p className={`mt-3 line-clamp-3 text-sm leading-relaxed ${beca.descripcionCorta ? 'text-ink-deep' : 'text-body'}`}>
        {beca.descripcionCorta || 'Revisa el beneficio en la ficha.'}
      </p>
    </article>
  );
}
