import { CalendarClock, Eye, EyeOff, LayoutGrid } from 'lucide-react';
import type { AdminBecasResumen } from '../../types';
import { ESTADO_DOTS, type Estado } from '../../utils/estadoPostulacion';
import { formatCount } from '../../utils/numbers';
import { focusRing } from '../ui/styles';
import { ESTADOS, FILTER_KEYS, type FilterKey, type ListState } from './becaFilters';

interface BecasResumenProps {
  resumen: AdminBecasResumen;
  state: ListState;
  onFilter: (key: FilterKey, value: string) => void;
  onClear: () => void;
}

/** Nombres cortos para que los seis estados quepan en una fila; la lista usa el nombre completo. */
const SHORT: Record<Estado, string> = { ABIERTA: 'Abiertas', PROXIMA: 'Próximas', CONVOCATORIA_ANUAL: 'Todos los años', FECHAS_POR_CONFIRMAR: 'Por confirmar', EN_REVISION: 'En revisión', CERRADA: 'Cerradas' };
const pressable = `cursor-pointer border text-left transition-[background-color,border-color,box-shadow,transform] duration-150 ease-out active:scale-[0.98] motion-reduce:active:scale-100 ${focusRing}`;
const tone = (active: boolean) => active ? 'border-primary bg-primary-wash ring-1 ring-inset ring-primary' : 'border-hairline bg-white hover:border-primary-tint hover:shadow-[0_6px_16px_-10px_rgb(26_95_180/0.35)]';

/** Resumen de todo el catálogo. Cada cifra es un botón que filtra la lista de abajo; volver a presionarla quita el filtro. */
export default function BecasResumen({ resumen, state, onFilter, onClear }: BecasResumenProps) {
  const filtered = Boolean(state.q) || FILTER_KEYS.some(key => state[key]);
  const dias = String(resumen.diasCierrePronto);
  const toggle = (key: FilterKey, value: string) => onFilter(key, state[key] === value ? '' : value);
  const tiles = [
    { icon: LayoutGrid, label: 'Todas las becas', count: resumen.total, hint: `${formatCount(resumen.activas)} activas, ${formatCount(resumen.inactivas)} inactivas`, active: !filtered, onClick: onClear },
    { icon: Eye, label: 'Publicadas', count: resumen.publicadas, hint: 'Se ven en el explorador', active: state.publicada === 'si', onClick: () => toggle('publicada', 'si') },
    { icon: EyeOff, label: 'No publicadas', count: resumen.noPublicadas, hint: 'Solo se ven en este panel', active: state.publicada === 'no', onClick: () => toggle('publicada', 'no') },
    { icon: CalendarClock, label: 'Cierran pronto', count: resumen.cierranPronto, hint: `En los próximos ${dias} días`, active: state.cierre === dias, onClick: () => toggle('cierre', dias) },
  ];
  return (
    <section aria-label="Resumen de becas" className="mt-5">
      <div className="grid grid-cols-2 gap-2 sm:gap-3 lg:grid-cols-4">
        {tiles.map(({ icon: Icon, label, count, hint, active, onClick }) => <button key={label} type="button" aria-pressed={active} onClick={onClick}
          className={`${pressable} ${tone(active)} flex min-w-0 items-center gap-3 rounded-2xl p-3`}>
          <span aria-hidden="true" className={`hidden size-11 shrink-0 items-center justify-center rounded-xl sm:flex ${active ? 'bg-primary text-white' : 'bg-primary-wash text-primary'}`}><Icon className="size-5" /></span>
          <span className="min-w-0">
            <span className="block text-sm text-body">{label}</span>
            <span className="block text-2xl font-semibold leading-tight tracking-tight text-ink-deep tabular">{formatCount(count)}</span>
            <span className="hidden text-xs text-body sm:block">{hint}</span>
          </span>
        </button>)}
      </div>
      {/* En móvil la fila se desliza hacia el lado; en escritorio caben todos los estados. */}
      <div role="group" aria-label="Becas por estado" className="-mx-4 mt-3 flex gap-2 overflow-x-auto px-4 py-1 [scrollbar-width:none] sm:mx-0 sm:flex-wrap sm:px-0">
        {ESTADOS.map(estado => <button key={estado} type="button" aria-pressed={state.estado === estado} onClick={() => toggle('estado', estado)}
          className={`${pressable} ${tone(state.estado === estado)} inline-flex min-h-10 shrink-0 items-center gap-2 rounded-full px-3 text-sm text-ink-deep`}>
          <span aria-hidden="true" className={`size-2 shrink-0 rounded-full ${ESTADO_DOTS[estado]}`} />{SHORT[estado]}
          <span className="text-body tabular">{formatCount(resumen.porEstado[estado] ?? 0)}</span>
        </button>)}
      </div>
    </section>
  );
}
