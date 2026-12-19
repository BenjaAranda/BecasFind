/** Logo de BecasFind: birrete con los colores de la bandera de Chile (copa azul con estrella, base roja), con el viewBox recortado al dibujo para que se alinee con el nombre. Decorativo. */
export default function BrandLogo({ size = 28, className = '' }: { size?: number; className?: string }) {
  return (
    <svg viewBox="1.85 4.75 20.55 14.4" width={size} height={Math.round(size * 0.7)} className={`shrink-0 -translate-y-0.5 ${className}`} fill="none" strokeLinecap="round" strokeLinejoin="round" aria-hidden="true" focusable="false">
      <path d="M6 12.5V16a6 3 0 0 0 12 0v-3.5L12.83 14.82a2 2 0 0 1-1.66 0z" fill="var(--color-chile-red)" />
      <path d="M21.42 10.922a1 1 0 0 0-.019-1.838L12.83 5.18a2 2 0 0 0-1.66 0L2.6 9.08a1 1 0 0 0 0 1.832l8.57 3.908a2 2 0 0 0 1.66 0z" fill="var(--color-chile-blue)" />
      <polygon points="0,-4.7 1.12,-1.54 4.47,-1.45 1.81,0.59 2.76,3.8 0,1.9 -2.76,3.8 -1.81,0.59 -4.47,-1.45 -1.12,-1.54" fill="#ffffff" transform="translate(12 10) scale(1 0.51) rotate(45)" />
      <path d="M21.2 10.1v5.4" stroke="var(--color-chile-red)" strokeWidth="1.3" />
      <circle cx="21.2" cy="16.3" r="1.05" fill="var(--color-chile-red)" />
    </svg>
  );
}
