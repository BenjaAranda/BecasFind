import type { SearchFilterOptions } from '../../services/becaService';
import { filterGroups, type FilterKey, type FilterValues } from './filterGroups';
import { fieldInput, fieldLabel } from '../ui/styles';

interface SearchFiltersProps extends FilterValues {
  options?: SearchFilterOptions;
  catalogError?: string;
  onChange: (key: FilterKey, value: string) => void;
}

/** Filtros de escritorio: listas desplegables nativas, cuyas opciones se abren encima sin agrandar la columna. */
export default function SearchFilters({ options, catalogError, onChange, ...values }: SearchFiltersProps) {
  return (
    <div role="group" aria-label="Filtros de búsqueda" className="space-y-4">
      {catalogError && <p role="alert" className="text-sm text-danger">{catalogError}</p>}
      {filterGroups(options, values).map(group => <div key={group.key}>
        <label htmlFor={group.id} className={fieldLabel}>{group.title}</label>
        <select id={group.id} value={group.value} onChange={event => onChange(group.key, event.target.value)} className={`${fieldInput} pr-8`}>
          <option value="">{group.all}</option>
          {group.items?.map(item => <option key={item.id} value={item.id}>{item.nombre}</option>)}
        </select>
      </div>)}
    </div>
  );
}
