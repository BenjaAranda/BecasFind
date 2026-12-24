import type { SelectOption } from '../ui/Select';
import Select from '../ui/Select';
import { fieldLabel, panel } from '../ui/styles';
import { FILTER_KEYS, FILTER_META, type FilterKey, type ListState } from './becaFilters';

interface BecasFilterPanelProps {
  id: string;
  state: ListState;
  options: Record<FilterKey, SelectOption[]>;
  catalogError: boolean;
  onRetryCatalog: () => void;
  onFilter: (key: FilterKey, value: string) => void;
}

export default function BecasFilterPanel({ id, state, options, catalogError, onRetryCatalog, onFilter }: BecasFilterPanelProps) {
  return (
    <div id={id} role="group" aria-label="Filtros de becas" className={`${panel} mt-2 p-4 transition-[opacity,translate] duration-200 ease-out starting:-translate-y-2 starting:opacity-0 motion-reduce:transition-none sm:p-5`}>
      {catalogError && <p role="alert" className="mb-3 text-sm text-danger">No se pudieron cargar todas las opciones. <button type="button" onClick={onRetryCatalog} className="cursor-pointer underline">Reintentar opciones</button></p>}
      <div className="grid grid-cols-1 gap-4 sm:grid-cols-2 lg:grid-cols-4">
        {FILTER_KEYS.map(key => <div key={key} className="min-w-0">
          <label htmlFor={`admin-filter-${key}`} className={fieldLabel}>{FILTER_META[key].title}</label>
          <Select id={`admin-filter-${key}`} label={FILTER_META[key].title} value={state[key]} highlighted={Boolean(state[key])}
            onChange={value => onFilter(key, value)} options={[{ value: '', label: FILTER_META[key].all }, ...options[key]]} />
        </div>)}
      </div>
    </div>
  );
}
