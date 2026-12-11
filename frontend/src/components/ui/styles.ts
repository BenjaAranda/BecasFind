// Clases compartidas: una sola definición por rol visual (ver DESIGN.md › Components).
// Toques de la skill apple-design: respuesta al presionar, esquinas suaves, sombras muy leves.
export const focusRing = 'focus-visible:outline-2 focus-visible:outline-offset-2 focus-visible:outline-primary';

const press = 'transition-[background-color,border-color,color,box-shadow,transform] duration-150 ease-out active:scale-[0.97] motion-reduce:transition-colors motion-reduce:active:scale-100';

export const buttonPrimary = `inline-flex min-h-11 items-center justify-center gap-2 rounded-lg bg-primary px-5 text-sm font-semibold text-white shadow-[0_1px_2px_rgb(11_60_117/0.25)] hover:bg-primary-hover disabled:cursor-wait disabled:opacity-60 ${press} ${focusRing}`;
export const buttonSecondary = `inline-flex min-h-11 items-center justify-center gap-2 rounded-lg border border-hairline-strong bg-white px-4 text-sm font-medium text-primary hover:border-primary/40 hover:bg-primary-wash disabled:opacity-60 ${press} ${focusRing}`;
export const buttonLink = `inline-flex min-h-11 items-center gap-2 rounded-lg text-sm font-medium text-primary underline decoration-1 underline-offset-4 hover:decoration-2 ${focusRing}`;

export const fieldLabel = 'mb-1.5 block text-sm font-medium text-ink-deep';
export const fieldInput = `block w-full min-h-11 rounded-lg border border-field bg-white px-3 text-sm text-ink-deep placeholder:text-slate-500 transition-colors ${focusRing} focus-visible:border-primary disabled:bg-canvas-soft`;
export const fieldHelp = 'mt-1.5 text-xs leading-relaxed text-body';

export const card = 'rounded-xl border border-hairline bg-white shadow-[0_1px_2px_rgb(15_23_42/0.04)]';
export const noticeInfo = 'rounded-lg border-l-2 border-primary bg-primary-wash p-3 text-sm text-primary';
export const noticeError = 'rounded-lg border-l-2 border-danger bg-danger-wash p-4 text-sm text-danger';
export const eyebrow = 'text-xs font-semibold uppercase tracking-[0.16em] text-secondary';
/** Botón principal sobre fondo azul (portada). */
export const buttonOnDark = `inline-flex min-h-11 items-center justify-center gap-2 rounded-lg bg-white px-5 text-sm font-semibold text-primary shadow-[0_1px_2px_rgb(0_0_0/0.2)] hover:bg-primary-wash ${press} focus-visible:outline-2 focus-visible:outline-offset-2 focus-visible:outline-white`;
