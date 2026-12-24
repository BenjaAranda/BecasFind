import { CalendarX, CircleDollarSign, FilePen, FileQuestion, FileText, Unlink, type LucideIcon } from 'lucide-react';
import type { DatoFaltante, InformacionFicha } from '../../types';
import { ESTADO_DOTS, type Estado } from '../../utils/estadoPostulacion';
import type { SelectOption } from '../ui/Select';
import Select from '../ui/Select';
import { fieldLabel, focusRing, panel } from '../ui/styles';
import { FILTER_META, type FilterKey, type ListState } from './becaFilters';

interface BecasFilterPanelProps {
  id: string;
  state: ListState;
  options: Record<FilterKey, SelectOption[]>;
  catalogError: boolean;
  onRetryCatalog: () => void;
  onFilter: (key: FilterKey, value: string) => void;
}

const FALTA_ICONS: Record<DatoFaltante, LucideIcon> = { CIERRE: CalendarX, MONTO: CircleDollarSign, ENLACE: Unlink, DESCRIPCION: FileText };
const INFO_ICONS: Record<InformacionFicha, LucideIcon> = { POR_COMPLETAR: FilePen, INSUFICIENTE: FileQuestion };
/** Nombres cortos para leer los seis estados de un vistazo; la lista y las etiquetas usan el completo. */
const ESTADO_CORTO: Record<Estado, string> = { ABIERTA: 'Abiertas', PROXIMA: 'Próximas', CONVOCATORIA_ANUAL: 'Todos los años', FECHAS_POR_CONFIRMAR: 'Por confirmar', EN_REVISION: 'En revisión', CERRADA: 'Cerradas' };
const legend = 'mb-2 text-sm font-medium text-ink-deep';
const chip = (active: boolean) => `inline-flex min-h-10 cursor-pointer items-center gap-2 border px-3 text-sm transition-[background-color,border-color,transform] duration-150 active:scale-[0.97] motion-reduce:active:scale-100 ${focusRing} ${active ? 'border-primary bg-primary-wash text-primary' : 'border-hairline-strong bg-white text-ink-deep hover:border-primary/50'}`;

/**
 * Filtros de escritorio; en móvil se usa la hoja del explorador (BecasFilterSheet).
 * Cada filtro usa el control que calza con lo que elige: estados con su color, interruptores para pocas opciones
 * excluyentes, listas para las opciones largas e iconos para los datos que faltan.
 */
export default function BecasFilterPanel({ id, state, options, catalogError, onRetryCatalog, onFilter }: BecasFilterPanelProps) {
  const toggle = (key: FilterKey, value: string) => onFilter(key, state[key] === value ? '' : value);
  const segmented = (key: FilterKey, all: string, short: (option: SelectOption) => string = option => option.label) =>
    <fieldset className="min-w-0">
      <legend className={legend}>{FILTER_META[key].title}</legend>
      <div className="flex rounded-xl bg-surface-muted p-1">
        {[{ value: '', label: all }, ...options[key].map(option => ({ value: option.value, label: short(option) }))].map(({ value, label }) =>
          <label key={value} className="relative flex-auto cursor-pointer">
            <input type="radio" name={`admin-filter-${key}`} value={value} checked={state[key] === value} onChange={() => onFilter(key, value)} className="peer sr-only" />
            <span className="flex min-h-9 items-center justify-center whitespace-nowrap rounded-lg px-2 text-sm text-body transition-colors hover:text-primary peer-checked:bg-white peer-checked:font-medium peer-checked:text-primary peer-checked:shadow-[0_1px_3px_rgb(15_23_42/0.16)] peer-focus-visible:outline-2 peer-focus-visible:outline-primary">{label}</span>
          </label>)}
      </div>
    </fieldset>;
  return (
    <div id={id} role="group" aria-label="Filtros de becas" className={`${panel} mt-2 flex flex-col gap-5 p-4 transition-[opacity,translate] duration-200 ease-out starting:-translate-y-2 starting:opacity-0 motion-reduce:transition-none sm:p-5`}>
      <div role="group" aria-labelledby={`${id}-estado`}>
        <p id={`${id}-estado`} className={legend}>{FILTER_META.estado.title}</p>
        <div className="flex flex-wrap gap-2">
          {options.estado.map(({ value }) => <button key={value} type="button" aria-pressed={state.estado === value} onClick={() => toggle('estado', value)} className={`${chip(state.estado === value)} rounded-full`}>
            <span aria-hidden="true" className={`size-2.5 shrink-0 rounded-full ${ESTADO_DOTS[value as Estado]}`} />{ESTADO_CORTO[value as Estado]}
          </button>)}
        </div>
      </div>
      <div className="grid grid-cols-2 gap-5 xl:grid-cols-3">
        {segmented('publicada', 'Todas')}
        {segmented('activa', 'Todas')}
        {segmented('cierre', 'Todos', option => `${option.value} días`)}
      </div>
      <div className="border-t border-hairline pt-5">
        {catalogError && <p role="alert" className="mb-3 text-sm text-danger">No se pudieron cargar todas las opciones. <button type="button" onClick={onRetryCatalog} className="cursor-pointer underline">Reintentar opciones</button></p>}
        <div className="grid grid-cols-4 gap-4">
          {(['cat', 'inst', 'tipo', 'region'] as const).map(key => <div key={key} className="min-w-0">
            <label htmlFor={`admin-filter-${key}`} className={fieldLabel}>{FILTER_META[key].title}</label>
            <Select id={`admin-filter-${key}`} label={FILTER_META[key].title} value={state[key]} highlighted={Boolean(state[key])}
              onChange={value => onFilter(key, value)} options={[{ value: '', label: FILTER_META[key].all }, ...options[key]]} />
          </div>)}
        </div>
      </div>
      <div role="group" aria-labelledby={`${id}-info`} className="border-t border-hairline pt-5">
        <p id={`${id}-info`} className={legend}>{FILTER_META.info.title}</p>
        <div className="flex flex-wrap gap-2">
          {options.info.map(({ value, label }) => {
            const Icon = INFO_ICONS[value as InformacionFicha];
            return <button key={value} type="button" aria-pressed={state.info === value} onClick={() => toggle('info', value)} className={`${chip(state.info === value)} rounded-lg py-1.5 text-left leading-tight`}>
              <Icon aria-hidden="true" className="size-4 shrink-0 text-secondary" />{label}
            </button>;
          })}
        </div>
      </div>
      <div role="group" aria-labelledby={`${id}-falta`} className="border-t border-hairline pt-5">
        <p id={`${id}-falta`} className={legend}>{FILTER_META.falta.title}</p>
        <div className="flex flex-wrap gap-2">
          {options.falta.map(({ value, label }) => {
            const Icon = FALTA_ICONS[value as DatoFaltante];
            return <button key={value} type="button" aria-pressed={state.falta === value} onClick={() => toggle('falta', value)} className={`${chip(state.falta === value)} rounded-lg py-1.5 text-left leading-tight`}>
              <Icon aria-hidden="true" className="size-4 shrink-0 text-secondary" />{label}
            </button>;
          })}
        </div>
      </div>
    </div>
  );
}
