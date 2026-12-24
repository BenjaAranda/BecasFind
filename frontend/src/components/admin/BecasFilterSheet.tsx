import type { SelectOption } from '../ui/Select';
import TabSheet from '../common/TabSheet';
import { ESTADO_DOTS, type Estado } from '../../utils/estadoPostulacion';
import { FILTER_META, type FilterKey, type ListState } from './becaFilters';

/** Primero los filtros del explorador, en su mismo orden; después los que solo tiene la administración. */
const TABS: FilterKey[] = ['region', 'cat', 'inst', 'tipo', 'estado', 'publicada', 'activa', 'cierre', 'info', 'falta'];
const CATALOG = new Set<FilterKey>(['region', 'cat', 'inst', 'tipo']);

interface BecasFilterSheetProps {
  open: boolean;
  state: ListState;
  options: Record<FilterKey, SelectOption[]>;
  catalogStatus: 'pending' | 'ready' | 'error';
  resultsLabel: string;
  activeCount: number;
  onRetryCatalog: () => void;
  onFilter: (key: FilterKey, value: string) => void;
  onReset: () => void;
  onClose: () => void;
}

/** Filtros del panel en móvil: la misma hoja con pestañas del explorador. */
export default function BecasFilterSheet({ open, state, options, catalogStatus, resultsLabel, activeCount, onRetryCatalog, onFilter, onReset, onClose }: BecasFilterSheetProps) {
  const catalogNotice = catalogStatus === 'ready' ? undefined : catalogStatus === 'pending' ? { summary: 'Cargando…', content: 'Cargando opciones…' }
    : { summary: 'Sin opciones', content: <p role="alert">No se pudieron cargar las opciones. <button type="button" onClick={onRetryCatalog} className="min-h-11 cursor-pointer text-primary underline">Reintentar opciones</button></p> };
  return <TabSheet open={open} initialTab="region" title="Filtrar becas" resultsLabel={resultsLabel} activeCount={activeCount}
    onChoose={onFilter} onReset={onReset} onClose={onClose}
    tabs={TABS.map(key => ({ id: key, label: FILTER_META[key].title, value: state[key], searchable: options[key].length > 8,
      notice: CATALOG.has(key) ? catalogNotice : undefined,
      choices: [{ value: '', label: FILTER_META[key].all }, ...options[key].map(option => ({ ...option, dot: key === 'estado' ? ESTADO_DOTS[option.value as Estado] : undefined }))] }))} />;
}
