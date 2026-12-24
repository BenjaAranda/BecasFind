import { ChevronLeft, ChevronRight } from 'lucide-react';
import Select from './Select';
import { focusRing } from './styles';
import { formatCount } from '../../utils/numbers';

const pagerButton = `inline-flex size-11 items-center justify-center rounded-full border border-transparent text-sm text-ink-deep transition-colors hover:border-hairline-strong hover:bg-white ${focusRing}`;

interface PaginationProps {
  /** Página actual, desde 0. */
  page: number;
  totalPages: number;
  totalElements: number;
  pageSize: number;
  pageSizes: number[];
  sizeLabel: string;
  onPage: (page: number) => void;
  onPageSize: (size: number) => void;
}

/** Barra de páginas del explorador y del panel: números con elipsis (1 … 4 5 6 … 21), rango visible y cuántos mostrar. */
export default function Pagination({ page, totalPages, totalElements, pageSize, pageSizes, sizeLabel, onPage, onPageSize }: PaginationProps) {
  const numbers = [...new Set([0, totalPages - 1, page - 1, page, page + 1].filter(n => n >= 0 && n < totalPages))].sort((a, b) => a - b);
  const items = numbers.flatMap((n, i) => i > 0 && n - numbers[i - 1] > 1 ? ['…' as const, n] : [n]);
  const first = totalElements === 0 ? 0 : page * pageSize + 1;
  const last = Math.min(totalElements, (page + 1) * pageSize);
  return (
    <nav aria-label="Paginación" className="mt-6 flex flex-col items-center gap-4 border-t border-hairline pt-6">
      <div className="flex items-center gap-1">
        <button type="button" disabled={page === 0} aria-label="Página anterior" onClick={() => onPage(page - 1)} className={`${pagerButton} disabled:cursor-not-allowed disabled:opacity-40`}>
          <ChevronLeft className="size-5" />
        </button>
        {items.map((n, i) => n === '…'
          ? <span key={`gap-${i}`} aria-hidden="true" className="w-6 text-center text-body">…</span>
          : <button key={n} type="button" aria-label={`Página ${n + 1}`} aria-current={n === page ? 'page' : undefined} onClick={() => n !== page && onPage(n)}
            className={`${pagerButton} tabular ${n === page ? 'border-primary bg-primary font-semibold text-white hover:bg-primary' : ''}`}>{n + 1}</button>)}
        <button type="button" disabled={page >= totalPages - 1} aria-label="Página siguiente" onClick={() => onPage(page + 1)} className={`${pagerButton} disabled:cursor-not-allowed disabled:opacity-40`}>
          <ChevronRight className="size-5" />
        </button>
      </div>
      <div className="flex flex-wrap items-center justify-center gap-x-4 gap-y-2 text-sm text-body">
        <p className="tabular">{formatCount(first)}–{formatCount(last)} de {formatCount(totalElements)}</p>
        <div className="flex items-center gap-2">
          <label htmlFor="page-size">{sizeLabel}</label>
          <Select id="page-size" label={sizeLabel} value={String(pageSize)} onChange={value => onPageSize(Number(value))} className="w-24"
            options={pageSizes.map(size => ({ value: String(size), label: String(size) }))} />
        </div>
      </div>
    </nav>
  );
}
