import { useEffect, useLayoutEffect, useMemo, useRef, useState, type ReactNode } from 'react';
import { Routes, UNSAFE_LocationContext, useLocation, useNavigationType, type Location, type NavigationType } from 'react-router-dom';
// Solo el núcleo de GSAP: se interpola un objeto simple y se escriben las variables CSS a mano (sin CSSPlugin, más liviano).
import { gsap } from 'gsap/gsap-core';

/**
 * Rutas con transición de entrada y salida (GSAP) y posición de pantalla por entrada del historial.
 * - Ir a una página nueva (enlace, botón) la abre siempre desde arriba.
 * - Volver atrás o adelante con el historial deja la pantalla donde estaba al salir.
 * - Cambios dentro de la misma ruta (filtros del explorador) no animan ni mueven la pantalla.
 */

const STORAGE_KEY = 'becasfind:scroll';
const EXIT = { duration: 0.16, ease: 'power1.in' };
const ENTER = { duration: 0.32, ease: 'power2.out' };

function readPositions(): Record<string, number> {
  try { return JSON.parse(sessionStorage.getItem(STORAGE_KEY) || '{}'); } catch { return {}; }
}
const positions = readPositions();
function savePosition(key: string, y: number) {
  positions[key] = y;
  // Solo se guardan las últimas entradas; el historial de una sesión no necesita más.
  const keys = Object.keys(positions);
  if (keys.length > 60) delete positions[keys[0]];
  try { sessionStorage.setItem(STORAGE_KEY, JSON.stringify(positions)); } catch { /* sin almacenamiento, queda en memoria */ }
}

const reducedMotion = () => window.matchMedia('(prefers-reduced-motion: reduce)').matches;

/** Salta sin animación; también corta un desplazamiento suave que venga de la página anterior (Firefox). */
function jumpTo(y: number) {
  window.scrollTo({ top: y, left: 0, behavior: 'instant' });
}

/**
 * Lleva la pantalla a `y` y la sostiene ahí un momento: si la página aún no es tan alta (datos cargando) o el
 * navegador sigue un desplazamiento por inercia, se vuelve a poner. Se suelta apenas la persona toca o desplaza.
 */
function restoreScroll(y: number) {
  jumpTo(y);
  let done = false;
  let frame = 0;
  const started = performance.now();
  const stop = () => {
    if (done) return;
    done = true;
    observer.disconnect();
    cancelAnimationFrame(frame);
    clearTimeout(timer);
    for (const event of ['wheel', 'touchstart', 'keydown', 'pointerdown'] as const) window.removeEventListener(event, stop);
  };
  const hold = () => {
    if (Math.abs(window.scrollY - y) >= 1) jumpTo(y);
    if (performance.now() - started < 600) frame = requestAnimationFrame(hold);
  };
  frame = requestAnimationFrame(hold);
  const observer = new ResizeObserver(() => { if (Math.abs(window.scrollY - y) >= 1) jumpTo(y); });
  observer.observe(document.body);
  const timer = setTimeout(stop, 4000);
  for (const event of ['wheel', 'touchstart', 'keydown', 'pointerdown'] as const) window.addEventListener(event, stop, { passive: true });
  return stop;
}

type Shown = { location: Location; type: NavigationType };

/**
 * La animación mueve variables CSS del contenedor y no un elemento concreto: así alcanza al <main> que esté en pantalla
 * aunque la página lo cambie a mitad de camino (por ejemplo, del esqueleto de carga a la ficha). El menú no se anima.
 */
const ANIMATING = 'data-route-anim';
type RouteVars = { opacity: number; y: number };
const vars = new WeakMap<HTMLElement, RouteVars>();
function write(element: HTMLElement, state: RouteVars) {
  element.style.setProperty('--route-opacity', String(state.opacity));
  element.style.setProperty('--route-y', `${state.y}px`);
}
function startAnimating(element: HTMLElement, opacity: number, y: number) {
  element.setAttribute(ANIMATING, '');
  const state = { opacity, y };
  vars.set(element, state);
  write(element, state);
}
/** Lleva las variables del contenedor hasta `to` con GSAP. */
function animate(element: HTMLElement, to: RouteVars, options: { duration: number; ease: string; onComplete?: () => void }) {
  const state = vars.get(element) ?? { opacity: 1, y: 0 };
  vars.set(element, state);
  return gsap.to(state, { ...to, ...options, onUpdate: () => write(element, state) });
}
function stopAnimating(element: HTMLElement) {
  element.removeAttribute(ANIMATING);
  element.style.removeProperty('--route-opacity');
  element.style.removeProperty('--route-y');
}

export default function AnimatedRoutes({ children }: { children: ReactNode }) {
  const location = useLocation();
  const navigationType = useNavigationType();
  const [shown, setShown] = useState<Shown>({ location, type: navigationType });
  const container = useRef<HTMLDivElement>(null);
  const previousPath = useRef<string | null>(null);
  const handled = useRef<{ key: string; pathChanged: boolean } | null>(null);
  const exiting = useRef(false);

  // Cambios dentro de la misma ruta (filtros, página de resultados) se aplican al tiro, sin animar ni mover la pantalla.
  if (location.key !== shown.location.key && location.pathname === shown.location.pathname) {
    setShown({ location, type: navigationType });
  }

  useEffect(() => {
    if ('scrollRestoration' in window.history) window.history.scrollRestoration = 'manual';
  }, []);

  // Salida: la página actual se desvanece y recién entonces se monta la siguiente.
  useEffect(() => {
    const element = container.current;
    if (!element) return;
    if (location.key === shown.location.key) {
      // Se volvió a la página visible antes de terminar la salida: reaparece tal cual.
      if (exiting.current) { exiting.current = false; stopAnimating(element); }
      return;
    }
    savePosition(shown.location.key, window.scrollY);
    const next = { location, type: navigationType };
    let cancelled = false;
    if (reducedMotion()) {
      queueMicrotask(() => { if (!cancelled) setShown(next); });
      return () => { cancelled = true; };
    }
    if (!element.hasAttribute(ANIMATING)) startAnimating(element, 1, 0);
    exiting.current = true;
    const tween = animate(element, { opacity: 0, y: -8 }, { ...EXIT, onComplete: () => { exiting.current = false; setShown(next); } });
    return () => { tween.kill(); };
    // eslint-disable-next-line react-hooks/exhaustive-deps
  }, [location, navigationType]);

  // Entrada: posición de pantalla y aparición de la página nueva, antes de pintarla.
  useLayoutEffect(() => {
    const element = container.current;
    const { location: current, type } = shown;
    // En modo estricto el efecto corre dos veces por entrada: la segunda repite la decisión de la primera.
    const pathChanged = handled.current?.key === current.key ? handled.current.pathChanged : previousPath.current !== current.pathname;
    handled.current = { key: current.key, pathChanged };
    previousPath.current = current.pathname;
    let stop = () => {};
    const saved = positions[current.key];
    if (type === 'POP' && saved !== undefined) stop = restoreScroll(saved);
    else if (pathChanged) jumpTo(0);
    if (!element) return stop;
    if (!pathChanged) return stop;
    if (reducedMotion()) { stopAnimating(element); return stop; }
    startAnimating(element, 0, 12);
    const tween = animate(element, { opacity: 1, y: 0 }, { ...ENTER, onComplete: () => stopAnimating(element) });
    return () => { stop(); tween.kill(); stopAnimating(element); };
  }, [shown]);

  // La página visible recibe su propia ubicación y tipo de navegación. No se usa <Routes location>: ese atajo informa
  // toda navegación como POP (el explorador recrearía sus campos en cada tecla) y cambia el árbol, que se volvería a montar.
  const context = useMemo(() => ({ location: shown.location, navigationType: shown.type }), [shown]);
  return <div ref={container}>
    <UNSAFE_LocationContext.Provider value={context}>
      <Routes>{children}</Routes>
    </UNSAFE_LocationContext.Provider>
  </div>;
}
