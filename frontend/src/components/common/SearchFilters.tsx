import { useState, useEffect } from 'react';
import { becaService, type SearchFilterOptions } from '../../services/becaService';
import { Search, SlidersHorizontal } from 'lucide-react';
import DraftInput from './DraftInput';

interface SearchFiltersProps {
  vista: string;
  rsh: string;
  nem: string;
  regionId: string;
  query: string;
  idTipoBeca: string;
  idInstitucion: string;
  idTipoInstitucion: string;
  sort: string;
  onRshChange: (v: string) => void;
  onNemChange: (v: string) => void;
  onRegionChange: (v: string) => void;
  onQueryChange: (v: string) => void;
  onTipoBecaChange: (v: string) => void;
  onInstitucionChange: (v: string) => void;
  onTipoInstitucionChange: (v: string) => void;
  onSortChange: (v: string) => void;
  onSearch: () => void;
  onUseProfile?: () => void;
  onReset?: () => void;
}

const field = 'w-full min-h-11 px-3 py-2 border border-[#94a3b8] rounded-md text-sm bg-white text-slate-800 placeholder:text-slate-400 focus:ring-2 focus:ring-[#0b3c75] focus:border-[#0b3c75] outline-none';
const label = 'block text-sm font-medium text-slate-700 mb-1';

export default function SearchFilters({
  vista, rsh, nem, regionId, query, idTipoBeca, idInstitucion, idTipoInstitucion, sort,
  onRshChange, onNemChange, onRegionChange, onQueryChange,
  onTipoBecaChange, onInstitucionChange, onTipoInstitucionChange, onSortChange,
  onSearch, onUseProfile, onReset,
}: SearchFiltersProps) {
  const [expanded, setExpanded] = useState(false);
  const [options, setOptions] = useState<SearchFilterOptions>();
  const [catalogError, setCatalogError] = useState('');

  useEffect(() => {
    const controller = new AbortController();
    becaService.searchFilters(vista, controller.signal)
      .then(({ data }) => setOptions(data.data))
      .catch(() => {
        if (!controller.signal.aborted) setCatalogError('No pudimos cargar las opciones de los filtros. Recarga la página para volver a intentarlo.');
      });
    return () => controller.abort();
  }, [vista]);

  const activeFilters = [rsh, nem, regionId, idTipoBeca, idInstitucion, idTipoInstitucion].filter(Boolean).length;

  return (
    <form aria-label="Filtros de búsqueda" className="bg-white rounded-lg border border-[#dbe3ed] p-4 sm:p-5 shadow-sm"
      onSubmit={event => { event.preventDefault(); onSearch(); }}>
      <div>
        <label htmlFor="search-query" className={label}>Buscar</label>
        <div className="relative">
          <Search className="pointer-events-none absolute left-3 top-1/2 -translate-y-1/2 w-4 h-4 text-slate-400" aria-hidden="true" />
          <DraftInput
            type="search"
            id="search-query" maxLength={200} value={query}
            onValueChange={onQueryChange}
            placeholder="Nombre o descripción de la beca"
            className={`${field} pl-9`}
          />
        </div>
      </div>

      <div className="flex items-center justify-between gap-2 mt-4 lg:mt-5 lg:mb-3">
        <h2 className="flex items-center gap-2 text-sm font-semibold uppercase tracking-wide text-[#0b3c75]">
          <SlidersHorizontal className="w-4 h-4" aria-hidden="true" />
          Filtros{activeFilters > 0 && <span className="rounded-full bg-[#0b3c75] px-2 py-0.5 text-xs normal-case tracking-normal text-white">{activeFilters}</span>}
        </h2>
        <button type="button" aria-expanded={expanded} aria-controls="search-filter-fields" onClick={() => setExpanded(value => !value)} className="lg:hidden min-h-11 px-2 text-sm text-[#0b3c75] underline underline-offset-4 focus-visible:outline-2 cursor-pointer">{expanded ? 'Ocultar filtros' : 'Mostrar filtros'}</button>
      </div>

      <div id="search-filter-fields" className={`${expanded ? 'block' : 'hidden'} lg:block space-y-4 mt-3 lg:mt-0`}>
        {catalogError && <p role="alert" className="text-sm text-red-700">{catalogError}</p>}
        <div className="grid grid-cols-2 gap-3">
          <div>
            <label htmlFor="search-rsh" className={label}>RSH (%)</label>
            <DraftInput type="number" min="0" max="100" inputMode="numeric" id="search-rsh" value={rsh} onValueChange={onRshChange}
              placeholder="Ej: 60" className={field} />
          </div>
          <div>
            <label htmlFor="search-nem" className={label}>Tu promedio NEM</label>
            <DraftInput type="number" min="1.0" max="7.0" step="0.1" inputMode="decimal" id="search-nem" value={nem} onValueChange={onNemChange}
              placeholder="Ej: 5.5" className={field} />
          </div>
        </div>
        <p className="text-xs text-slate-500 -mt-2">Las becas que no publican un límite de RSH o NEM siguen apareciendo.</p>
        <div>
          <label htmlFor="search-region" className={label}>Región</label>
          <select id="search-region" value={regionId} onChange={e => onRegionChange(e.target.value)} className={field}>
            <option value="">Todas</option>
            {options?.regiones?.map(r => <option key={r.id} value={r.id}>{r.nombre}</option>)}
          </select>
        </div>
        <div>
          <label htmlFor="search-type" className={label}>Tipo de beca</label>
          <select id="search-type" value={idTipoBeca} onChange={e => onTipoBecaChange(e.target.value)} className={field}>
            <option value="">Todos</option>
            {options?.tiposBeca?.map(t => <option key={t.id} value={t.id}>{t.nombre}</option>)}
          </select>
        </div>
        <div>
          <label htmlFor="search-institution" className={label}>Institución</label>
          <select id="search-institution" value={idInstitucion} onChange={e => onInstitucionChange(e.target.value)} className={field}>
            <option value="">Todas</option>
            {options?.instituciones?.map(i => <option key={i.id} value={i.id}>{i.nombre}</option>)}
          </select>
        </div>
        <div>
          <label htmlFor="search-category" className={label}>Categoría</label>
          <select id="search-category" value={idTipoInstitucion} onChange={e => onTipoInstitucionChange(e.target.value)} className={field}>
            <option value="">Todas</option>
            {options?.categorias?.map(t => <option key={t.id} value={t.id}>{t.nombre === 'Municipal' ? 'Municipalidades' : t.nombre}</option>)}
          </select>
        </div>
        <div>
          <label htmlFor="search-sort" className={label}>Ordenar por</label>
          <select id="search-sort" value={sort} onChange={e => onSortChange(e.target.value)} aria-describedby={sort.startsWith('monto') ? 'coverage-order-note' : undefined}
            className={field}>
            <option value="relevancia">Más relevantes</option>
            <option value="fechaAsc">Más próximas a vencer</option>
            <option value="fechaDesc">Mayor plazo</option>
            <option value="montoAsc">Menor importe dentro de cada grupo</option>
            <option value="montoDesc">Mayor importe dentro de cada grupo</option>
          </select>
        </div>

        {onUseProfile && (
          <button type="button" onClick={onUseProfile} className="w-full text-sm text-[#0b3c75] min-h-11 py-1 cursor-pointer focus-visible:outline-2 focus-visible:outline-offset-2">
            Usar mi perfil
          </button>
        )}

        <div className="flex gap-2 pt-1">
          {onReset && (
            <button type="button" onClick={onReset}
              className="flex-1 min-h-11 text-sm text-slate-700 border border-[#cbd5e1] rounded-md hover:bg-slate-50 cursor-pointer focus-visible:outline-2 focus-visible:outline-offset-2">
              Reiniciar filtros
            </button>
          )}
          <button type="submit"
            className="flex-1 min-h-11 flex items-center justify-center gap-2 bg-[#0b3c75] hover:bg-[#082e5b] text-white font-medium px-4 rounded-md transition cursor-pointer text-sm focus-visible:outline-2 focus-visible:outline-offset-2">
            <Search className="w-4 h-4" aria-hidden="true" />
            Buscar becas
          </button>
        </div>
      </div>
    </form>
  );
}
