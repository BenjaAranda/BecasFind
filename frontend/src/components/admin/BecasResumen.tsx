import type { AdminBecasResumen } from '../../types';
import { ESTADO_DOTS, ESTADO_LABELS } from '../../utils/estadoPostulacion';
import { formatCount } from '../../utils/numbers';
import { card, focusRing } from '../ui/styles';
import { ESTADOS, FILTER_KEYS, type FilterKey, type ListState } from './becaFilters';

interface BecasResumenProps {
  resumen: AdminBecasResumen;
  state: ListState;
  onFilter: (key: FilterKey, value: string) => void;
  onClear: () => void;
}

const pressable = `cursor-pointer text-left transition-[background-color,border-color] duration-150 ${focusRing}`;

/** Resumen de todo el catálogo. Cada cifra es un botón que filtra la lista de abajo; volver a presionarla quita el filtro. */
export default function BecasResumen({ resumen, state, onFilter, onClear }: BecasResumenProps) {
  const filtered = Boolean(state.q) || FILTER_KEYS.some(key => state[key]);
  const dias = String(resumen.diasCierrePronto);
  const toggle = (key: FilterKey, value: string) => onFilter(key, state[key] === value ? '' : value);
  const tiles = [
    { label: 'Todas las becas', count: resumen.total, hint: `${formatCount(resumen.activas)} activas, ${formatCount(resumen.inactivas)} inactivas`, active: !filtered, onClick: onClear },
    { label: 'Publicadas', count: resumen.publicadas, hint: 'Se ven en el explorador', active: state.publicada === 'si', onClick: () => toggle('publicada', 'si') },
    { label: 'No publicadas', count: resumen.noPublicadas, hint: 'Solo se ven en este panel', active: state.publicada === 'no', onClick: () => toggle('publicada', 'no') },
    { label: 'Cierran pronto', count: resumen.cierranPronto, hint: `En los próximos ${dias} días`, active: state.cierre === dias, onClick: () => toggle('cierre', dias) },
  ];
  return (
    <section aria-label="Resumen de becas" className="mb-6 space-y-3">
      <div className="grid grid-cols-2 gap-3 xl:grid-cols-4">
        {tiles.map(tile => <button key={tile.label} type="button" aria-pressed={tile.active} onClick={tile.onClick}
          className={`${card} ${pressable} flex flex-col p-4 ${tile.active ? 'border-primary! bg-primary-wash!' : 'hover:border-primary/40'}`}>
          <span className="block text-sm font-medium text-ink-deep">{tile.label}</span>
          <span className="mt-1 block text-3xl font-semibold tracking-tight text-primary tabular">{formatCount(tile.count)}</span>
          <span className="mt-1 block text-xs text-body">{tile.hint}</span>
        </button>)}
      </div>
      <div className={`${card} p-4`}>
        <h2 className="text-sm font-semibold text-ink-deep">Becas por estado</h2>
        <div aria-hidden="true" className="mt-3 flex h-2.5 gap-0.5 overflow-hidden rounded-full">
          {ESTADOS.filter(estado => resumen.porEstado[estado] > 0).map(estado =>
            <span key={estado} className={`min-w-1 ${ESTADO_DOTS[estado]}`} style={{ flexGrow: resumen.porEstado[estado], flexBasis: 0 }} />)}
        </div>
        <div className="mt-3 grid grid-cols-1 gap-x-3 gap-y-1 sm:grid-cols-2 xl:grid-cols-3">
          {ESTADOS.map(estado => <button key={estado} type="button" aria-pressed={state.estado === estado} onClick={() => toggle('estado', estado)}
            className={`${pressable} flex min-h-11 items-center gap-2 rounded-lg border px-3 text-sm ${state.estado === estado ? 'border-primary bg-primary-wash text-primary' : 'border-transparent text-ink-deep hover:bg-canvas-soft'}`}>
            <span aria-hidden="true" className={`size-2.5 shrink-0 rounded-full ${ESTADO_DOTS[estado]}`} />
            <span className="min-w-0 flex-1">{ESTADO_LABELS[estado]}</span>
            <span className="font-semibold tabular">{formatCount(resumen.porEstado[estado] ?? 0)}</span>
          </button>)}
        </div>
      </div>
    </section>
  );
}
