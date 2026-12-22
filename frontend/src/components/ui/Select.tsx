import { useEffect, useId, useRef, useState, type KeyboardEvent } from 'react';
import { ChevronDown } from 'lucide-react';

export type SelectOption = { value: string; label: string };

interface SelectProps {
  /** id del botón, para que un <label htmlFor> lo nombre. */
  id: string;
  /** Nombre de la lista abierta (el mismo texto de la etiqueta). */
  label: string;
  value: string;
  options: SelectOption[];
  onChange: (value: string) => void;
  disabled?: boolean;
  /** Marca el campo como «con filtro elegido». */
  highlighted?: boolean;
  className?: string;
  'aria-describedby'?: string;
}

const normalizar = (texto: string) => texto.normalize('NFD').replace(/\p{Diacritic}/gu, '').toLowerCase();

/**
 * Lista desplegable propia: la lista sale pegada al botón, del mismo ancho y con el mismo borde azul,
 * como una sola pieza (la nativa de Windows se abría suelta y con otro estilo).
 * Teclado como un select: flechas, Inicio/Fin, Enter/Espacio o Alt+↓ para abrir, Escape y escribir para saltar.
 */
export default function Select({ id, label, value, options, onChange, disabled, highlighted, className = '', ...rest }: SelectProps) {
  const listId = useId();
  const root = useRef<HTMLDivElement>(null);
  const list = useRef<HTMLUListElement>(null);
  const [open, setOpen] = useState(false);
  const [up, setUp] = useState(false);
  const [active, setActive] = useState(0);
  const typed = useRef({ text: '', at: 0 });
  const selectedIndex = Math.max(0, options.findIndex(option => option.value === value));
  const selected = options[selectedIndex];

  const show = () => {
    if (disabled) return;
    const box = root.current?.getBoundingClientRect();
    if (box) { const below = innerHeight - box.bottom; setUp(below < 280 && box.top > below); }
    setActive(selectedIndex);
    setOpen(true);
  };
  const pick = (index: number) => {
    const option = options[index];
    setOpen(false);
    if (option && option.value !== value) onChange(option.value);
  };

  useEffect(() => {
    if (!open) return;
    const outside = (event: PointerEvent) => { if (!root.current?.contains(event.target as Node)) setOpen(false); };
    document.addEventListener('pointerdown', outside);
    return () => document.removeEventListener('pointerdown', outside);
  }, [open]);
  useEffect(() => {
    if (open) list.current?.querySelector<HTMLElement>(`[data-index="${active}"]`)?.scrollIntoView({ block: 'nearest' });
  }, [open, active]);

  const onKeyDown = (event: KeyboardEvent<HTMLButtonElement>) => {
    const last = options.length - 1;
    // Cerrada se comporta como el select de Windows: las flechas cambian el valor sin abrir; Alt+↓ abre.
    const move = (index: number) => {
      event.preventDefault();
      if (open) setActive(index);
      else if (options[index] && options[index].value !== value) onChange(options[index].value);
    };
    if (!open && event.altKey && (event.key === 'ArrowDown' || event.key === 'ArrowUp')) { event.preventDefault(); show(); return; }
    const from = open ? active : selectedIndex;
    switch (event.key) {
      case 'ArrowDown': return move(Math.min(last, from + 1));
      case 'ArrowUp': return move(Math.max(0, from - 1));
      case 'Home': return move(0);
      case 'End': return move(last);
      case 'Enter': case ' ': event.preventDefault(); return open ? pick(active) : show();
      case 'Escape': if (open) { event.preventDefault(); setOpen(false); } return;
      case 'Tab': if (open) pick(active); return;
    }
    if (event.key.length === 1 && !event.ctrlKey && !event.metaKey && !event.altKey) {
      const now = Date.now();
      typed.current = { text: (now - typed.current.at > 700 ? '' : typed.current.text) + normalizar(event.key), at: now };
      const start = open ? active : selectedIndex;
      const found = [...options.slice(start + 1), ...options.slice(0, start + 1)].find(option => normalizar(option.label).startsWith(typed.current.text));
      if (!found) return;
      const index = options.indexOf(found);
      if (open) setActive(index); else if (found.value !== value) onChange(found.value);
    }
  };

  // Abierta, botón y lista son una sola pieza: el lado que se toca va recto y los separa una línea fina gris.
  const joined = open ? (up ? 'rounded-t-none border-t-hairline' : 'rounded-b-none border-b-hairline') : '';
  const border = open ? 'border-primary' : highlighted ? 'border-primary/50 hover:border-primary' : 'border-field hover:border-secondary';
  return (
    <div ref={root} className={`relative ${className}`}>
      <button id={id} type="button" role="combobox" disabled={disabled} aria-haspopup="listbox" aria-expanded={open} aria-controls={listId}
        aria-activedescendant={open ? `${listId}-${active}` : undefined} aria-describedby={rest['aria-describedby']}
        onClick={() => (open ? setOpen(false) : show())} onKeyDown={onKeyDown}
        className={`flex min-h-11 w-full items-center gap-2 rounded-lg border px-3 text-left text-sm transition-[border-color,background-color] duration-150 focus-visible:outline-2 focus-visible:outline-transparent ${open ? '' : 'focus-visible:border-primary focus-visible:shadow-[inset_0_0_0_1px_var(--color-primary)]'} disabled:cursor-not-allowed disabled:border-hairline-strong disabled:bg-canvas-soft disabled:text-body ${border} ${joined} ${highlighted && !disabled ? 'bg-primary-wash font-medium text-primary' : 'bg-white text-ink-deep'}`}>
        <span className="min-w-0 flex-1 truncate">{selected?.label}</span>
        <ChevronDown aria-hidden="true" className={`size-4 shrink-0 text-secondary transition-transform duration-150 motion-reduce:transition-none ${open ? 'rotate-180' : ''}`} />
      </button>
      <ul ref={list} id={listId} role="listbox" aria-label={label} tabIndex={-1} hidden={!open}
        className={`absolute inset-x-0 z-30 max-h-96 overflow-y-auto overscroll-contain border border-primary bg-white py-1 shadow-[0_12px_24px_-12px_rgb(23_55_92/0.35)] ${up ? 'bottom-full rounded-t-lg border-b-0' : 'top-full rounded-b-lg border-t-0'}`}>
        {options.map((option, index) => {
          const isSelected = index === selectedIndex;
          // El grosor de letra no cambia entre estados: al ensancharse, un nombre largo bajaba de línea y movía la lista.
          return <li key={option.value || 'all'} id={`${listId}-${index}`} data-index={index} role="option" aria-selected={isSelected}
            onPointerMove={() => setActive(index)} onMouseDown={event => event.preventDefault()} onClick={() => pick(index)}
            className={`flex cursor-pointer items-center px-3 py-1 text-sm leading-snug ${index === active ? 'bg-primary text-white' : isSelected ? 'bg-primary-wash text-primary' : 'text-ink-deep'}`}>
            <span className="min-w-0 flex-1">{option.label}</span>
          </li>;
        })}
      </ul>
    </div>
  );
}
