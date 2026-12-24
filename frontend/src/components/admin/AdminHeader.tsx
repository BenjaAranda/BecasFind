import type { ReactNode } from 'react';

/** Franja blanca con el título, igual a la del explorador. */
export default function AdminHeader({ title, count, actions, children }: { title: string; count?: string; actions: ReactNode; children?: ReactNode }) {
  return (
    <div className="border-b border-hairline bg-white">
      <div className="mx-auto max-w-7xl px-4 py-5 sm:px-6 sm:py-6">
        <div className="flex flex-wrap items-center justify-between gap-4">
          <div>
            <h1 className="text-2xl font-bold tracking-tight text-ink-deep sm:text-3xl">{title}</h1>
            {count && <p className="mt-1.5 text-sm text-body tabular">{count}</p>}
          </div>
          <div className="flex flex-wrap gap-2">{actions}</div>
        </div>
        {children}
      </div>
    </div>
  );
}
