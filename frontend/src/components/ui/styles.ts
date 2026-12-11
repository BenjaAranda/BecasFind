// Clases compartidas: una sola definición por rol visual (ver DESIGN.md › Components).
// Base institucional (azul, blanco, sans) con acabado sobrio: radios suaves, sombras ligeras y
// respuesta inmediata al presionar (escala 0,97 en 100 ms), que se desactiva con «reducir movimiento».
export const focusRing = 'focus-visible:outline-2 focus-visible:outline-offset-2 focus-visible:outline-primary';
const press = 'transition duration-150 ease-out active:scale-[0.97] active:duration-100 motion-reduce:transform-none motion-reduce:transition-none';

export const buttonPrimary = `inline-flex min-h-11 items-center justify-center gap-2 rounded-lg bg-primary px-5 text-sm font-semibold text-white shadow-sm hover:bg-primary-hover disabled:cursor-wait disabled:opacity-60 ${press} ${focusRing}`;
export const buttonSecondary = `inline-flex min-h-11 items-center justify-center gap-2 rounded-lg border border-hairline-strong bg-white px-4 text-sm font-medium text-primary shadow-xs hover:border-primary hover:bg-primary-wash disabled:opacity-60 ${press} ${focusRing}`;
export const buttonLink = `inline-flex min-h-11 items-center gap-2 rounded-sm text-sm font-medium text-primary underline decoration-1 underline-offset-4 hover:decoration-2 ${focusRing}`;

export const fieldLabel = 'mb-1.5 block text-sm font-medium text-ink-deep';
export const fieldInput = `block w-full min-h-11 rounded-lg border border-hairline-strong bg-white px-3 text-sm text-ink-deep shadow-xs placeholder:text-slate-500 transition-colors ${focusRing} focus-visible:border-primary disabled:bg-canvas-soft`;
export const fieldHelp = 'mt-1.5 text-xs leading-relaxed text-body';

export const card = 'rounded-xl border border-black/[0.06] bg-white shadow-[0_1px_2px_rgba(15,23,42,0.04),0_4px_16px_rgba(15,23,42,0.04)]';
export const noticeInfo = 'rounded-lg border-l-2 border-primary bg-primary-wash p-3 text-sm text-primary';
export const noticeError = 'rounded-lg border-l-2 border-danger bg-danger-wash p-4 text-sm text-danger';
export const eyebrow = 'text-xs font-semibold uppercase tracking-[0.16em] text-secondary';
