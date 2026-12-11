import { GraduationCap } from 'lucide-react';
import { Link } from 'react-router-dom';
import type { ReactNode } from 'react';
import { MAIN_ID } from './PublicNavbar';
import { eyebrow, focusRing } from '../ui/styles';

/** Acceso y registro: una sola columna centrada, sin repetir el titular de la portada. */
export default function AuthLayout({ title, description, children, footer }: {
  title: string; description: string; children: ReactNode; footer: ReactNode;
}) {
  return (
    <div className="min-h-screen bg-canvas-soft text-ink-deep">
      <header className="border-t-4 border-t-primary">
        <div className="mx-auto flex h-16 max-w-5xl items-center justify-between gap-4 px-5 sm:px-8">
          <Link to="/" translate="no" className={`inline-flex items-center gap-2 rounded-sm text-lg font-semibold tracking-tight text-primary ${focusRing}`}>
            <GraduationCap size={26} aria-hidden="true" /> BecasFind
          </Link>
          <Link to="/explorar" className={`rounded-sm text-sm text-primary underline underline-offset-4 ${focusRing}`}>Explorar sin cuenta</Link>
        </div>
      </header>
      <main id={MAIN_ID} tabIndex={-1} className="px-5 pb-16 pt-6 outline-none sm:pt-12">
        <section className="mx-auto w-full max-w-md" aria-labelledby="auth-title">
          <p className={`${eyebrow} mb-2`}>Tu espacio en BecasFind</p>
          <h1 id="auth-title" className="mb-2 text-3xl font-semibold tracking-tight text-primary">{title}</h1>
          <p className="mb-6 leading-relaxed text-body">{description}</p>
          <div className="rounded-xl border border-black/[0.06] bg-white shadow-[0_1px_2px_rgba(15,23,42,0.04),0_4px_16px_rgba(15,23,42,0.04)] p-6 sm:p-8">{children}</div>
          <div className="mt-6 text-sm leading-relaxed text-body">{footer}</div>
          <Link to="/" className={`mt-4 inline-flex min-h-11 items-center rounded-sm text-sm text-secondary underline underline-offset-4 ${focusRing}`}>Volver al inicio</Link>
        </section>
      </main>
    </div>
  );
}
