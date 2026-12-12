/** Bandera de Chile en proporción 3:2. Decorativa salvo que se le pase un título. */
export default function ChileFlag({ className = '', title }: { className?: string; title?: string }) {
  return (
    <svg viewBox="0 0 150 100" className={className} role={title ? 'img' : undefined} aria-hidden={title ? undefined : true} aria-label={title}>
      <rect width="150" height="100" fill="#ffffff" />
      <rect y="50" width="150" height="50" fill="var(--color-chile-red)" />
      <rect width="50" height="50" fill="var(--color-chile-blue)" />
      <polygon fill="#ffffff" points="25,12.5 27.81,21.14 36.89,21.14 29.54,26.48 32.35,35.11 25,29.77 17.65,35.11 20.46,26.48 13.11,21.14 22.19,21.14" />
    </svg>
  );
}
