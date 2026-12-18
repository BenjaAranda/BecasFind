import { useState, type FormEvent } from 'react';
import { Link, useNavigate } from 'react-router-dom';
import { ArrowRight, Bookmark, Landmark, Search, SlidersHorizontal, CalendarCheck } from 'lucide-react';
import PublicNavbar, { MAIN_ID } from '../components/layout/PublicNavbar';
import { useAuth } from '../context/useAuth';
import { usePageTitle } from '../hooks/usePageTitle';
import hero from '../assets/hero-estudio.webp';
import heroSmall from '../assets/hero-estudio-600.webp';
import ChileFlag from '../components/common/ChileFlag';
import { buttonOnDark, buttonPrimary, eyebrow, fieldInput, focusRing } from '../components/ui/styles';

const steps = [
  { number: '01', icon: Search, title: 'Explora tus opciones', text: 'Busca por nombre, institución, tipo de beca o región. Compara la cobertura y las fechas de postulación.' },
  { number: '02', icon: SlidersHorizontal, title: 'Encuentra coincidencias', text: 'Completa tu RSH, promedio NEM y región para consultar recomendaciones basadas en esos datos.' },
  { number: '03', icon: Bookmark, title: 'Guarda tu próximo paso', text: 'Organiza tus favoritas y consulta los requisitos, documentos y convocatoria oficial de cada beca.' },
];

const shortcuts = [
  { to: '/explorar?vista=estatales', icon: Landmark, title: 'Estatales y JUNAEB', text: 'Beneficios del Estado y de JUNAEB.' },
  { to: '/explorar?vista=abiertas', icon: CalendarCheck, title: 'Postulaciones abiertas', text: 'Solo becas con plazo vigente hoy.' },
  { to: '/explorar?q=universidad%20cat%C3%B3lica', icon: Search, title: 'Ejemplo: «universidad católica»', text: 'Busca por beca o institución, con o sin tilde.' },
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
          {/* Foto de fondo con velo azul: el texto queda siempre sobre azul sólido a la izquierda. */}
          <img src={heroSmall} srcSet={`${heroSmall} 600w, ${hero} 900w`} sizes="100vw" alt="" aria-hidden="true" fetchPriority="high"
            className="absolute inset-0 -z-20 size-full object-cover" />
          <div aria-hidden="true" className="absolute inset-0 -z-10 bg-[linear-gradient(100deg,rgb(16_66_130/0.95)_0%,rgb(26_95_180/0.9)_48%,rgb(26_95_180/0.5)_100%)]" />
          {/* Estrella de la bandera como marca de agua. */}
          <svg aria-hidden="true" viewBox="0 0 100 100" className="pointer-events-none absolute -left-24 -top-20 -z-10 size-[26rem] text-white/[0.06] sm:size-[34rem]">
            <polygon fill="currentColor" points="50,0 61.23,34.55 97.55,34.55 68.16,55.9 79.39,90.45 50,69.1 20.61,90.45 31.84,55.9 2.45,34.55 38.77,34.55" />
          </svg>
        <div className="mx-auto grid max-w-7xl items-center gap-10 px-5 py-14 sm:px-8 lg:grid-cols-[1.15fr_1fr] lg:gap-16 lg:py-24">
          <div className="text-white">
            {/* Etiqueta con bandera: ancho según el texto, sin pegarse a los bordes en móvil. Si no cabe en una línea
                (pantallas de 320 px), pasa a dos líneas alineadas con la bandera en vez de cortarse. */}
            <p className="mb-6 inline-flex max-w-full items-center gap-2 rounded-2xl bg-white/12 py-1.5 pl-1.5 pr-3 text-[0.8125rem] font-medium leading-snug text-white ring-1 ring-white/25 backdrop-blur-sm min-[400px]:rounded-full sm:gap-2.5 sm:pr-4 sm:text-sm">
              <ChileFlag className="h-4 w-6 shrink-0 rounded-[3px] shadow-[0_1px_3px_rgb(0_0_0/0.3)] sm:h-5 sm:w-[1.875rem]" />
              <span className="min-w-0 [text-wrap:balance]">Becas y beneficios para estudiar en Chile</span>
            </p>
            <h1 id="landing-title" translate="no" className="text-6xl font-bold leading-none tracking-[-0.045em] drop-shadow-[0_2px_12px_rgb(8_40_90/0.35)] sm:text-7xl lg:text-8xl">BecasFind</h1>
            <p className="mt-4 text-2xl font-semibold leading-snug tracking-[-0.015em] text-white sm:text-3xl">Más caminos para seguir estudiando.</p>
            <p className="mt-4 max-w-lg text-base leading-relaxed text-primary-tint-soft sm:text-lg">Un lugar para explorar oportunidades educativas, comparar requisitos y organizar las becas que te interesan.</p>
            <div className="mt-8 flex flex-col gap-3 sm:flex-row sm:items-center">
              <Link to="/explorar" className={`${buttonOnDark} min-h-12 justify-between gap-6`}>
                Explorar becas <ArrowRight size={18} aria-hidden="true" />
              </Link>
              <Link to={isAuthenticated ? '/perfil' : '/login'} className="inline-flex min-h-11 items-center justify-center rounded-lg px-3 text-sm font-medium text-white underline decoration-1 underline-offset-4 hover:decoration-2 focus-visible:outline-2 focus-visible:outline-offset-2 focus-visible:outline-white">
                {isAuthenticated ? 'Completar mi perfil' : 'Iniciar sesión / Registrarse'}
              </Link>
            </div>
            <p className="mt-4 text-sm text-primary-tint-soft">{isAuthenticated ? 'Tus favoritas y tu perfil acompañan tu búsqueda.' : 'Explora gratis y sin cuenta. Crea una cuenta solo si quieres guardar favoritas y recibir recomendaciones.'}</p>
          </div>

          <div className="rounded-2xl border border-white/60 bg-white/95 p-5 shadow-[0_24px_60px_-24px_rgb(8_46_91/0.55)] backdrop-blur-md supports-[backdrop-filter]:bg-white/90 sm:p-7">
            <form role="search" onSubmit={submit}>
              <label htmlFor="landing-query" className="mb-2 block text-sm font-semibold text-primary">¿Qué beca buscas?</label>
              <div className="flex gap-2">
                <div className="relative min-w-0 flex-1">
                  <Search size={18} aria-hidden="true" className="pointer-events-none absolute left-3 top-1/2 -translate-y-1/2 text-secondary" />
                  <input id="landing-query" type="search" enterKeyHint="search" autoComplete="off" maxLength={200} value={query}
                    onChange={event => setQuery(event.target.value)} placeholder="Beca o institución…" className={`${fieldInput} min-h-12 pl-10 text-base`} />
                </div>
                <button type="submit" className={`${buttonPrimary} min-h-12`}>Buscar</button>
              </div>
            </form>
            <p className="mb-2 mt-6 text-xs font-semibold uppercase tracking-[0.16em] text-secondary">Accesos rápidos</p>
            <div className="grid gap-2">
              {shortcuts.map(({ to, icon: Icon, title, text }) => <Link key={to} to={to} className={`group flex items-center gap-3 rounded-lg border border-hairline px-3 py-3 transition-colors hover:border-secondary hover:bg-primary-wash ${focusRing}`}>
                <Icon size={20} aria-hidden="true" className="shrink-0 text-secondary" />
                <span className="min-w-0 flex-1"><span className="block text-sm font-semibold text-primary">{title}</span><span className="block text-xs text-body">{text}</span></span>
                <ArrowRight size={16} aria-hidden="true" className="shrink-0 text-secondary transition-transform group-hover:translate-x-0.5 motion-reduce:transition-none" />
              </Link>)}
            </div>
            <p className="mt-5 border-t border-hairline pt-4 text-xs leading-relaxed text-body">La recomendación es un punto de partida. La institución define los requisitos y decide la adjudicación.</p>
          </div>
        </div>
          <div aria-hidden="true" className="grid h-1.5 grid-cols-3"><span className="bg-chile-blue" /><span className="bg-white" /><span className="bg-chile-red" /></div>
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
          <Link to="/explorar" className={`rounded-lg text-primary underline underline-offset-4 ${focusRing}`}>Ir al buscador</Link>
        </div>
      </footer>
    </div>
  );
}
