import type { SearchFilterOptions } from '../../services/becaService';
import { filterGroups, type FilterKey, type FilterValues } from './filterGroups';
import { fieldLabel, fieldSelect, fieldHelp } from '../ui/styles';

interface SearchFiltersProps extends FilterValues {
  options?: SearchFilterOptions;
  catalogError?: string;
  onChange: (key: FilterKey, value: string) => void;
}

/**
 * Filtros de escritorio: listas desplegables nativas, cuyas opciones se abren encima sin agrandar la columna.
 * Cada lista ofrece solo lo que da becas con los demás filtros; si no queda nada, se desactiva y lo dice.
 */
export default function SearchFilters({ options, catalogError, onChange, ...values }: SearchFiltersProps) {
  return (
    <div role="group" aria-label="Filtros de búsqueda" className="space-y-4">
      {catalogError && <p role="alert" className="text-sm text-danger">{catalogError}</p>}
      {filterGroups(options, values).map(group => <div key={group.key}>
        <label htmlFor={group.id} className={fieldLabel}>{group.title}</label>
        <select id={group.id} value={group.value} disabled={group.empty} aria-describedby={group.empty ? `${group.id}-empty` : undefined}
          onChange={event => onChange(group.key, event.target.value)}
          className={`${fieldSelect} [&>option]:bg-white [&>option]:font-normal [&>option]:text-ink-deep ${group.value ? 'border-primary/60 bg-primary-wash font-medium text-primary' : ''}`}>
          <option value="">{group.empty ? 'No aplica' : group.all}</option>
          {group.items?.map(item => <option key={item.id} value={item.id}>{item.nombre}</option>)}
        </select>
        {group.empty && <p id={`${group.id}-empty`} className={fieldHelp}>{group.emptyText}.</p>}
      </div>)}
    </div>
  );
}
