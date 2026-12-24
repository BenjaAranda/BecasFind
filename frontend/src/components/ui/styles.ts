// Clases compartidas: una sola definición por rol visual (ver DESIGN.md › Components).
// Toques de la skill apple-design: respuesta al presionar, esquinas suaves, sombras muy leves.
export const focusRing = 'focus-visible:outline-2 focus-visible:outline-offset-2 focus-visible:outline-primary';

const press = 'transition-[background-color,border-color,color,box-shadow,transform] duration-150 ease-out active:scale-[0.97] motion-reduce:transition-colors motion-reduce:active:scale-100';

export const buttonPrimary = `inline-flex min-h-11 items-center justify-center gap-2 rounded-lg bg-primary px-5 text-sm font-semibold text-white shadow-[0_1px_2px_rgb(26_95_180/0.25)] hover:bg-primary-hover disabled:cursor-wait disabled:opacity-60 ${press} ${focusRing}`;
export const buttonSecondary = `inline-flex min-h-11 items-center justify-center gap-2 rounded-lg border border-hairline-strong bg-white px-4 text-sm font-medium text-primary hover:border-primary/40 hover:bg-primary-wash disabled:opacity-60 ${press} ${focusRing}`;
export const buttonDanger = `inline-flex min-h-11 cursor-pointer items-center justify-center gap-2 rounded-lg bg-danger px-5 text-sm font-semibold text-white hover:bg-danger/90 disabled:opacity-60 ${press} ${focusRing}`;
export const buttonLink = `inline-flex min-h-11 items-center gap-2 rounded-lg text-sm font-medium text-primary underline decoration-1 underline-offset-4 hover:decoration-2 ${focusRing}`;

export const fieldLabel = 'mb-1.5 block text-sm font-medium text-ink-deep';
/**
 * Campos: con foco, el mismo borde se vuelve azul y un poco más grueso (sombra interior de 1 px), sin anillos
 * separados, así sigue exactamente la esquina redondeada. El contorno transparente es para el alto contraste de Windows.
 */
const fieldFocus = 'focus-visible:border-primary focus-visible:outline-2 focus-visible:outline-transparent focus-visible:shadow-[inset_0_0_0_1px_var(--color-primary)]';
export const fieldInput = `block w-full min-h-11 rounded-lg border border-field bg-white px-3 text-sm text-ink-deep placeholder:text-slate-500 transition-[border-color,box-shadow] duration-150 ${fieldFocus} disabled:cursor-not-allowed disabled:bg-canvas-soft disabled:text-body`;
export const fieldHelp = 'mt-1.5 text-xs leading-relaxed text-body';

export const card = 'rounded-xl border border-hairline bg-white shadow-[0_1px_2px_rgb(15_23_42/0.04)]';
/** Superficie blanca de secciones, listas y resúmenes: la misma del explorador. */
export const panel = 'rounded-2xl border border-hairline bg-white';
/** Opción del menú superior, en el sitio y en la administración. */
export const navLink = ({ isActive }: { isActive: boolean }) => `inline-flex min-h-11 items-center gap-2 rounded-lg px-3 text-sm transition-colors ${focusRing} ${isActive ? 'bg-primary-wash font-semibold text-primary' : 'text-body hover:bg-surface-muted hover:text-primary'}`;
export const navExit = `inline-flex min-h-11 cursor-pointer items-center gap-2 rounded-lg px-3 text-left text-sm text-danger transition-colors hover:bg-danger-wash ${focusRing}`;
export const iconButton = `inline-flex size-10 cursor-pointer items-center justify-center rounded-full text-body disabled:opacity-50 ${press} ${focusRing}`;
export const noticeInfo = 'rounded-lg border-l-2 border-primary bg-primary-wash p-3 text-sm text-primary';
export const noticeError = 'rounded-lg border-l-2 border-danger bg-danger-wash p-4 text-sm text-danger';
export const eyebrow = 'text-xs font-semibold uppercase tracking-[0.16em] text-secondary';
/** Botón principal sobre fondo azul (portada). */
export const buttonOnDark = `inline-flex min-h-11 items-center justify-center gap-2 rounded-lg bg-white px-5 text-sm font-semibold text-primary shadow-[0_1px_2px_rgb(0_0_0/0.2)] hover:bg-primary-wash ${press} focus-visible:outline-2 focus-visible:outline-offset-2 focus-visible:outline-white`;

/** `<li>` de una BecaCard: ocupa las cuatro filas que la tarjeta alinea con sus vecinas. */
export const becaCardItem = 'sm:row-span-4 sm:grid sm:grid-rows-subgrid sm:gap-0';
