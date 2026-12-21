import { useCallback, useState, useEffect, useRef } from 'react';
import { Link, useLocation, useNavigate, useNavigationType, useSearchParams } from 'react-router-dom';
import { ArrowUpDown, CalendarCheck, ChevronLeft, ChevronRight, Info, Landmark, LayoutGrid, RotateCcw, Search, SlidersHorizontal, Sparkles, X } from 'lucide-react';
import { becaService, type SearchFilterOptions } from '../services/becaService';
import { useAuth } from '../context/useAuth';
import { favoritoService } from '../services/favoritoService';
import type { BecaSummary } from '../types';
import SearchFilters from '../components/common/SearchFilters';
import { incompatibleFilters, type FilterKey } from '../components/common/filterGroups';
import FilterSheet, { type SheetTab } from '../components/common/FilterSheet';
import PerfilRecomendaciones from '../components/common/PerfilRecomendaciones';
import BecaCard from '../components/common/BecaCard';
import PublicNavbar, { MAIN_ID } from '../components/layout/PublicNavbar';
import { chromeSlide } from '../components/layout/chromeSlide';
import { buttonLink, buttonPrimary, buttonSecondary, fieldInput, fieldSelect, focusRing, noticeError, noticeInfo } from '../components/ui/styles';
import { usePageTitle } from '../hooks/usePageTitle';
import { useMediaQuery } from '../hooks/useMediaQuery';
import { useHideOnScroll } from '../hooks/useHideOnScroll';
import { formatCount } from '../utils/numbers';

const PAGE_SIZES = [25, 50, 100];
const DEFAULT_PAGE_SIZE = 25;
const pagerButton = `inline-flex size-11 items-center justify-center rounded-full border border-transparent text-sm text-ink-deep transition-colors hover:border-hairline-strong hover:bg-white ${focusRing}`;

const sortOptions = [
  ['relevancia', 'Más relevantes'], ['fechaAsc', 'Más próximas a vencer'], ['fechaDesc', 'Mayor plazo'],
  ['montoAsc', 'Menor importe dentro de cada grupo'], ['montoDesc', 'Mayor importe dentro de cada grupo'],
] as const;
/** Nombres cortos para el botón de orden en móvil, que debe leerse completo. */
const sortShort: Record<string, string> = { relevancia: 'Más relevantes', fechaAsc: 'Próximas a vencer', fechaDesc: 'Mayor plazo', montoAsc: 'Menor importe', montoDesc: 'Mayor importe' };
const filterParam: Record<FilterKey, string> = { region: 'region', cat: 'cat', inst: 'inst', tipo: 'tipo' };

/**
 * Últimos resultados por búsqueda. Al volver desde una ficha, el explorador se dibuja al tiro con lo que había,
 * sin esqueleto de carga, para que la pantalla quede exactamente donde estaba.
 */
type CachedResults = { becas: BecaSummary[]; totalElements: number; totalPages: number; at: number };
const resultsCache = new Map<string, CachedResults>();
const filterOptionsCache = new Map<string, SearchFilterOptions>();
const CACHE_MS = 5 * 60 * 1000;
const cachedResults = (key: string) => {
  const hit = resultsCache.get(key);
  return hit && Date.now() - hit.at < CACHE_MS ? hit : undefined;
};

/** Texto de búsqueda con estado propio; la URL se actualiza al escribir pero nunca reescribe lo que se está tecleando. */
function QueryField({ value, onCommit }: { value: string; onCommit: (v: string) => void }) {
  const [text, setText] = useState(value);
  return <input id="search-query" type="search" enterKeyHint="search" autoComplete="off" maxLength={200} value={text}
    onChange={event => { setText(event.target.value); onCommit(event.target.value); }}
    placeholder="Beca, institución o palabra clave…"
    className={`${fieldInput} min-h-12 pl-11 text-base`} />;
}

export default function SearchPage() {
  const navigate = useNavigate();
  const location = useLocation();
  const navigationType = useNavigationType();
  const { isAuthenticated } = useAuth();
  const [searchParams, setRouterSearchParams] = useSearchParams();
  // react-router entrega a la función de actualización los parámetros del último render, no los de un cambio aún en
  // transición: dos facetas elegidas seguidas perdían la primera. Encadenamos los cambios sobre el último valor pedido.
  const latestParams = useRef(searchParams);
  const issued = useRef<string[]>([]);
  useEffect(() => {
    // Mientras queden cambios nuestros por aplicar, la URL que llega es intermedia: no pisa al último pedido.
    const index = issued.current.indexOf(searchParams.toString());
    issued.current = index >= 0 ? issued.current.slice(index + 1) : [];
    if (issued.current.length === 0) latestParams.current = searchParams;
  }, [searchParams]);
  const setSearchParams = (update: URLSearchParams | ((previous: URLSearchParams) => URLSearchParams), options?: { replace?: boolean }) => {
    const next = typeof update === 'function' ? update(new URLSearchParams(latestParams.current)) : update;
    latestParams.current = next;
    issued.current.push(next.toString());
    setRouterSearchParams(next, options);
  };
  usePageTitle('Explorar becas');

  // La URL conserva filtros, vista y página al volver desde un detalle.
  const paramsKey = searchParams.toString();
  const regionId = searchParams.get('region') || '';
  const query = searchParams.get('q') || '';
  const idTipoBeca = searchParams.get('tipo') || '';
  const idInstitucion = searchParams.get('inst') || '';
  const idTipoInstitucion = searchParams.get('cat') || '';
  const sort = searchParams.get('sort') || 'relevancia';
  const page = Math.max(0, Number.parseInt(searchParams.get('page') || '0') || 0);
  const requestedSize = Number(searchParams.get('size') || DEFAULT_PAGE_SIZE);
  const pageSize = PAGE_SIZES.includes(requestedSize) ? requestedSize : DEFAULT_PAGE_SIZE;
  const tab = isAuthenticated && searchParams.get('mode') === 'recomendar' ? 'recomendar' : 'buscar';
  const vista = searchParams.get('vista') || '';
  const estatales = vista === 'estatales';
  const soloAbiertas = vista === 'abiertas';
  const resultsKey = `${isAuthenticated ? 'auth' : 'anon'}|${paramsKey}`;
  const [initialResults] = useState(() => cachedResults(resultsKey));
  const fetchedVersion = useRef(0);
  const [becas, setBecas] = useState<BecaSummary[]>(initialResults?.becas ?? []);
  const [loading, setLoading] = useState(!initialResults);
  const [totalElements, setTotalElements] = useState(initialResults?.totalElements ?? 0);
  const [totalPages, setTotalPages] = useState(initialResults?.totalPages ?? 0);
  const [error, setError] = useState('');
  const [requestVersion, setRequestVersion] = useState(0);
  const urgent = useRef(true);
  const [favIds, setFavIds] = useState<Set<string>>(new Set());
  const pendingFavoriteIds = useRef(new Set<string>());
  const [pendingFavorites, setPendingFavorites] = useState<Set<string>>(new Set());
  const [favoriteError, setFavoriteError] = useState('');
  const [filtersOpen, setFiltersOpen] = useState(false);
  const [sheetTab, setSheetTab] = useState<SheetTab>('region');
  const [options, setOptions] = useState<SearchFilterOptions | undefined>(() => filterOptionsCache.get(vista));
  const [catalogError, setCatalogError] = useState('');
  // Cambia cuando la URL se modifica desde fuera de los campos (reiniciar, quitar un filtro, volver atrás).
  const [fieldsVersion, setFieldsVersion] = useState(0);

  // La navegación llega en una transición: los campos se recrean cuando la URL nueva ya está aplicada.
  const [remountPending, setRemountPending] = useState(false);
  const [seenLocationKey, setSeenLocationKey] = useState(location.key);
  if (seenLocationKey !== location.key) {
    setSeenLocationKey(location.key);
    if (navigationType === 'POP' || remountPending) { setFieldsVersion(value => value + 1); setRemountPending(false); }
  }

  useEffect(() => {
    const controller = new AbortController();
    becaService.searchFilters(vista, controller.signal)
      .then(({ data }) => { filterOptionsCache.set(vista, data.data); setOptions(data.data); setCatalogError(''); })
      .catch(() => { if (!controller.signal.aborted) setCatalogError('No pudimos cargar las opciones de los filtros. Recarga la página para volver a intentarlo.'); });
    return () => controller.abort();
  }, [vista]);

  useEffect(() => {
    // Con resultados recientes de esta misma búsqueda (por ejemplo, al volver desde una ficha) no se pide nada;
    // «Reintentar» y «Quitar todos» cambian requestVersion y sí vuelven a pedir.
    const cached = requestVersion === fetchedVersion.current ? cachedResults(`${isAuthenticated ? 'auth' : 'anon'}|${paramsKey}`) : undefined;
    fetchedVersion.current = requestVersion;
    if (cached) {
      urgent.current = false;
      setBecas(cached.becas); setTotalElements(cached.totalElements); setTotalPages(cached.totalPages);
      setError(''); setLoading(false);
      return;
    }
    const params = new URLSearchParams(paramsKey);
    const controller = new AbortController();
    let active = true;
    const delay = urgent.current ? 0 : 400;
    urgent.current = false;
    const timer = setTimeout(async () => {
      setLoading(true);
      setError('');
      const p = Math.max(0, Number.parseInt(params.get('page') || '0') || 0);
      const sz = Number(params.get('size') || DEFAULT_PAGE_SIZE);
      const size = PAGE_SIZES.includes(sz) ? sz : DEFAULT_PAGE_SIZE;
      const number = (key: string) => params.get(key) ? Number(params.get(key)) : undefined;
      try {
        if (['region', 'tipo', 'inst', 'cat'].some(key => params.has(key) && !Number.isFinite(number(key)))) {
          throw new Error('Filtro numérico no válido');
        }
        const response = isAuthenticated && params.get('mode') === 'recomendar'
          ? await becaService.recomendar(p, size, controller.signal)
          : await (params.get('vista') !== 'abiertas' ? becaService.searchCatalogo : becaService.search)({ regionId: number('region'),
            incluirNacionales: params.has('region') ? false : undefined,
            soloEstatales: params.get('vista') === 'estatales' ? true : undefined,
            query: params.get('q') || undefined, idTipoBeca: number('tipo'), idInstitucion: number('inst'),
            idTipoInstitucion: number('cat'), sort: params.get('sort') || 'relevancia', page: p, size }, controller.signal);
        if (!active) return;
        resultsCache.set(`${isAuthenticated ? 'auth' : 'anon'}|${paramsKey}`, { becas: response.data.data.content,
          totalElements: response.data.data.totalElements, totalPages: response.data.data.totalPages, at: Date.now() });
        setBecas(response.data.data.content);
        setTotalElements(response.data.data.totalElements);
        setTotalPages(response.data.data.totalPages);
      } catch {
        if (!active) return;
        setBecas([]);
        setTotalElements(0);
        setTotalPages(0);
        setError('No pudimos cargar las becas. Revisa los filtros y tu conexión, e inténtalo de nuevo.');
      } finally {
        if (active) setLoading(false);
      }
    }, delay);
    return () => { active = false; clearTimeout(timer); controller.abort(); };
  }, [paramsKey, requestVersion, isAuthenticated]);

  // Un enlace guardado o un cambio de sección puede traer filtros que ya no se pueden combinar: se sueltan.
  const staleFilters = options && filterOptionsCache.get(vista) === options && tab === 'buscar'
    ? incompatibleFilters(options, { regionId, idTipoInstitucion, idInstitucion, idTipoBeca }).join() : '';
  useEffect(() => {
    if (!staleFilters) return;
    urgent.current = true;
    setSearchParams(previous => {
      const next = new URLSearchParams(previous);
      for (const key of staleFilters.split(',') as FilterKey[]) next.delete(filterParam[key]);
      next.delete('page');
      return next;
    }, { replace: true });
    // setSearchParams encadena sobre la última URL pedida, así que basta con reaccionar a staleFilters.
    // eslint-disable-next-line react-hooks/exhaustive-deps
  }, [staleFilters]);

  useEffect(() => {
    if (!isAuthenticated) return;
    let active = true;
    favoritoService.listar().then(({ data }) => {
      if (active) setFavIds(new Set(data.data.map(b => b.idBeca)));
    }).catch(() => { /* La búsqueda sigue disponible si no se cargan favoritos. */ });
    return () => { active = false; };
  }, [isAuthenticated]);

  const updateParam = (key: string, value: string, immediate = false) => {
    urgent.current = immediate;
    setSearchParams(previous => {
      const next = new URLSearchParams(previous);
      if (value) next.set(key, value); else next.delete(key);
      if (key !== 'page') next.delete('page');
      return next;
    }, { replace: true });
  };
  const clearParam = (key: string) => { setRemountPending(true); updateParam(key, '', true); };
  const filterValues = { regionId, idTipoInstitucion, idInstitucion, idTipoBeca };
  /** Aplica un filtro y suelta los que ya no calzan con él (por ejemplo, una universidad al elegir Municipalidades). */
  const applyFilter = (key: FilterKey, value: string) => {
    const values = { ...filterValues, [({ region: 'regionId', cat: 'idTipoInstitucion', inst: 'idInstitucion', tipo: 'idTipoBeca' } as const)[key]]: value };
    const dropped = incompatibleFilters(options, values, key);
    urgent.current = true;
    setSearchParams(previous => {
      const next = new URLSearchParams(previous);
      if (value) next.set(filterParam[key], value); else next.delete(filterParam[key]);
      for (const other of dropped) next.delete(filterParam[other]);
      next.delete('page');
      return next;
    }, { replace: true });
  };

  const closeSheet = useCallback(() => setFiltersOpen(false), []);
  const handleSearch = () => { resultsCache.clear(); urgent.current = true; setRequestVersion(value => value + 1); };
  const handlePageChange = (p: number) => {
    updateParam('page', String(p), true);
    document.getElementById('resultados')?.scrollIntoView({ block: 'start' });
  };
  const handleReset = () => {
    resultsCache.clear();
    urgent.current = true;
    setRemountPending(true);
    setSearchParams(new URLSearchParams(), { replace: true });
    setRequestVersion(value => value + 1);
  };

  const handleToggleFavorito = async (idBeca: string) => {
    if (!isAuthenticated) { navigate('/login'); return; }
    if (pendingFavoriteIds.current.has(idBeca)) return;
    pendingFavoriteIds.current.add(idBeca);
    setPendingFavorites(new Set(pendingFavoriteIds.current));
    setFavoriteError('');
    const wasFav = favIds.has(idBeca);
    setFavIds(prev => {
      const n = new Set(prev);
      if (wasFav) n.delete(idBeca); else n.add(idBeca);
      return n;
    });
    try {
      if (wasFav) await favoritoService.eliminar(idBeca);
      else await favoritoService.guardar(idBeca);
    } catch {
      setFavoriteError('No pudimos actualizar tus favoritos. Inténtalo nuevamente.');
      setFavIds(prev => {
        const n = new Set(prev);
        if (wasFav) n.add(idBeca); else n.delete(idBeca);
        return n;
      });
    } finally {
      pendingFavoriteIds.current.delete(idBeca);
      setPendingFavorites(new Set(pendingFavoriteIds.current));
    }
  };

  const optionName = (list: { id: number; nombre: string }[] | undefined, id: string) => list?.find(o => String(o.id) === id)?.nombre;
  const chips = tab === 'buscar' ? ([
    ['q', query, `Texto: ${query}`],
    ['region', regionId, `Región: ${optionName(options?.regiones, regionId) ?? regionId}`],
    ['tipo', idTipoBeca, `Tipo: ${optionName(options?.tiposBeca, idTipoBeca) ?? idTipoBeca}`],
    ['inst', idInstitucion, `Institución: ${optionName(options?.instituciones, idInstitucion) ?? idInstitucion}`],
    ['cat', idTipoInstitucion, `Categoría: ${(name => name === 'Municipal' ? 'Municipalidades' : name)(optionName(options?.categorias, idTipoInstitucion)) ?? idTipoInstitucion}`],
  ] as const).filter(([, value]) => value) : [];
  const advancedCount = chips.filter(([key]) => key !== 'q').length;
  const firstShown = totalElements === 0 ? 0 : page * pageSize + 1;
  const lastShown = Math.min(totalElements, (page + 1) * pageSize);
  const countLabel = loading ? 'Buscando becas…' : totalElements > 0 ? `${formatCount(totalElements)} beca${totalElements !== 1 ? 's' : ''} encontrada${totalElements !== 1 ? 's' : ''}` : 'Sin resultados';

  // Franja de «departamentos», como las categorías destacadas de una tienda.
  const activeShelf = tab === 'recomendar' ? 'recomendar' : estatales ? 'estatales' : soloAbiertas ? 'abiertas' : '';
  const shelves = [
    { id: '', icon: LayoutGrid, label: 'Catálogo completo', hint: 'Todas las becas' },
    { id: 'abiertas', icon: CalendarCheck, label: 'Postulaciones abiertas', hint: 'Plazo vigente hoy' },
    { id: 'estatales', icon: Landmark, label: 'Estatales y JUNAEB', hint: 'Beneficios del Estado' },
    { id: 'recomendar', icon: Sparkles, label: 'Recomendadas', hint: isAuthenticated ? 'Según tu perfil' : 'Requiere iniciar sesión' },
  ] as const;
  const openShelf = (id: string) => {
    if (id === 'recomendar') { if (isAuthenticated) updateParam('mode', 'recomendar', true); else navigate('/login'); return; }
    urgent.current = true;
    setSearchParams(previous => {
      const next = new URLSearchParams(previous);
      next.delete('mode');
      if (next.get('vista') !== id && (id === 'estatales' || next.get('vista') === 'estatales')) for (const key of ['region', 'tipo', 'inst', 'cat']) next.delete(key);
      next.delete('page');
      if (id) next.set('vista', id); else next.delete('vista');
      return next;
    }, { replace: true });
  };

  // Números de página con elipsis: 1 … 4 5 6 … 21.
  const pageNumbers = (() => {
    const set = new Set([0, totalPages - 1, page - 1, page, page + 1].filter(n => n >= 0 && n < totalPages));
    const sorted = [...set].sort((a, b) => a - b);
    return sorted.flatMap((n, i) => i > 0 && n - sorted[i - 1] > 1 ? ['…' as const, n] : [n]);
  })();

  const gridClass = tab === 'buscar' ? 'grid grid-cols-1 gap-3 sm:grid-cols-2 sm:gap-4' : 'grid grid-cols-1 gap-3 sm:grid-cols-2 sm:gap-4 xl:grid-cols-3';
  const openSheet = (target: SheetTab) => { setSheetTab(target); setFiltersOpen(true); };
  const resultsStart = useRef<HTMLParagraphElement>(null);
  const mobileBar = useRef<HTMLDivElement>(null);
  const isDesktop = useMediaQuery('(min-width: 64rem)');
  const chromeHidden = useHideOnScroll(!isDesktop && tab === 'buscar' && !filtersOpen, resultsStart, mobileBar);
  // Menú y barra se mueven juntos, la misma distancia y al mismo ritmo, como un solo bloque.
  const [barHeight, setBarHeight] = useState(0);
  useEffect(() => {
    const bar = mobileBar.current;
    if (!bar) return;
    const observer = new ResizeObserver(() => setBarHeight(bar.offsetHeight));
    observer.observe(bar);
    return () => observer.disconnect();
  }, [isDesktop, tab]);

  const searchForm = tab === 'buscar' && <form role="search" aria-label="Buscar becas" className="flex w-full gap-2 lg:max-w-xl" onSubmit={event => { event.preventDefault(); handleSearch(); }}>
    <div className="relative min-w-0 flex-1">
      <label htmlFor="search-query" className="sr-only">Buscar</label>
      <Search aria-hidden="true" className="pointer-events-none absolute left-3.5 top-1/2 size-5 -translate-y-1/2 text-secondary" />
      <QueryField key={fieldsVersion} value={query} onCommit={value => updateParam('q', value)} />
    </div>
    <button type="submit" className={`${buttonPrimary} min-h-12 px-5`}>Buscar</button>
  </form>;

  const shelvesGroup = (
          <div role="group" aria-label="Secciones del catálogo" className="mt-4 grid grid-cols-2 gap-2 pb-4 sm:gap-3 lg:mt-5 lg:grid-cols-4 lg:pb-5">
            {shelves.map(({ id, icon: Icon, label, hint }) => {
              const pressed = activeShelf === id;
              return <button key={id || 'todo'} type="button" aria-pressed={pressed} onClick={() => openShelf(id)}
                className={`group flex min-h-14 min-w-0 items-center gap-2 rounded-2xl border p-2 text-left sm:gap-3 sm:p-2.5 transition-[background-color,border-color,box-shadow,transform] duration-150 ease-out active:scale-[0.98] motion-reduce:active:scale-100 ${focusRing} ${pressed ? 'border-primary bg-primary-wash ring-1 ring-inset ring-primary' : 'border-hairline bg-white hover:border-primary-tint hover:shadow-[0_6px_16px_-10px_rgb(26_95_180/0.35)]'}`}>
                <span aria-hidden="true" className={`flex size-9 shrink-0 items-center justify-center rounded-xl sm:size-11 ${pressed ? 'bg-primary text-white' : 'bg-primary-wash text-primary'}`}><Icon className="size-5" /></span>
                <span className="min-w-0">
                  <span className="block text-[0.8125rem] font-semibold leading-tight text-ink-deep sm:text-sm">{label}</span>
                  <span className="mt-0.5 hidden truncate text-xs text-body sm:block">{hint}</span>
                </span>
              </button>;
            })}
          </div>
  );

  return (
    <div className="min-h-screen bg-canvas-soft" style={{ ['--chrome-shift' as string]: `calc(4.25rem + ${barHeight}px)` }}>
      <a href="#resultados" className="sr-only focus:not-sr-only focus:fixed focus:left-3 focus:top-3 focus:z-50 focus:rounded-lg focus:bg-white focus:p-3 focus:text-primary focus:shadow">Saltar a los resultados</a>
      <PublicNavbar hidden={chromeHidden} />

      <div className="border-b border-hairline bg-white">
        <div className="mx-auto max-w-7xl px-4 pt-4 sm:px-6 sm:pt-6">
          <nav aria-label="Ruta de navegación" className="text-xs text-body">
            <ol className="flex flex-wrap items-center gap-1">
              <li><Link to="/" className={`rounded hover:text-primary hover:underline ${focusRing}`}>Inicio</Link></li>
              <li aria-hidden="true"><ChevronRight className="size-3" /></li>
              <li aria-current={activeShelf ? undefined : 'page'} className={activeShelf ? '' : 'font-medium text-ink-deep'}>Becas</li>
              {activeShelf && <><li aria-hidden="true"><ChevronRight className="size-3" /></li>
                <li aria-current="page" className="font-medium text-ink-deep">{shelves.find(s => s.id === activeShelf)?.label}</li></>}
            </ol>
          </nav>
          <div className="mt-3 flex flex-col gap-4 lg:flex-row lg:items-end lg:justify-between lg:gap-8">
            <h1 className="text-2xl font-bold tracking-tight text-ink-deep sm:text-3xl">Becas para estudiar en Chile</h1>
            {isDesktop && searchForm}
          </div>

          {isDesktop && shelvesGroup}
        </div>
      </div>

      {!isDesktop && <>
        {/* Móvil, como una tienda: buscador y Filtrar/Ordenar fijos bajo el menú; al bajar se esconden y al subir vuelven. */}
        {tab === 'buscar' && <div ref={mobileBar} className={`sticky top-[4.25rem] z-20 border-b border-hairline bg-white/95 px-4 py-2.5 backdrop-blur transition-transform motion-reduce:transition-none supports-[backdrop-filter]:bg-white/85 sm:px-6 ${chromeSlide(chromeHidden)}`}>
          {searchForm}
          <div className="mt-2 grid grid-cols-2 gap-2">
            <button type="button" aria-haspopup="dialog" aria-expanded={filtersOpen} onClick={() => openSheet('region')}
              className={`${buttonSecondary} min-h-11 rounded-full px-3`}>
              <SlidersHorizontal className="size-4 shrink-0" />Filtrar{advancedCount > 0 && <span className="rounded-full bg-primary px-1.5 text-xs text-white tabular">{advancedCount}</span>}
            </button>
            <button type="button" aria-haspopup="dialog" aria-label={`Ordenar: ${sortShort[sort] ?? 'Más relevantes'}`} onClick={() => openSheet('sort')}
              className={`${buttonSecondary} min-h-11 rounded-full px-3`}>
              <ArrowUpDown className="size-4 shrink-0" /><span className="whitespace-nowrap">{sortShort[sort] ?? 'Más relevantes'}</span>
            </button>
          </div>
        </div>}
        <div className="border-b border-hairline bg-white"><div className="px-4 sm:px-6">{shelvesGroup}</div></div>
      </>}
      <main id={MAIN_ID} tabIndex={-1} className={`mx-auto grid max-w-7xl gap-6 px-4 pb-10 focus:outline-none sm:px-6 lg:gap-8 lg:pt-6 ${tab === 'buscar' ? 'lg:grid-cols-[16rem_minmax(0,1fr)]' : 'pt-6'}`}>
        {tab === 'recomendar' && <PerfilRecomendaciones />}
        {tab === 'buscar' && <aside aria-label="Filtros" className="hidden lg:sticky lg:top-24 lg:block lg:self-start">
          <div className="rounded-2xl border border-hairline bg-white p-4">
            <h2 className="mb-4 flex items-center gap-2 text-base font-semibold text-ink-deep"><SlidersHorizontal aria-hidden="true" className="size-4 text-primary" />Filtrar por</h2>
            <SearchFilters key={`${vista}-${fieldsVersion}`} options={options} catalogError={catalogError}
              regionId={regionId} idTipoBeca={idTipoBeca} idInstitucion={idInstitucion} idTipoInstitucion={idTipoInstitucion}
              onChange={applyFilter} />
            <button type="button" onClick={handleReset} className={`${buttonSecondary} mt-5 w-full`}><RotateCcw className="size-4" />Reiniciar filtros</button>
          </div>
        </aside>}
        {tab === 'buscar' && <FilterSheet open={filtersOpen} initialTab={sheetTab} options={options}
          regionId={regionId} idTipoBeca={idTipoBeca} idInstitucion={idInstitucion} idTipoInstitucion={idTipoInstitucion}
          sort={sort} sortChoices={sortOptions.map(([value, label]) => ({ value, label }))}
          section={activeShelf} sectionChoices={shelves.map(({ id, label, hint }) => ({ value: id, label, hint }))}
          resultsLabel={loading ? 'Ver resultados' : `Ver ${formatCount(totalElements)} beca${totalElements !== 1 ? 's' : ''}`}
          activeCount={chips.length} onClose={closeSheet}
          onSort={value => updateParam('sort', value, true)}
          onSection={value => { openShelf(value); if (value === 'recomendar') setFiltersOpen(false); }}
          onFilter={applyFilter} onReset={handleReset} />}

        <section id="resultados" tabIndex={-1} aria-label="Resultados de búsqueda" aria-busy={loading} className="min-w-0 scroll-mt-36 outline-none lg:scroll-mt-24">
          <div className="flex items-center gap-2">
            <h2 className="sr-only lg:not-sr-only lg:text-lg lg:font-semibold lg:text-ink-deep lg:tabular" aria-live="polite">{countLabel}</h2>
            {tab === 'buscar' && <div className="ml-auto hidden items-center gap-2 lg:flex">
              <label htmlFor="search-sort" className="whitespace-nowrap text-sm text-body">Ordenar por</label>
              <select id="search-sort" value={sort} onChange={e => updateParam('sort', e.target.value, true)} aria-describedby={sort.startsWith('monto') ? 'coverage-order-note' : undefined}
                className={`${fieldSelect} w-auto`}>
                {sortOptions.map(([value, label]) => <option key={value} value={value}>{label}</option>)}
              </select>
            </div>}
          </div>
          <p ref={resultsStart} aria-hidden="true" className="mt-4 text-sm font-medium text-body tabular lg:hidden">{countLabel}</p>

          {chips.length > 0 && <div aria-label="Filtros activos" className="mt-3 flex flex-wrap gap-2 lg:mt-4">
            {chips.map(([key, , label]) => <button key={key} type="button" onClick={() => clearParam(key)} aria-label={`Quitar filtro ${label}`}
              className={`inline-flex min-h-9 max-w-full items-center gap-1.5 break-words rounded-full border border-primary/25 bg-primary-wash px-3 text-left text-sm text-primary hover:border-primary ${focusRing}`}>
              {label} <X aria-hidden="true" className="size-3.5 shrink-0" />
            </button>)}
            {chips.length > 1 && <button type="button" onClick={handleReset} className={`${buttonLink} min-h-9 text-sm`}>Quitar todos</button>}
          </div>}

          {tab === 'buscar' && sort.startsWith('monto') && <p id="coverage-order-note" role="note" className={`${noticeInfo} mt-4`}>
            Agrupamos por moneda y periodicidad y ordenamos el importe dentro de cada grupo. No convertimos monedas ni anualizamos pagos. Los beneficios sin importe confirmado aparecen al final; los empates conservan un orden estable.
          </p>}

          {error && <div role="alert" className={`${noticeError} mt-4`}>
            <p>{error}</p><button type="button" onClick={handleSearch} className={`${buttonLink} text-danger`}>Reintentar</button>
          </div>}
          {favoriteError && <p role="alert" className={`${noticeError} mt-4`}>{favoriteError}</p>}

          <div className="mt-4">
            {loading ? (
              <div role="status" aria-label="Cargando becas" className={gridClass}>
                {Array.from({ length: 6 }).map((_, i) => (
                  <div key={i} className="h-56 animate-pulse overflow-hidden rounded-2xl border border-hairline bg-white motion-reduce:animate-none">
                    <div className="flex-1 space-y-2 p-4"><div className="h-3 w-1/2 rounded bg-surface-muted" /><div className="h-4 w-5/6 rounded bg-hairline" /><div className="h-5 w-2/3 rounded bg-surface-muted" /></div>
                  </div>
                ))}
              </div>
            ) : becas.length > 0 ? (
              <>
                <ul className={gridClass}>
                  {becas.map((beca) => (
                    <li key={beca.idBeca}>
                      <BecaCard beca={beca} href={`/becas/${beca.idBeca}`} isFavorito={favIds.has(beca.idBeca)}
                        favoritoPending={pendingFavorites.has(beca.idBeca)} onToggleFavorito={isAuthenticated ? handleToggleFavorito : undefined} />
                    </li>
                  ))}
                </ul>

                {tab === 'buscar' && <details className="group mt-6 rounded-2xl border border-hairline bg-white text-sm open:pb-3">
                  <summary className={`flex min-h-12 cursor-pointer list-none items-center justify-between gap-2 px-4 font-medium text-primary [&::-webkit-details-marker]:hidden ${focusRing}`}>
                    <span className="inline-flex items-center gap-2"><Info aria-hidden="true" className="size-4" />{estatales ? 'Beneficios de JUNAEB y otros organismos del Estado' : soloAbiertas ? 'Solo se muestran becas con un plazo de postulación vigente' : 'Cómo leer los estados de cada beca'}</span>
                    <ChevronRight aria-hidden="true" className="size-4 transition-transform group-open:rotate-90 motion-reduce:transition-none" />
                  </summary>
                  <ul className="space-y-1.5 px-4 text-body">
                    <li><strong className="font-medium text-ink-deep">Postulación abierta:</strong> plazo vigente acreditado en la fuente oficial.</li>
                    <li><strong className="font-medium text-ink-deep">Disponible todos los años:</strong> se convoca cada año, pero solo se postula en ciertos plazos.</li>
                    <li><strong className="font-medium text-ink-deep">Fechas por confirmar:</strong> el calendario no está acreditado; no significa que la beca se haya descartado.</li>
                    <li><strong className="font-medium text-ink-deep">Convocatoria cerrada:</strong> muestra sus fechas para identificar el proceso anterior.</li>
                    <li>Cada ficha muestra su fuente oficial. Revisa siempre los requisitos ahí antes de postular.</li>
                  </ul>
                </details>}

                {totalPages > 0 && (
                  <nav aria-label="Paginación" className="mt-6 flex flex-col items-center gap-4 border-t border-hairline pt-6">
                    <div className="flex items-center gap-1">
                      <button type="button" disabled={page === 0} aria-label="Página anterior" onClick={() => handlePageChange(page - 1)} className={`${pagerButton} disabled:cursor-not-allowed disabled:opacity-40`}>
                        <ChevronLeft className="size-5" />
                      </button>
                      {pageNumbers.map((n, i) => n === '…'
                        ? <span key={`gap-${i}`} aria-hidden="true" className="w-6 text-center text-body">…</span>
                        : <button key={n} type="button" aria-label={`Página ${n + 1}`} aria-current={n === page ? 'page' : undefined} onClick={() => n !== page && handlePageChange(n)}
                          className={`${pagerButton} tabular ${n === page ? 'border-primary bg-primary font-semibold text-white hover:bg-primary' : ''}`}>{n + 1}</button>)}
                      <button type="button" disabled={page >= totalPages - 1} aria-label="Página siguiente" onClick={() => handlePageChange(page + 1)} className={`${pagerButton} disabled:cursor-not-allowed disabled:opacity-40`}>
                        <ChevronRight className="size-5" />
                      </button>
                    </div>
                    <div className="flex flex-wrap items-center justify-center gap-x-4 gap-y-2 text-sm text-body">
                      <p className="tabular">{formatCount(firstShown)}–{formatCount(lastShown)} de {formatCount(totalElements)}</p>
                      <div className="flex items-center gap-2">
                        <label htmlFor="page-size">Resultados por página</label>
                        <select id="page-size" value={pageSize} onChange={e => updateParam('size', e.target.value, true)} className={`${fieldSelect} w-24`}>
                          {PAGE_SIZES.map(size => <option key={size} value={size}>{size}</option>)}
                        </select>
                      </div>
                    </div>
                  </nav>
                )}
              </>
            ) : !error && (
              <div className="rounded-2xl border border-hairline bg-white px-6 py-12 text-center">
                <span aria-hidden="true" className="mx-auto mb-4 flex size-16 items-center justify-center rounded-full bg-primary-wash text-primary"><Search className="size-7" /></span>
                <p className="text-lg font-semibold text-ink-deep">{tab === 'recomendar' ? 'No encontramos coincidencias con tu perfil' : 'No se encontraron becas con esos filtros'}</p>
                <p className="mt-1 text-sm text-body">{tab === 'recomendar' ? 'Completa tu perfil o consulta las becas en el buscador.' : 'Prueba con menos filtros, otra palabra o revisa el catálogo completo.'}</p>
                {tab === 'buscar' && chips.length > 0 && <button type="button" onClick={handleReset} className={`${buttonSecondary} mt-5`}>Quitar todos los filtros</button>}
              </div>
            )}
          </div>
        </section>
      </main>
    </div>
  );
}
