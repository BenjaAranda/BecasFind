import { Link } from 'react-router-dom';
import { estadoPostulacion } from '../../utils/estadoPostulacion';
import { type BecaSummary } from '../../types';
import { Calendar, Building2, Tag, MapPin, Bookmark, ArrowRight } from 'lucide-react';
import { formatCalendarDate } from '../../utils/dates';
import EstadoPostulacion from './EstadoPostulacion';

interface BecaCardProps {
  beca: BecaSummary;
  isFavorito?: boolean;
  onToggleFavorito?: (id: string) => void;
  favoritoPending?: boolean;
}

export default function BecaCard({ beca, isFavorito, onToggleFavorito, favoritoPending }: BecaCardProps) {
  const href = `/becas/${beca.idBeca}`;
  const cierre = beca.convocatoriaAnual && beca.estadoActiva && estadoPostulacion(beca) === 'CONVOCATORIA_ANUAL'
    ? (beca.fechaCierrePostulacion ? `Último cierre: ${formatCalendarDate(beca.fechaCierrePostulacion)}` : 'Se convoca todos los años')
    : `Cierre: ${formatCalendarDate(beca.fechaCierrePostulacion)}`;

  return (
    <article className="group relative bg-white rounded-lg border border-[#dbe3ed] p-5 shadow-sm hover:border-[#375b80] hover:shadow-md transition h-full flex flex-col">
      <div className="flex items-start justify-between gap-2 mb-3">
        <div className="flex flex-wrap items-center gap-2 min-w-0">
          <EstadoPostulacion beca={beca} />
          <span className="text-xs font-medium px-2 py-1 bg-[#eff6ff] text-[#0b3c75] rounded-full break-words min-w-0">
            {beca.nombreTipoBeca}
          </span>
        </div>
        {onToggleFavorito && (
          <button
            disabled={favoritoPending}
            onClick={(e) => { e.stopPropagation(); e.preventDefault(); onToggleFavorito(beca.idBeca); }}
            className={`relative z-10 -mt-2 -mr-2 min-h-11 min-w-11 flex items-center justify-center rounded-md focus-visible:outline-2 focus-visible:outline-offset-2 transition cursor-pointer shrink-0 ${isFavorito ? 'text-[#0b3c75] bg-[#eff6ff] hover:bg-blue-100' : 'text-[#375b80] hover:text-[#0b3c75] hover:bg-[#eff6ff]'}`}
            aria-label={isFavorito ? 'Quitar de favoritos' : 'Guardar en favoritos'}
            aria-pressed={!!isFavorito}
            aria-busy={favoritoPending}
          >
            <Bookmark className={`w-4 h-4 ${isFavorito ? 'fill-current' : ''}`} />
          </button>
        )}
      </div>

      <h3 className="font-sans font-semibold text-xl text-[#0b3c75] leading-snug mb-2 break-words">
        {/* El título es un enlace real: Ctrl+clic, clic central y «copiar enlace» funcionan. El área de la tarjeta lo extiende. */}
        <Link to={href} className="hover:underline decoration-1 underline-offset-4 focus-visible:outline-2 focus-visible:outline-offset-2 after:absolute after:inset-0 after:content-['']">{beca.nombre}</Link>
      </h3>

      {beca.descripcionCorta && (
        <p className="text-sm leading-relaxed text-slate-600 mb-4 line-clamp-2">{beca.descripcionCorta}</p>
      )}

      <dl className="space-y-2 text-sm text-slate-600 mt-auto pt-4 border-t border-[#e5ebf2]">
        <div className="flex items-center gap-2">
          <dt className="sr-only">Institución</dt>
          <Building2 className="w-4 h-4 text-slate-400 shrink-0" aria-hidden="true" />
          <dd className="truncate">{beca.nombreInstitucion}</dd>
        </div>
        {beca.montoCobertura && (
          <div className="flex items-start gap-2">
            <dt className="sr-only">Cobertura</dt>
            <Tag className="w-4 h-4 text-slate-400 shrink-0 mt-0.5" aria-hidden="true" />
            <dd className="font-medium text-[#0b3c75] line-clamp-2 break-words">{beca.montoCobertura}</dd>
          </div>
        )}
        <div className="flex flex-wrap items-center gap-x-4 gap-y-2">
          <div className="flex items-center gap-2 min-w-0">
            <dt className="sr-only">Región</dt>
            <MapPin className="w-4 h-4 text-slate-400 shrink-0" aria-hidden="true" />
            <dd className="truncate">{beca.nombreRegion}</dd>
          </div>
          <div className="flex items-center gap-2 min-w-0">
            <dt className="sr-only">Plazo</dt>
            <Calendar className="w-4 h-4 text-slate-400 shrink-0" aria-hidden="true" />
            <dd className="truncate">{cierre}</dd>
          </div>
        </div>
      </dl>
      <span aria-hidden="true" className="mt-4 inline-flex items-center gap-1 text-sm font-medium text-[#0b3c75] group-hover:underline underline-offset-4">
        Ver detalle <ArrowRight size={16} className="transition group-hover:translate-x-0.5" />
      </span>
    </article>
  );
}
