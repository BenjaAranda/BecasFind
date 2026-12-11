import { useState, type FormEvent } from 'react';
import { Link, useNavigate } from 'react-router-dom';
import { ArrowRight, Bookmark, Landmark, LogIn, Search, SlidersHorizontal, CalendarCheck, UserRound } from 'lucide-react';
import heroImage from '../assets/estudiantes-hero.jpg';
import PublicNavbar, { MAIN_ID } from '../components/layout/PublicNavbar';
import { useAuth } from '../context/useAuth';
import { usePageTitle } from '../hooks/usePageTitle';
import { buttonPrimary, eyebrow, fieldInput, focusRing } from '../components/ui/styles';

const steps = [
  { number: '01', icon: Search, title: 'Explora tus opciones', text: 'Busca por nombre, institución, tipo de beca o región. Compara la cobertura y las fechas de postulación.' },
  { number: '02', icon: SlidersHorizontal, title: 'Encuentra coincidencias', text: 'Completa tu RSH, promedio NEM y región para consultar recomendaciones basadas en esos datos.' },
  { number: '03', icon: Bookmark, title: 'Guarda tu próximo paso', text: 'Organiza tus favoritas y consulta los requisitos, documentos y convocatoria oficial de cada beca.' },
];

const shortcuts = [
  { to: '/explorar?vista=abiertas', icon: CalendarCheck, title: 'Postulaciones abiertas', text: 'Solo becas con plazo vigente hoy.' },
  { to: '/explorar?vista=estatales', icon: Landmark, title: 'Estatales y JUNAEB', text: 'Beneficios del Estado y de JUNAEB.' },
  { to: '/explorar?q=ind%C3%ADgena', icon: Search, title: 'Ejemplo: «indígena»', text: 'Búsqueda por palabra clave, con o sin tilde.' },
];

export default function LandingPage() {
  const { isAuthenticated } = useAuth();
  const navigate = useNavigate();
  const [query, setQuery] = useState('');
  usePageTitle();

  const submit = (event: FormEvent) => {
    event.preventDefault();
    const text = query.trim();
    navigate(text ? `/explorar?q=${encodeURIComponent(text)}` : '/explorar');
  };

  return (
    <div className="min-h-screen bg-canvas-soft text-ink-deep">
      <PublicNavbar />
      <main id={MAIN_ID} tabIndex={-1} className="outline-none">
        <section aria-labelledby="landing-title" className="relative isolate overflow-hidden bg-primary">
          {/* Fotografía de estudiantes con un velo azul institucional para que el texto se lea siempre. */}
          <img src={heroImage} alt="" aria-hidden="true" fetchPriority="high" decoding="async"
            className="absolute inset-0 -z-20 size-full object-cover object-center" />
          <div aria-hidden="true" className="absolute inset-0 -z-10 bg-gradient-to-r from-primary/95 via-primary/85 to-primary/55" />
          <div className="mx-auto grid max-w-7xl items-center gap-10 px-5 py-14 sm:px-8 lg:grid-cols-[1.15fr_1fr] lg:gap-16 lg:py-24">
          <div className="text-white">
            <p className="mb-5 text-xs font-semibold uppercase tracking-[0.16em] text-primary-tint">Becas y beneficios · Chile</p>
            <h1 id="landing-title" className="text-4xl font-semibold leading-[1.05] sm:text-5xl lg:text-6xl">Más caminos para seguir <span className="text-primary-tint">estudiando.</span></h1>
            <p className="mt-6 max-w-lg text-base leading-relaxed text-white/85 sm:text-lg">Un lugar para explorar oportunidades educativas, comparar requisitos y organizar las becas que te interesan.</p>
            <div className="mt-8 flex flex-col gap-3 sm:flex-row sm:items-center">
              <Link to="/explorar" className={`inline-flex min-h-12 items-center justify-between gap-6 rounded-lg bg-white px-5 text-sm font-semibold text-primary shadow-sm transition duration-150 hover:bg-primary-wash active:scale-[0.97] motion-reduce:transform-none focus-visible:outline-2 focus-visible:outline-offset-2 focus-visible:outline-white`}>
                <span className="inline-flex items-center gap-2"><Search size={18} aria-hidden="true" />Explorar becas</span><ArrowRight size={18} aria-hidden="true" />
              </Link>
              <Link to={isAuthenticated ? '/perfil' : '/login'} className="inline-flex min-h-11 items-center justify-center gap-2 rounded-sm px-3 text-sm font-medium text-white underline decoration-1 underline-offset-4 hover:decoration-2 focus-visible:outline-2 focus-visible:outline-offset-2 focus-visible:outline-white">
                {isAuthenticated ? <><UserRound size={16} aria-hidden="true" />Completar mi perfil</> : <><LogIn size={16} aria-hidden="true" />Ya tengo cuenta</>}
              </Link>
            </div>
            <p className="mt-4 text-sm text-white/80">{isAuthenticated ? 'Tus favoritas y tu perfil acompañan tu búsqueda.' : 'Explora gratis y sin cuenta. Inicia sesión solo para guardar tu perfil y favoritas o acceder como administrador.'}</p>
          </div>

          <div className="rounded-xl border border-black/[0.06] bg-white shadow-[0_1px_2px_rgba(15,23,42,0.04),0_4px_16px_rgba(15,23,42,0.04)] p-5 sm:p-7">
            <form role="search" onSubmit={submit}>
              <label htmlFor="landing-query" className="mb-2 block text-sm font-semibold text-primary">¿Qué beca buscas?</label>
              <div className="flex gap-2">
                <div className="relative min-w-0 flex-1">
                  <Search size={18} aria-hidden="true" className="pointer-events-none absolute left-3 top-1/2 -translate-y-1/2 text-secondary" />
                  <input id="landing-query" type="search" enterKeyHint="search" autoComplete="off" maxLength={200} value={query}
                    onChange={event => setQuery(event.target.value)} placeholder="Nombre o palabra clave…" className={`${fieldInput} min-h-12 pl-10 text-base`} />
                </div>
                <button type="submit" className={`${buttonPrimary} min-h-12`}>Buscar</button>
              </div>
            </form>
            <p className="mb-2 mt-6 text-xs font-semibold uppercase tracking-[0.16em] text-secondary">Accesos rápidos</p>
            <div className="grid gap-2">
              {shortcuts.map(({ to, icon: Icon, title, text }) => <Link key={to} to={to} className={`group flex items-center gap-3 rounded-sm border border-hairline px-3 py-3 transition-colors hover:border-secondary hover:bg-primary-wash ${focusRing}`}>
                <Icon size={20} aria-hidden="true" className="shrink-0 text-secondary" />
                <span className="min-w-0 flex-1"><span className="block text-sm font-semibold text-primary">{title}</span><span className="block text-xs text-body">{text}</span></span>
                <ArrowRight size={16} aria-hidden="true" className="shrink-0 text-secondary transition-transform group-hover:translate-x-0.5 motion-reduce:transition-none" />
              </Link>)}
            </div>
            <p className="mt-5 border-t border-hairline pt-4 text-xs leading-relaxed text-body">La recomendación es un punto de partida. La institución define los requisitos y decide la adjudicación.</p>
          </div>
          </div>
        </section>

        <section aria-labelledby="steps-title" className="border-y border-hairline bg-white">
          <div className="mx-auto max-w-7xl px-5 py-12 sm:px-8 sm:py-16">
            <p className={`${eyebrow} mb-3`}>Cómo funciona</p>
            <h2 id="steps-title" className="mb-10 text-2xl font-semibold tracking-tight text-primary sm:text-3xl">De la búsqueda a tu siguiente paso.</h2>
            <ol className="grid gap-8 md:grid-cols-3 lg:gap-12">
              {steps.map(({ number, icon: Icon, title, text }) => <li key={number} className="border-t border-hairline-strong pt-5">
                <div className="mb-5 flex items-center justify-between text-secondary"><span className="text-2xl font-semibold tabular">{number}</span><Icon size={22} aria-hidden="true" /></div>
                <h3 className="mb-2 text-xl font-semibold text-primary">{title}</h3>
                <p className="text-sm leading-relaxed text-body">{text}</p>
              </li>)}
            </ol>
          </div>
        </section>

        <section aria-labelledby="prepare-title" className="mx-auto grid max-w-7xl items-start gap-8 px-5 py-12 sm:px-8 sm:py-16 md:grid-cols-2">
          <div><p className={`${eyebrow} mb-3`}>Antes de postular</p><h2 id="prepare-title" className="text-2xl font-semibold tracking-tight text-primary sm:text-3xl">Consulta siempre la fuente oficial.</h2></div>
          <div className="space-y-4 leading-relaxed text-body"><p>Revisa las fechas, los documentos y las condiciones en el sitio de la institución. Los requisitos pueden cambiar y una coincidencia con tu perfil no garantiza que puedas postular ni recibir el beneficio.</p><p>BecasFind te ayuda a explorar y organizar información. La postulación se realiza según las instrucciones de cada convocatoria.</p></div>
        </section>
      </main>
      <footer className="border-t border-hairline bg-white">
        <div className="mx-auto flex max-w-7xl flex-col justify-between gap-4 px-5 py-7 text-sm text-body sm:flex-row sm:px-8">
          <p>BecasFind · Oportunidades educativas en Chile</p>
          <Link to="/explorar" className={`rounded-sm text-primary underline underline-offset-4 ${focusRing}`}>Ir al buscador</Link>
        </div>
      </footer>
    </div>
  );
}
