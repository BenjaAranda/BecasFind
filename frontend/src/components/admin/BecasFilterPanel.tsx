import { RotateCcw } from 'lucide-react';
import type { SelectOption } from '../ui/Select';
import Select from '../ui/Select';
import { buttonSecondary, card, fieldLabel } from '../ui/styles';
import { FILTER_KEYS, FILTER_META, type FilterKey, type ListState } from './becaFilters';

interface BecasFilterPanelProps {
  id: string;
  state: ListState;
  options: Record<FilterKey, SelectOption[]>;
  catalogError: boolean;
  onRetryCatalog: () => void;
  onFilter: (key: FilterKey, value: string) => void;
  onClear: () => void;
}

export default function BecasFilterPanel({ id, state, options, catalogError, onRetryCatalog, onFilter, onClear }: BecasFilterPanelProps) {
  return (
    <div id={id} role="group" aria-label="Filtros de becas" className={`${card} mb-4 p-4`}>
      {catalogError && <p role="alert" className="mb-3 text-sm text-danger">No se pudieron cargar todas las opciones. <button type="button" onClick={onRetryCatalog} className="cursor-pointer underline">Reintentar opciones</button></p>}
      <div className="grid grid-cols-1 gap-4 sm:grid-cols-2 xl:grid-cols-4">
        {FILTER_KEYS.map(key => <div key={key} className="min-w-0">
          <label htmlFor={`admin-filter-${key}`} className={fieldLabel}>{FILTER_META[key].title}</label>
          <Select id={`admin-filter-${key}`} label={FILTER_META[key].title} value={state[key]} highlighted={Boolean(state[key])}
            onChange={value => onFilter(key, value)} options={[{ value: '', label: FILTER_META[key].all }, ...options[key]]} />
        </div>)}
      </div>
      <button type="button" onClick={onClear} className={`${buttonSecondary} mt-4 w-full sm:w-auto`}><RotateCcw aria-hidden="true" className="size-4" />Limpiar filtros</button>
    </div>
  );
}
