import { useEffect, useRef, useState, type ReactNode } from 'react';
import { Check, X } from 'lucide-react';
import { buttonPrimary, buttonSecondary, fieldInput, focusRing } from '../ui/styles';

/** `dot` es la clase de color del punto que acompaña a un estado. */
export type SheetChoice = { value: string; label: string; hint?: string; dot?: string };
export type SheetTabData<T extends string> = {
  id: T; label: string; value: string; choices: SheetChoice[]; searchable?: boolean;
  /** Orden o sección: siempre tienen valor, así que no se marcan como filtro. */
  neutral?: boolean;
  /** Reemplaza las opciones cuando no hay nada que elegir; `summary` va bajo el nombre de la pestaña. */
  notice?: { summary: string; content: ReactNode };
};

interface TabSheetProps<T extends string> {
  open: boolean;
  initialTab: T;
  title: string;
  tabs: SheetTabData<T>[];
  resultsLabel: string;
  activeCount: number;
  onChoose: (tab: T, value: string) => void;
  onReset: () => void;
  onClose: () => void;
}

const normalizar = (texto: string) => texto.normalize('NFD').replace(/\p{Diacritic}/gu, '').toLowerCase();

/**
 * Hoja de filtros de móvil, como la de Mercado Libre: a la izquierda las categorías de filtro,
 * a la derecha las opciones de la categoría elegida. Cada elección se aplica al instante.
 */
export default function TabSheet<T extends string>({ open, initialTab, title: heading, tabs, resultsLabel, activeCount, onChoose, onReset, onClose }: TabSheetProps<T>) {
  const [tab, setTab] = useState<T>(initialTab);
  const [seenOpen, setSeenOpen] = useState(open);
  const [filter, setFilter] = useState('');
  if (seenOpen !== open) { setSeenOpen(open); if (open) { setTab(initialTab); setFilter(''); } }
  const title = useRef<HTMLHeadingElement>(null);

  useEffect(() => {
    if (!open) return;
    title.current?.focus();
    const escape = (event: KeyboardEvent) => { if (event.key === 'Escape') onClose(); };
    const previous = document.body.style.overflow;
    document.body.style.overflow = 'hidden';
    window.addEventListener('keydown', escape);
    return () => { window.removeEventListener('keydown', escape); document.body.style.overflow = previous; };
  }, [open, onClose]);

  if (!open) return null;

  const active = tabs.find(item => item.id === tab) ?? tabs[0];
  const selectedLabel = (item: SheetTabData<T>) => item.choices.find(choice => choice.value === item.value)?.label;
  const shown = active.searchable && filter ? active.choices.filter(choice => !choice.value || normalizar(choice.label).includes(normalizar(filter))) : active.choices;

  let list: ReactNode = shown.map(choice => {
    const checked = active.value === choice.value;
    return <label key={choice.value || 'all'} className={`flex min-h-14 cursor-pointer items-center gap-3 border-b border-hairline px-4 py-2 last:border-b-0 ${checked ? 'bg-primary-wash' : 'active:bg-surface-muted'}`}>
      <input type="radio" name={`sheet-${active.id}`} value={choice.value} checked={checked} onChange={() => onChoose(active.id, choice.value)} className="peer sr-only" />
      {choice.dot && <span aria-hidden="true" className={`size-2.5 shrink-0 rounded-full ${choice.dot}`} />}
      <span className="min-w-0 flex-1">
        <span className={`block text-[0.9375rem] leading-snug ${checked ? 'font-semibold text-primary' : 'text-ink-deep'}`}>{choice.label}</span>
        {choice.hint && <span className="mt-0.5 block text-xs text-body">{choice.hint}</span>}
      </span>
      <span aria-hidden="true" className={`flex size-6 shrink-0 items-center justify-center rounded-full border-2 peer-focus-visible:outline-2 peer-focus-visible:outline-offset-2 peer-focus-visible:outline-primary ${checked ? 'border-primary bg-primary text-white' : 'border-hairline-strong'}`}>
        {checked && <Check className="size-3.5" strokeWidth={3} />}
      </span>
    </label>;
  });
  if (shown.length <= 1 && filter) list = <>{list}<p className="px-4 py-3 text-sm text-body">Sin coincidencias.</p></>;
  if (active.notice) list = <div className="px-4 py-6 text-sm leading-relaxed text-body">{active.notice.content}</div>;

  return (
    <div className="fixed inset-0 z-50 flex flex-col justify-end lg:hidden">
      <div aria-hidden="true" onClick={onClose} className="absolute inset-0 bg-ink-deep/45" />
      <div role="dialog" aria-modal="true" aria-labelledby="filters-title" className="relative flex h-[80dvh] flex-col overflow-hidden rounded-t-3xl bg-white shadow-[0_-12px_40px_-12px_rgb(23_55_92/0.45)]">
        <div className="flex items-center justify-between gap-3 border-b border-hairline px-4 py-2">
          <h2 id="filters-title" ref={title} tabIndex={-1} className="text-lg font-semibold text-ink-deep outline-none">{heading}</h2>
          <button type="button" onClick={onClose} aria-label="Cerrar filtros" className={`flex size-11 items-center justify-center rounded-full text-secondary hover:bg-surface-muted ${focusRing}`}><X className="size-5" /></button>
        </div>
        <div className="flex min-h-0 flex-1">
          <div role="tablist" aria-orientation="vertical" aria-label="Categorías de filtro" className="w-[38%] max-w-40 shrink-0 overflow-y-auto bg-canvas-soft">
            {tabs.map(item => {
              const selected = item.id === active.id;
              const label = selectedLabel(item);
              const marked = !item.neutral && item.value !== '';
              return <button key={item.id} type="button" role="tab" aria-selected={selected} aria-controls="sheet-panel" id={`sheet-tab-${item.id}`}
                onClick={() => { setTab(item.id); setFilter(''); }}
                className={`relative block min-h-16 w-full border-b border-hairline px-3 py-2.5 text-left ${focusRing} ${selected ? 'bg-white' : ''}`}>
                {selected && <span aria-hidden="true" className="absolute inset-y-2 left-0 w-1 rounded-r-full bg-primary" />}
                <span className={`flex items-center gap-1.5 text-sm ${selected ? 'font-semibold text-primary' : 'font-medium text-ink-deep'}`}>
                  {item.label}{marked && <span aria-label="con filtro" className="size-2 rounded-full bg-primary" />}
                </span>
                {(item.notice?.summary ?? label) && <span className="mt-0.5 block truncate text-xs text-body">{item.notice?.summary ?? label}</span>}
              </button>;
            })}
          </div>
          <div id="sheet-panel" role="tabpanel" aria-labelledby={`sheet-tab-${active.id}`} className="min-w-0 flex-1 overflow-y-auto overscroll-contain">
            {active.searchable && <div className="sticky top-0 z-10 border-b border-hairline bg-white p-3">
              <input type="search" value={filter} onChange={event => setFilter(event.target.value)} aria-label={`Buscar en ${active.label.toLowerCase()}`}
                placeholder="Buscar…" autoComplete="off" className={`${fieldInput} min-h-10`} />
            </div>}
            <div role="radiogroup" aria-label={active.label}>{list}</div>
          </div>
        </div>
        <div className="flex gap-2 border-t border-hairline p-3 pb-[max(0.75rem,env(safe-area-inset-bottom))]">
          <button type="button" onClick={onReset} disabled={activeCount === 0} className={`${buttonSecondary} min-h-12 flex-1 px-2 disabled:cursor-not-allowed disabled:opacity-50`}>Reiniciar filtros</button>
          <button type="button" onClick={onClose} className={`${buttonPrimary} min-h-12 flex-[1.4] px-2 text-base`}>{resultsLabel}</button>
        </div>
      </div>
    </div>
  );
}
