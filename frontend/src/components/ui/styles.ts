// Clases compartidas: una sola definición por rol visual (ver DESIGN.md › Components).
export const focusRing = 'focus-visible:outline-2 focus-visible:outline-offset-2 focus-visible:outline-primary';

export const buttonPrimary = `inline-flex min-h-11 items-center justify-center gap-2 rounded-sm bg-primary px-5 text-sm font-semibold text-white transition-colors hover:bg-primary-hover disabled:cursor-wait disabled:opacity-60 ${focusRing}`;
export const buttonSecondary = `inline-flex min-h-11 items-center justify-center gap-2 rounded-sm border border-field bg-white px-4 text-sm font-medium text-primary transition-colors hover:border-primary hover:bg-primary-wash disabled:opacity-60 ${focusRing}`;
export const buttonLink = `inline-flex min-h-11 items-center gap-2 rounded-sm text-sm font-medium text-primary underline decoration-1 underline-offset-4 hover:decoration-2 ${focusRing}`;

export const fieldLabel = 'mb-1.5 block text-sm font-medium text-ink-deep';
export const fieldInput = `block w-full min-h-11 rounded-sm border border-field bg-white px-3 text-sm text-ink-deep placeholder:text-slate-500 ${focusRing} focus-visible:border-primary disabled:bg-canvas-soft`;
export const fieldHelp = 'mt-1.5 text-xs leading-relaxed text-body';

export const card = 'rounded-sm border border-hairline bg-white';
export const noticeInfo = 'rounded-sm border-l-2 border-primary bg-primary-wash p-3 text-sm text-primary';
export const noticeError = 'rounded-sm border-l-2 border-danger bg-danger-wash p-4 text-sm text-danger';
export const eyebrow = 'text-xs font-semibold uppercase tracking-[0.16em] text-secondary';
