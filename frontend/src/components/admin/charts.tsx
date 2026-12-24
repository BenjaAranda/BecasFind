import { useState, type ReactNode } from 'react';
import { Link } from 'react-router-dom';
import type { ConteoAdmin } from '../../types';
import { formatCount } from '../../utils/numbers';
import { buttonLink, focusRing, panel } from '../ui/styles';

export function ChartCard({ title, hint, className = '', children }: { title: string; hint?: string; className?: string; children: ReactNode }) {
  return <section aria-label={title} className={`${panel} min-w-0 p-4 sm:p-5 ${className}`}>
    <h2 className="text-base font-semibold text-ink-deep">{title}</h2>
    {hint && <p className="mt-0.5 text-sm text-body">{hint}</p>}
    <div className="mt-4">{children}</div>
  </section>;
}

const VISIBLE = 6;

/** Barras horizontales de una sola serie. Cada fila abre la lista de becas con ese filtro. */
export function BarList({ items, href }: { items: ConteoAdmin[]; href: (id: number) => string }) {
  const [all, setAll] = useState(false);
  const max = Math.max(1, ...items.map(item => item.total));
  const shown = all ? items : items.slice(0, VISIBLE);
  if (!items.length) return <p className="text-sm text-body">Todavía no hay becas para mostrar.</p>;
  return <>
    <ul className="-mx-2">
      {shown.map(item => <li key={item.id}>
        <Link to={href(item.id)} className={`group block rounded-lg px-2 py-2 transition-colors hover:bg-canvas-soft ${focusRing}`}>
          <span className="flex items-baseline justify-between gap-3 text-sm">
            <span className="min-w-0 text-ink-deep group-hover:text-primary">{item.nombre}</span>
            <span className="font-semibold text-ink-deep tabular">{formatCount(item.total)}</span>
          </span>
          <span aria-hidden="true" className="mt-1.5 block h-2">
            {item.total > 0 && <span className="block h-full min-w-1 rounded-r bg-primary" style={{ width: `${item.total / max * 100}%` }} />}
          </span>
        </Link>
      </li>)}
    </ul>
    {items.length > VISIBLE && <button type="button" aria-expanded={all} onClick={() => setAll(open => !open)} className={`${buttonLink} mt-1 cursor-pointer`}>
      {all ? 'Ver menos' : `Ver las ${items.length} opciones`}
    </button>}
  </>;
}

const month = (value: string, format: 'short' | 'long') => new Date(`${value}-15T12:00:00Z`).toLocaleDateString('es-CL', { timeZone: 'UTC', month: format }).replace('.', '');

/** Columnas por mes, con el número sobre cada una; el año aparece donde cambia (y al inicio, si ahí no choca con el siguiente). */
export function MonthColumns({ items }: { items: { mes: string; total: number }[] }) {
  const max = Math.max(1, ...items.map(item => item.total));
  return <ol className="flex">
    {items.map(({ mes, total }, i) => {
      const year = mes.slice(0, 4);
      return <li key={mes} title={`${month(mes, 'long')} de ${year}: ${formatCount(total)}`} className="flex min-w-0 flex-1 flex-col items-center">
        <span className="sr-only">{month(mes, 'long')} de {year}: {total}</span>
        <span aria-hidden="true" className="flex h-44 w-full flex-col items-center justify-end border-b border-hairline-strong px-0.5 xl:h-60">
          <span className={`mb-1 text-xs tabular ${total ? 'font-semibold text-ink-deep' : 'text-body'}`}>{formatCount(total)}</span>
          {total > 0 && <span className="w-full max-w-6 rounded-t bg-primary" style={{ height: `${Math.max(2, total / max * 86)}%` }} />}
        </span>
        <span aria-hidden="true" className="mt-1.5 text-xs text-body">{month(mes, 'short')}</span>
        <span aria-hidden="true" className="h-4 text-xs text-body tabular">{(mes.endsWith('-01') || (i === 0 && !items[1]?.mes.endsWith('-01'))) && year}</span>
      </li>;
    })}
  </ol>;
}
