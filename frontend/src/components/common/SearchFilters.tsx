import { useState } from 'react';
import { Check, RotateCcw, Search, X } from 'lucide-react';
import type { SearchFilterOptions } from '../../services/becaService';
import { buttonPrimary, buttonSecondary, fieldInput, fieldLabel, focusRing } from '../ui/styles';

type Option = { id: number; nombre: string };

export type FilterKey = 'region' | 'cat' | 'inst' | 'tipo';

export interface FilterValues {
  region: string;
  cat: string;
  inst: string;
  tipo: string;
}

export interface Shelf {
  id: string;
  label: string;
  hint: string;
}

const normalizar = (texto: string) => texto.normalize('NFD').replace(/\p{Diacritic}/gu, '').toLowerCase();

/** Orden acordado para ambas versiones: región, categoría, institución y tipo de beca. */
function filterGroups(options?: SearchFilterOptions) {
  const categorias = options?.categorias?.map(item => item.nombre === 'Municipal' ? { ...item, nombre: 'Municipalidades' } : item);
  return [
    { key: 'region', id: 'search-region', title: 'Región', all: 'Todas', items: options?.regiones, searchable: true },
    { key: 'cat', id: 'search-category', title: 'Categoría', all: 'Todas', items: categorias, searchable: false },
    { key: 'inst', id: 'search-institution', title: 'Institución', all: 'Todas', items: options?.instituciones, searchable: true },
    { key: 'tipo', id: 'search-type', title: 'Tipo de beca', all: 'Todos', items: options?.tiposBeca, searchable: false },
  ] as const satisfies readonly { key: FilterKey; id: string; title: string; all: string; items?: Option[]; searchable: boolean }[];
}

/** Escritorio: listas desplegables que se superponen al abrirse, sin agrandar el panel. */
export function DesktopFilters({ options, catalogError, values, onChange, onReset }: {
  options?: SearchFilterOptions; catalogError?: string; values: FilterValues;
  onChange: (key: FilterKey, value: string) => void; onReset: () => void;
}) {
  return (
    <div role="group" aria-label="Filtros de búsqueda" className="space-y-4">
      {catalogError && <p role="alert" className="text-sm text-danger">{catalogError}</p>}
      {filterGroups(options).map(group => (
        <div key={group.key}>
          <label htmlFor={group.id} className={fieldLabel}>{group.title}</label>
          <select id={group.id} value={values[group.key]} onChange={event => onChange(group.key, event.target.value)} className={`${fieldInput} pr-8`}>
            <option value="">{group.all}</option>
            {group.items?.map(item => <option key={item.id} value={item.id}>{item.nombre}</option>)}
          </select>
        </div>
      ))}
      <button type="button" onClick={onReset} className={`${buttonSecondary} w-full`}>
        <RotateCcw aria-hidden="true" className="size-4" />Reiniciar filtros
      </button>
    </div>
  );
}

/** Lista de opciones de la columna derecha; refleja la elección al instante aunque la URL cambie en una transición. */
function OptionList({ title, all, items, value, searchable, onChange }: {
  title: string; all: string; items?: Option[]; value: string; searchable: boolean; onChange: (value: string) => void;
}) {
  const [filter, setFilter] = useState('');
  const [current, setCurrent] = useState(value);
  const [seen, setSeen] = useState(value);
  if (seen !== value) { setSeen(value); setCurrent(value); }
  const shown = searchable && filter ? items?.filter(item => normalizar(item.nombre).includes(normalizar(filter))) : items;
  const row = (id: string, label: string) => {
    const checked = current === id;
    return (
      <li key={id || 'all'}>
        <button type="button" role="radio" aria-checked={checked} onClick={() => { setCurrent(id); onChange(id); }}
          className={`flex min-h-12 w-full items-center justify-between gap-3 border-b border-hairline px-4 py-2 text-left text-sm ${focusRing} ${checked ? 'font-semibold text-primary' : 'text-ink-deep'}`}>
          <span className="min-w-0 break-words">{label}</span>
          {checked && <Check aria-hidden="true" className="size-4 shrink-0" />}
        </button>
      </li>
    );
  };
  return (
    <div className="flex min-h-0 flex-1 flex-col">
      {searchable && (items?.length ?? 0) > 8 && <div className="relative border-b border-hairline p-3">
        <Search aria-hidden="true" className="pointer-events-none absolute left-6 top-1/2 size-4 -translate-y-1/2 text-secondary" />
        <input type="search" value={filter} onChange={event => setFilter(event.target.value)} aria-label={`Buscar en ${title.toLowerCase()}`}
          placeholder="Buscar…" autoComplete="off" className={`${fieldInput} min-h-10 pl-9 text-base`} />
      </div>}
      <ul role="radiogroup" aria-label={title} className="min-h-0 flex-1 overflow-y-auto overscroll-contain">
        {row('', all)}
        {shown?.map(item => row(String(item.id), item.nombre))}
        {shown?.length === 0 && <li className="px-4 py-3 text-sm text-body">Sin coincidencias.</li>}
      </ul>
    </div>
  );
}

/**
 * Móvil: hoja a pantalla completa como los filtros de una tienda (Mercado Libre):
 * categorías a la izquierda y las opciones de la categoría elegida a la derecha.
 */
export function MobileFilterSheet({ options, catalogError, values, onChange, shelves, activeShelf, onShelfChange, onReset, onClose, resultsLabel }: {
  options?: SearchFilterOptions; catalogError?: string; values: FilterValues;
  onChange: (key: FilterKey, value: string) => void;
  shelves: readonly Shelf[]; activeShelf: string; onShelfChange: (id: string) => void;
  onReset: () => void; onClose: () => void; resultsLabel: string;
}) {
  const groups = filterGroups(options);
  const [active, setActive] = useState<FilterKey | 'seccion'>('region');
  const current = groups.find(group => group.key === active);
  const tabs = [
    ...groups.map(group => ({ key: group.key, title: group.title, selected: group.items?.find(item => String(item.id) === values[group.key])?.nombre })),
    { key: 'seccion' as const, title: 'Sección', selected: shelves.find(shelf => shelf.id === activeShelf)?.label },
  ];
  return (
    <div id="search-filter-fields" role="dialog" aria-modal="true" aria-labelledby="filters-title" className="fixed inset-0 z-50 flex flex-col bg-white lg:hidden">
      <div className="flex items-center justify-between gap-3 border-b border-hairline px-4 py-2 pt-[max(0.5rem,env(safe-area-inset-top))]">
        <h2 id="filters-title" className="text-lg font-semibold text-ink-deep">Filtrar por</h2>
        <button type="button" onClick={onClose} aria-label="Cerrar filtros" className={`flex size-11 items-center justify-center rounded-full text-secondary hover:bg-surface-muted ${focusRing}`}><X className="size-5" /></button>
      </div>
      {catalogError && <p role="alert" className="border-b border-hairline px-4 py-2 text-sm text-danger">{catalogError}</p>}
      <div className="flex min-h-0 flex-1">
        <div role="tablist" aria-orientation="vertical" aria-label="Categorías de filtro" className="w-[38%] max-w-40 shrink-0 overflow-y-auto border-r border-hairline bg-canvas-soft">
          {tabs.map(tab => {
            const selected = active === tab.key;
            return <button key={tab.key} type="button" role="tab" id={`filter-tab-${tab.key}`} aria-selected={selected} aria-controls="filter-panel" onClick={() => setActive(tab.key)}
              className={`relative block min-h-14 w-full border-b border-hairline px-3 py-2.5 text-left ${focusRing} ${selected ? 'bg-white' : ''}`}>
              {selected && <span aria-hidden="true" className="absolute inset-y-0 left-0 w-1 bg-primary" />}
              <span className={`block text-sm leading-tight ${selected ? 'font-semibold text-ink-deep' : 'text-body'}`}>{tab.title}</span>
              {tab.selected && <span className="mt-0.5 block truncate text-xs text-primary">{tab.selected}</span>}
            </button>;
          })}
        </div>
        <div id="filter-panel" role="tabpanel" aria-labelledby={`filter-tab-${active}`} className="flex min-h-0 min-w-0 flex-1 flex-col">
          {current
            ? <OptionList key={current.key} title={current.title} all={current.all} items={current.items} value={values[current.key]} searchable={current.searchable} onChange={value => onChange(current.key, value)} />
            : <ul role="radiogroup" aria-label="Sección" className="min-h-0 flex-1 overflow-y-auto overscroll-contain">
              {shelves.map(shelf => {
                const checked = shelf.id === activeShelf;
                return <li key={shelf.id || 'todo'}>
                  <button type="button" role="radio" aria-checked={checked} onClick={() => onShelfChange(shelf.id)}
                    className={`flex min-h-14 w-full items-center justify-between gap-3 border-b border-hairline px-4 py-2 text-left ${focusRing}`}>
                    <span className="min-w-0">
                      <span className={`block text-sm ${checked ? 'font-semibold text-primary' : 'text-ink-deep'}`}>{shelf.label}</span>
                      <span className="block text-xs text-body">{shelf.hint}</span>
                    </span>
                    {checked && <Check aria-hidden="true" className="size-4 shrink-0 text-primary" />}
                  </button>
                </li>;
              })}
            </ul>}
        </div>
      </div>
      <div className="grid grid-cols-[auto_1fr] gap-3 border-t border-hairline p-4 pb-[max(1rem,env(safe-area-inset-bottom))]">
        <button type="button" onClick={onReset} className={`${buttonSecondary} min-h-12`}><RotateCcw aria-hidden="true" className="size-4" />Reiniciar filtros</button>
        <button type="button" onClick={onClose} className={`${buttonPrimary} min-h-12 text-base`}>{resultsLabel}</button>
      </div>
    </div>
  );
}
