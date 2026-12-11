import type { SearchFilterOptions } from '../../services/becaService';
import { buttonPrimary, buttonSecondary, fieldInput, fieldLabel } from '../ui/styles';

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
  onSearch: () => void;
  onReset: () => void;
  /** Cerrar el panel en pantallas pequeñas después de aplicar. */
  onDone?: () => void;
}

/** Filtros del buscador. RSH y NEM viven en el perfil y se usan solo en «Recomendadas». */
export default function SearchFilters({
  options, catalogError, regionId, idTipoBeca, idInstitucion, idTipoInstitucion,
  onRegionChange, onTipoBecaChange, onInstitucionChange, onTipoInstitucionChange,
  onSearch, onReset, onDone,
}: SearchFiltersProps) {
  const select = (id: string, label: string, value: string, onChange: (v: string) => void, all: string, items?: { id: number; nombre: string }[], rename?: (n: string) => string) =>
    <div>
      <label htmlFor={id} className={fieldLabel}>{label}</label>
      <select id={id} value={value} onChange={e => onChange(e.target.value)} className={`${fieldInput} pr-8`}>
        <option value="">{all}</option>
        {items?.map(item => <option key={item.id} value={item.id}>{rename ? rename(item.nombre) : item.nombre}</option>)}
      </select>
    </div>;

  return (
    <form aria-label="Filtros de búsqueda" className="space-y-5" onSubmit={event => { event.preventDefault(); onSearch(); onDone?.(); }}>
      {catalogError && <p role="alert" className="text-sm text-danger">{catalogError}</p>}
      <fieldset className="space-y-4">
        <legend className="sr-only">Beca e institución</legend>
        {select('search-region', 'Región', regionId, onRegionChange, 'Todas', options?.regiones)}
        {select('search-type', 'Tipo de beca', idTipoBeca, onTipoBecaChange, 'Todos', options?.tiposBeca)}
        {select('search-institution', 'Institución', idInstitucion, onInstitucionChange, 'Todas', options?.instituciones)}
        {select('search-category', 'Categoría', idTipoInstitucion, onTipoInstitucionChange, 'Todas', options?.categorias, n => n === 'Municipal' ? 'Municipalidades' : n)}
      </fieldset>
      <div className="flex flex-col gap-2 border-t border-hairline pt-5">
        <button type="submit" className={buttonPrimary}>Aplicar filtros</button>
        <button type="button" onClick={onReset} className={buttonSecondary}>Reiniciar filtros</button>
      </div>
    </form>
  );
}
