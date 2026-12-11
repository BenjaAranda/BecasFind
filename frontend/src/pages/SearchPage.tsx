import { useState, useEffect, useRef } from 'react';
import { Link, useLocation, useNavigate, useNavigationType, useSearchParams } from 'react-router-dom';
import { Search, SlidersHorizontal, Sparkles, X, ChevronLeft, ChevronRight, UserRound, UserPlus, Pencil } from 'lucide-react';
import { becaService, type SearchFilterOptions } from '../services/becaService';
import { useAuth } from '../context/useAuth';
import { favoritoService } from '../services/favoritoService';
import { perfilService } from '../services/perfilService';
import type { BecaSummary, PerfilEstudiante } from '../types';
import SearchFilters from '../components/common/SearchFilters';
import BecaCard from '../components/common/BecaCard';
import PublicNavbar, { MAIN_ID } from '../components/layout/PublicNavbar';
import { buttonLink, buttonPrimary, buttonSecondary, card, eyebrow, fieldInput, focusRing, noticeError, noticeInfo } from '../components/ui/styles';
import { usePageTitle } from '../hooks/usePageTitle';
import { formatCount } from '../utils/numbers';

const sortOptions = [
  ['relevancia', 'Más relevantes'], ['fechaAsc', 'Más próximas a vencer'], ['fechaDesc', 'Mayor plazo'],
  ['montoAsc', 'Menor importe dentro de cada grupo'], ['montoDesc', 'Mayor importe dentro de cada grupo'],
] as const;

/** Texto de búsqueda con estado propio; la URL se actualiza al escribir pero nunca reescribe lo que se está tecleando. */
function QueryField({ value, onCommit }: { value: string; onCommit: (v: string) => void }) {
  const [text, setText] = useState(value);
  return <input id="search-query" type="search" enterKeyHint="search" autoComplete="off" maxLength={200} value={text}
    onChange={event => { setText(event.target.value); onCommit(event.target.value); }}
    placeholder="Nombre de la beca o palabra clave, p. ej. «indígena»…"
    className={`${fieldInput} min-h-12 pl-10 text-base`} />;
}

export default function SearchPage() {
  const navigate = useNavigate();
  const location = useLocation();
  const navigationType = useNavigationType();
  const { isAuthenticated } = useAuth();
  const [searchParams, setSearchParams] = useSearchParams();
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
  const requestedSize = Number(searchParams.get('size') || 12);
  const pageSize = [12, 50, 100].includes(requestedSize) ? requestedSize : 12;
  const tab = isAuthenticated && searchParams.get('mode') === 'recomendar' ? 'recomendar' : 'buscar';
  const vista = searchParams.get('vista') || '';
  const estatales = vista === 'estatales';
  const soloAbiertas = vista === 'abiertas';
  const [becas, setBecas] = useState<BecaSummary[]>([]);
  const [loading, setLoading] = useState(true);
  const [totalElements, setTotalElements] = useState(0);
  const [totalPages, setTotalPages] = useState(0);
  const [error, setError] = useState('');
  const [requestVersion, setRequestVersion] = useState(0);
  const urgent = useRef(true);
  const [favIds, setFavIds] = useState<Set<string>>(new Set());
  const pendingFavoriteIds = useRef(new Set<string>());
  const [pendingFavorites, setPendingFavorites] = useState<Set<string>>(new Set());
  const [favoriteError, setFavoriteError] = useState('');
  const [filtersOpen, setFiltersOpen] = useState(false);
  const [options, setOptions] = useState<SearchFilterOptions>();
  const [catalogError, setCatalogError] = useState('');
  const [perfil, setPerfil] = useState<PerfilEstudiante | null>(null);
  const [perfilError, setPerfilError] = useState('');
  const perfilCompleto = !!perfil && (perfil.rshPorcentaje != null || perfil.nemPromedio != null || !!perfil.region || !!perfil.institucion);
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
      .then(({ data }) => { setOptions(data.data); setCatalogError(''); })
      .catch(() => { if (!controller.signal.aborted) setCatalogError('No pudimos cargar las opciones de los filtros. Recarga la página para volver a intentarlo.'); });
    return () => controller.abort();
  }, [vista]);

  useEffect(() => {
    const params = new URLSearchParams(paramsKey);
    const controller = new AbortController();
    let active = true;
    const delay = urgent.current ? 0 : 400;
    urgent.current = false;
    const timer = setTimeout(async () => {
      setLoading(true);
      setError('');
      const p = Math.max(0, Number.parseInt(params.get('page') || '0') || 0);
      const sz = Number(params.get('size') || 12);
      const size = [12, 50, 100].includes(sz) ? sz : 12;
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

  useEffect(() => {
    if (tab !== 'recomendar') return;
    let active = true;
    perfilService.getPerfil()
      .then(({ data }) => { if (active) { setPerfil(data.data); setPerfilError(''); } })
      .catch(() => { if (active) setPerfilError('No pudimos cargar tu perfil.'); });
    return () => { active = false; };
  }, [tab]);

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
  const changeView = (nextView: string) => {
    if (vista === nextView) return;
    urgent.current = true;
    setSearchParams(previous => {
      const next = new URLSearchParams(previous);
      for (const key of ['page', 'region', 'tipo', 'inst', 'cat']) next.delete(key);
      if (nextView) next.set('vista', nextView); else next.delete('vista');
      return next;
    }, { replace: true });
  };

  const handleSearch = () => { urgent.current = true; setRequestVersion(value => value + 1); };
  const handlePageChange = (p: number) => {
    updateParam('page', String(p), true);
    document.getElementById('resultados')?.scrollIntoView({ block: 'start' });
  };
  const handleReset = () => {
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
    ['cat', idTipoInstitucion, `Categoría: ${optionName(options?.categorias, idTipoInstitucion) ?? idTipoInstitucion}`],
  ] as const).filter(([, value]) => value) : [];
  const advancedCount = chips.filter(([key]) => key !== 'q').length;
  const firstShown = totalElements === 0 ? 0 : page * pageSize + 1;
  const lastShown = Math.min(totalElements, (page + 1) * pageSize);
  const pills = (pressed: boolean) => `inline-flex min-h-11 items-center rounded-full border px-4 text-sm font-medium transition duration-150 active:scale-[0.97] motion-reduce:transform-none ${focusRing} ${pressed ? 'border-primary bg-primary text-white' : 'border-field bg-white text-primary hover:border-primary hover:bg-primary-wash'}`;

  return (
    <div className="min-h-screen bg-canvas-soft">
      <a href="#resultados" className="sr-only focus:not-sr-only focus:fixed focus:left-3 focus:top-3 focus:z-50 focus:rounded-sm focus:bg-white focus:p-3 focus:text-primary focus:shadow">Saltar a los resultados</a>
      <PublicNavbar />

      <div className="border-b border-hairline bg-white">
        <div className="mx-auto max-w-7xl px-4 pb-5 pt-6 sm:px-6 sm:pt-8">
          <p className={eyebrow}>Catálogo de becas</p>
          <h1 className="mt-2 text-3xl font-semibold tracking-tight text-primary sm:text-4xl">Becas para estudiar en Chile</h1>
          {tab === 'buscar' ? <>
            <form role="search" aria-label="Buscar becas" className="mt-5 flex max-w-3xl gap-2" onSubmit={event => { event.preventDefault(); handleSearch(); }}>
              <div className="relative min-w-0 flex-1">
                <label htmlFor="search-query" className="sr-only">Buscar</label>
                <Search aria-hidden="true" className="pointer-events-none absolute left-3 top-1/2 size-5 -translate-y-1/2 text-secondary" />
                <QueryField key={fieldsVersion} value={query} onCommit={value => updateParam('q', value)} />
              </div>
              <button type="submit" className={`${buttonPrimary} min-h-12 px-5`}>Buscar</button>
            </form>
            <div className="mt-4 flex flex-wrap items-center gap-x-4 gap-y-2">
              <div role="group" aria-label="Vista del buscador" className="flex flex-wrap gap-2">
                <button type="button" aria-pressed={!estatales} onClick={() => changeView(soloAbiertas ? 'abiertas' : '')} className={pills(!estatales)}>Catálogo completo</button>
                <button type="button" aria-pressed={estatales} onClick={() => changeView('estatales')} className={pills(estatales)}>Estatales y JUNAEB</button>
              </div>
              {!estatales && <label className="inline-flex min-h-11 cursor-pointer items-center gap-2 text-sm font-medium text-primary">
                <input type="checkbox" checked={soloAbiertas} onChange={event => changeView(event.target.checked ? 'abiertas' : '')}
                  className={`size-5 cursor-pointer accent-primary ${focusRing}`} />
                Solo postulaciones abiertas
              </label>}
            </div>
          </> : <p className="mt-3 max-w-2xl text-body">Ordenadas según tu perfil: primero las de tu institución, luego los beneficios del Estado y las de tu región, con las postulaciones abiertas primero en cada grupo.</p>}
          <div className="mt-4 flex flex-wrap items-center gap-2 border-t border-hairline pt-4 text-sm">
            <span className="text-body">Modo:</span>
            <button type="button" aria-pressed={tab === 'buscar'} onClick={() => updateParam('mode', '', true)} className={`${pills(tab === 'buscar')} min-h-9 px-3`}>
              <Search className="mr-1.5 size-4" />Buscador
            </button>
            <button type="button" aria-pressed={tab === 'recomendar'} onClick={() => isAuthenticated ? updateParam('mode', 'recomendar', true) : navigate('/login')} className={`${pills(tab === 'recomendar')} min-h-9 px-3`}>
              <Sparkles className="mr-1.5 size-4" />Recomendadas
            </button>
            {!isAuthenticated && <span className="text-body">Gratis y sin cuenta. <Link to="/login" className="font-medium text-primary underline underline-offset-4">Inicia sesión</Link> para guardar favoritas y ver recomendaciones.</span>}
          </div>
        </div>
      </div>

      <main id={MAIN_ID} tabIndex={-1} className={`mx-auto grid max-w-7xl gap-6 px-4 py-6 focus:outline-none sm:px-6 lg:gap-8 ${tab === 'buscar' ? 'lg:grid-cols-[16.5rem_minmax(0,1fr)]' : ''}`}>
        {tab === 'buscar' && <aside aria-label="Filtros" className="lg:sticky lg:top-24 lg:self-start">
          <div id="search-filter-fields" className={`${filtersOpen ? 'block' : 'hidden'} ${card} p-5 lg:block`}>
            <h2 className="mb-4 flex items-center gap-2 text-base font-semibold text-primary"><SlidersHorizontal className="size-4" />Afina tu búsqueda</h2>
            <SearchFilters key={`${vista}-${fieldsVersion}`} options={options} catalogError={catalogError}
              regionId={regionId} idTipoBeca={idTipoBeca} idInstitucion={idInstitucion} idTipoInstitucion={idTipoInstitucion}
              onRegionChange={value => updateParam('region', value)}
              onTipoBecaChange={value => updateParam('tipo', value)} onInstitucionChange={value => updateParam('inst', value)} onTipoInstitucionChange={value => updateParam('cat', value)}
              onSearch={handleSearch} onReset={handleReset} onDone={() => setFiltersOpen(false)} />
          </div>
        </aside>}

        <section id="resultados" tabIndex={-1} aria-label="Resultados de búsqueda" aria-busy={loading} className="min-w-0 scroll-mt-24 outline-none">
          {/* «Recomendadas» no tiene filtros: se basa en el perfil. Sin perfil, la sección invita a crearlo. */}
          {tab === 'recomendar' && <section aria-labelledby="perfil-recomendaciones" className={`${card} mb-6 flex flex-col gap-5 p-5 sm:flex-row sm:items-center sm:justify-between sm:p-6`}>
            <div className="flex min-w-0 items-start gap-4">
              <span aria-hidden="true" className="flex size-11 shrink-0 items-center justify-center rounded-full bg-primary-wash text-primary"><UserRound className="size-5" /></span>
              <div className="min-w-0">
                <h2 id="perfil-recomendaciones" className="text-lg font-semibold text-primary">{perfilCompleto ? 'Recomendadas según tu perfil' : 'Crea tu perfil para recibir recomendaciones'}</h2>
                {perfilError ? <p className="mt-1 text-sm text-danger">{perfilError}</p> : perfilCompleto
                  ? <p className="mt-1 text-sm text-body">{[perfil?.rshPorcentaje != null && `RSH ${perfil.rshPorcentaje}%`, perfil?.nemPromedio != null && `NEM ${String(perfil.nemPromedio).replace('.', ',')}`, perfil?.region?.nombre, perfil?.institucion?.nombre].filter(Boolean).join(' · ')}</p>
                  : <p className="mt-1 max-w-xl text-sm text-body">Cuéntanos tu RSH, tu promedio NEM, tu región y dónde estudias. Con eso ordenamos primero las becas que mejor calzan contigo.</p>}
                <p className="mt-2 text-xs text-body">Una recomendación no garantiza que puedas postular: revisa siempre los requisitos oficiales.</p>
              </div>
            </div>
            <Link to="/perfil" className={`${perfilCompleto ? buttonSecondary : buttonPrimary} shrink-0`}>
              {perfilCompleto ? <><Pencil className="size-4" aria-hidden="true" />Editar mi perfil</> : <><UserPlus className="size-4" aria-hidden="true" />Crear mi perfil</>}
            </Link>
          </section>}
          <div className="flex flex-wrap items-center justify-between gap-3">
            <h2 className="text-xl font-semibold text-primary tabular" aria-live="polite">
              {loading ? 'Buscando becas…' : totalElements > 0 ? `${formatCount(totalElements)} beca${totalElements !== 1 ? 's' : ''} encontrada${totalElements !== 1 ? 's' : ''}` : 'Sin resultados'}
            </h2>
            <div className="flex flex-wrap items-center gap-2">
              {tab === 'buscar' && <button type="button" aria-expanded={filtersOpen} aria-controls="search-filter-fields" onClick={() => setFiltersOpen(value => !value)} className={`${buttonSecondary} lg:hidden`}>
                <SlidersHorizontal className="size-4" />{filtersOpen ? 'Ocultar filtros' : 'Mostrar filtros'}{advancedCount > 0 && <span className="rounded-full bg-primary px-1.5 text-xs text-white">{advancedCount}</span>}
              </button>}
              {tab === 'buscar' && <div className="flex min-w-0 max-w-full flex-wrap items-center gap-2 lg:flex-nowrap">
                <label htmlFor="search-sort" className="text-sm text-body">Ordenar por</label>
                <select id="search-sort" value={sort} onChange={e => updateParam('sort', e.target.value, true)} aria-describedby={sort.startsWith('monto') ? 'coverage-order-note' : undefined}
                  className={`${fieldInput} max-w-full min-w-0 pr-8 lg:w-auto`}>
                  {sortOptions.map(([value, label]) => <option key={value} value={value}>{label}</option>)}
                </select>
              </div>}
            </div>
          </div>

          {chips.length > 0 && <div aria-label="Filtros activos" className="mt-4 flex flex-wrap gap-2">
            {chips.map(([key, , label]) => <button key={key} type="button" onClick={() => clearParam(key)} aria-label={`Quitar filtro ${label}`}
              className={`inline-flex min-h-9 max-w-full items-center gap-1.5 break-words rounded-full border border-hairline-strong bg-primary-wash px-3 text-left text-sm text-primary hover:border-primary ${focusRing}`}>
              {label} <X aria-hidden="true" className="size-3.5 shrink-0" />
            </button>)}
            {chips.length > 1 && <button type="button" onClick={handleReset} className={`${buttonLink} min-h-9 text-sm`}>Quitar todos</button>}
          </div>}

          {tab === 'buscar' && sort.startsWith('monto') && <p id="coverage-order-note" role="note" className={`${noticeInfo} mt-4`}>
            Agrupamos por moneda y periodicidad y ordenamos el importe dentro de cada grupo. No convertimos monedas ni anualizamos pagos. Los beneficios sin importe confirmado aparecen al final; los empates conservan un orden estable.
          </p>}

          {tab === 'buscar' && <details className="group mt-4 rounded-xl border border-black/[0.06] bg-white shadow-[0_1px_2px_rgba(15,23,42,0.04),0_4px_16px_rgba(15,23,42,0.04)] text-sm open:pb-3">
            <summary className={`flex min-h-11 cursor-pointer list-none items-center justify-between gap-2 px-4 font-medium text-primary ${focusRing}`}>
              {estatales ? 'Beneficios de JUNAEB y otros organismos del Estado' : soloAbiertas ? 'Solo se muestran becas con un plazo de postulación vigente' : 'Cómo leer los estados de cada beca'}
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

          {error && <div role="alert" className={`${noticeError} mt-4`}>
            <p>{error}</p><button type="button" onClick={handleSearch} className={`${buttonLink} text-danger`}>Reintentar</button>
          </div>}
          {favoriteError && <p role="alert" className={`${noticeError} mt-4`}>{favoriteError}</p>}

          <div className="mt-4">
            {loading ? (
              <div role="status" aria-label="Cargando becas" className="grid grid-cols-1 gap-4 md:grid-cols-2">
                {Array.from({ length: 6 }).map((_, i) => (
                  <div key={i} className="h-48 animate-pulse rounded-xl border border-black/[0.06] bg-white shadow-[0_1px_2px_rgba(15,23,42,0.04),0_4px_16px_rgba(15,23,42,0.04)] p-5 motion-reduce:animate-none">
                    <div className="mb-4 h-4 w-1/3 rounded-sm bg-surface-muted" />
                    <div className="mb-2 h-5 w-3/4 rounded-sm bg-hairline" />
                    <div className="mb-6 h-4 w-1/2 rounded-sm bg-surface-muted" />
                    <div className="h-4 w-full rounded-sm bg-surface-muted" />
                  </div>
                ))}
              </div>
            ) : becas.length > 0 ? (
              <>
                <ul className="grid grid-cols-1 gap-4 md:grid-cols-2">
                  {becas.map((beca) => (
                    <li key={beca.idBeca}>
                      <BecaCard beca={beca} href={`/becas/${beca.idBeca}`} isFavorito={favIds.has(beca.idBeca)}
                        favoritoPending={pendingFavorites.has(beca.idBeca)} onToggleFavorito={isAuthenticated ? handleToggleFavorito : undefined} />
                    </li>
                  ))}
                </ul>
                {totalPages > 0 && (
                  <nav aria-label="Paginación" className="mt-6 flex flex-wrap items-center justify-between gap-3 border-t border-hairline pt-4">
                    <p className="text-sm text-body tabular">{formatCount(firstShown)}–{formatCount(lastShown)} de {formatCount(totalElements)} · Página {page + 1} de {totalPages}</p>
                    <div className="flex items-center gap-2">
                      <button type="button" disabled={page === 0} aria-label="Página anterior" onClick={() => handlePageChange(page - 1)} className={`${buttonSecondary} px-3 disabled:cursor-not-allowed`}>
                        <ChevronLeft className="size-4" /><span className="hidden sm:inline">Anterior</span>
                      </button>
                      <button type="button" disabled={page >= totalPages - 1} aria-label="Página siguiente" onClick={() => handlePageChange(page + 1)} className={`${buttonSecondary} px-3 disabled:cursor-not-allowed`}>
                        <span className="hidden sm:inline">Siguiente</span><ChevronRight className="size-4" />
                      </button>
                    </div>
                    <div className="flex flex-wrap items-center gap-2 lg:flex-nowrap">
                      <label htmlFor="page-size" className="text-sm text-body">Resultados por página</label>
                      <select id="page-size" value={pageSize} onChange={e => updateParam('size', e.target.value, true)} className={`${fieldInput} w-20 pr-8`}>
                        <option value={12}>12</option>
                        <option value={50}>50</option>
                        <option value={100}>100</option>
                      </select>
                    </div>
                  </nav>
                )}
              </>
            ) : !error && (
              <div className="rounded-xl border border-black/[0.06] bg-white shadow-[0_1px_2px_rgba(15,23,42,0.04),0_4px_16px_rgba(15,23,42,0.04)] px-6 py-12 text-center">
                <Search aria-hidden="true" className="mx-auto mb-3 size-10 text-field" />
                <p className="text-lg font-medium text-primary">{tab === 'recomendar' ? 'No encontramos coincidencias con tu perfil' : 'No se encontraron becas con esos filtros'}</p>
                <p className="mt-1 text-sm text-body">{tab === 'recomendar' ? 'Completa tu perfil o consulta las becas en el buscador.' : 'Prueba con menos filtros o con otra palabra.'}</p>
                {tab === 'buscar' && chips.length > 0 && <button type="button" onClick={handleReset} className={`${buttonSecondary} mt-4`}>Quitar todos los filtros</button>}
              </div>
            )}
          </div>
        </section>
      </main>
    </div>
  );
}
