import { useId, useState } from 'react';
import { ChevronDown, Search } from 'lucide-react';
import type { SearchFilterOptions } from '../../services/becaService';
import { fieldInput, focusRing } from '../ui/styles';

type Option = { id: number; nombre: string };

interface SearchFiltersProps {
  options?: SearchFilterOptions;
  catalogError?: string;
  regionId: string;
  idTipoBeca: string;
  idInstitucion: string;
  idTipoInstitucion: string;
  onRegionChange: (v: string) => void;
  onTipoBecaChange: (v: string) => void;
  onInstitucionChange: (v: string) => void;
  onTipoInstitucionChange: (v: string) => void;
}

const normalizar = (texto: string) => texto.normalize('NFD').replace(/\p{Diacritic}/gu, '').toLowerCase();

/** Un grupo de filtros plegable con opciones de una sola elección, como las facetas de una tienda. */
function Facet({ title, all, value, items, onChange, searchable, defaultOpen = true }: {
  title: string; all: string; value: string; items?: Option[]; onChange: (v: string) => void; searchable?: boolean; defaultOpen?: boolean;
}) {
  const name = useId();
  const [filter, setFilter] = useState('');
  // La URL se actualiza en una transición: la elección se refleja al instante y se alinea cuando cambia desde fuera.
  const [current, setCurrent] = useState(value);
  const [seen, setSeen] = useState(value);
  if (seen !== value) { setSeen(value); setCurrent(value); }
  const choose = (id: string) => { setCurrent(id); onChange(id); };
  const selected = items?.find(item => String(item.id) === current)?.nombre;
  const shown = searchable && filter ? items?.filter(item => normalizar(item.nombre).includes(normalizar(filter))) : items;
  const radio = (id: string, label: string) => (
    <label key={id || 'all'} className="flex min-h-10 cursor-pointer items-center gap-3 rounded-lg px-2 text-sm text-ink-deep hover:bg-primary-wash has-[:checked]:font-semibold has-[:checked]:text-primary">
      <input type="radio" name={name} value={id} checked={current === id} onChange={() => choose(id)} className={`size-[1.125rem] shrink-0 cursor-pointer accent-primary ${focusRing}`} />
      <span className="min-w-0 break-words">{label}</span>
    </label>
  );
  return (
    <details open={defaultOpen || !!value} className="group border-b border-hairline py-1 last:border-b-0">
      <summary className={`flex min-h-12 cursor-pointer list-none items-center justify-between gap-3 rounded-lg px-1 [&::-webkit-details-marker]:hidden ${focusRing}`}>
        <span className="min-w-0">
          <span className="block text-sm font-semibold text-ink-deep">{title}</span>
          {selected && <span className="block truncate text-xs text-primary">{selected}</span>}
        </span>
        <ChevronDown aria-hidden="true" className="size-4 shrink-0 text-secondary transition-transform group-open:rotate-180 motion-reduce:transition-none" />
      </summary>
      <div role="radiogroup" aria-label={title} className="pb-3">
        {searchable && (items?.length ?? 0) > 8 && <div className="relative mb-2 px-1">
          <Search aria-hidden="true" className="pointer-events-none absolute left-4 top-1/2 size-4 -translate-y-1/2 text-secondary" />
          <input type="search" value={filter} onChange={event => setFilter(event.target.value)} aria-label={`Buscar en ${title.toLowerCase()}`}
            placeholder="Buscar…" autoComplete="off" className={`${fieldInput} min-h-10 pl-9`} />
        </div>}
        <div className={`space-y-0.5 ${(items?.length ?? 0) > 8 ? 'max-h-64 overflow-y-auto overscroll-contain pr-1' : ''}`}>
          {radio('', all)}
          {shown?.map(item => radio(String(item.id), item.nombre))}
          {shown?.length === 0 && <p className="px-2 py-2 text-sm text-body">Sin coincidencias.</p>}
        </div>
      </div>
    </details>
  );
}

export default function SearchFilters({
  options, catalogError, regionId, idTipoBeca, idInstitucion, idTipoInstitucion,
  onRegionChange, onTipoBecaChange, onInstitucionChange, onTipoInstitucionChange,
}: SearchFiltersProps) {
  const categorias = options?.categorias?.map(item => item.nombre === 'Municipal' ? { ...item, nombre: 'Municipalidades' } : item);
  return (
    <div aria-label="Filtros de búsqueda" role="group">
      {catalogError && <p role="alert" className="mb-2 text-sm text-danger">{catalogError}</p>}
      <Facet title="Tipo de beca" all="Todos" value={idTipoBeca} items={options?.tiposBeca} onChange={onTipoBecaChange} />
      <Facet title="Región" all="Todas" value={regionId} items={options?.regiones} onChange={onRegionChange} searchable defaultOpen={false} />
      <Facet title="Categoría" all="Todas" value={idTipoInstitucion} items={categorias} onChange={onTipoInstitucionChange} />
      <Facet title="Institución" all="Todas" value={idInstitucion} items={options?.instituciones} onChange={onInstitucionChange} searchable defaultOpen={false} />
    </div>
  );
}
