import type { SearchFilterOptions } from '../../services/becaService';
import { filterGroups, type FilterKey, type FilterValues } from './filterGroups';
import { fieldLabel, fieldHelp } from '../ui/styles';
import Select from '../ui/Select';

interface SearchFiltersProps extends FilterValues {
  options?: SearchFilterOptions;
  catalogError?: string;
  onChange: (key: FilterKey, value: string) => void;
}

/**
 * Filtros de escritorio: listas desplegables propias, que se abren pegadas al botón sin agrandar la columna.
 * Cada lista ofrece solo lo que da becas con los demás filtros; si no queda nada, se desactiva y lo dice.
 */
export default function SearchFilters({ options, catalogError, onChange, ...values }: SearchFiltersProps) {
  return (
    <div role="group" aria-label="Filtros de búsqueda" className="space-y-4">
      {catalogError && <p role="alert" className="text-sm text-danger">{catalogError}</p>}
      {filterGroups(options, values).map(group => <div key={group.key}>
        <label htmlFor={group.id} className={fieldLabel}>{group.title}</label>
        <Select id={group.id} label={group.title} value={group.value} disabled={group.empty} highlighted={Boolean(group.value)}
          aria-describedby={group.empty ? `${group.id}-empty` : undefined} onChange={value => onChange(group.key, value)}
          options={[{ value: '', label: group.empty ? 'No aplica' : group.all }, ...(group.items ?? []).map(item => ({ value: String(item.id), label: item.nombre }))]} />
        {group.empty && <p id={`${group.id}-empty`} className={fieldHelp}>{group.emptyText}.</p>}
      </div>)}
    </div>
  );
}
