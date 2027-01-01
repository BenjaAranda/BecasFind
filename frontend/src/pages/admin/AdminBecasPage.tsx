import AdminDialog from '../../components/admin/AdminDialog';
import { useState, useCallback, useEffect, useMemo, useRef } from 'react';
import { useSearchParams } from 'react-router-dom';
import { adminService } from '../../services/adminService';
import type { AdminBecaSummary, ImportResult, Institucion, Region, TipoBeca, TipoInstitucion } from '../../types';
import BecaForm from '../../components/admin/BecaForm';
import AdminHeader from '../../components/admin/AdminHeader';
import BecasFilterPanel from '../../components/admin/BecasFilterPanel';
import BecasFilterSheet from '../../components/admin/BecasFilterSheet';
import { FILTER_KEYS, FILTER_META, FIXED_OPTIONS, INFORMACION_LABELS, NO_FILTERS, PAGE_SIZES, readListState, toApiFilters, writeListState, type FilterKey, type ListState } from '../../components/admin/becaFilters';
import { categoryRank, institutionRank } from '../../components/common/filterGroups';
import EstadoPostulacion from '../../components/common/EstadoPostulacion';
import Pagination from '../../components/ui/Pagination';
import { buttonDanger, buttonLink, buttonPrimary, buttonSecondary, fieldInput, focusRing, iconButton, noticeError, panel } from '../../components/ui/styles';
import { Plus, Edit, Trash2, ExternalLink, Eye, EyeOff, SlidersHorizontal, Upload, X, Search as SearchIcon } from 'lucide-react';
import { formatCalendarDate } from '../../utils/dates';
import { estadoPostulacion } from '../../utils/estadoPostulacion';
import { formatCount } from '../../utils/numbers';
import { usePageTitle } from '../../hooks/usePageTitle';
import { useMediaQuery } from '../../hooks/useMediaQuery';

const FILTERS_ID = 'admin-becas-filtros';
type Catalogs = { tipos: TipoBeca[]; categorias: TipoInstitucion[]; instituciones: Institucion[]; regiones: Region[] };
const NO_CATALOGS: Catalogs = { tipos: [], categorias: [], instituciones: [], regiones: [] };
const CATALOG_KEYS: FilterKey[] = ['cat', 'inst', 'tipo', 'region'];

/** La fecha que explica el estado: cuándo cierra, abre o cerró. */
function fechaDelEstado(beca: AdminBecaSummary) {
  const cierre = beca.fechaCierrePostulacion && formatCalendarDate(beca.fechaCierrePostulacion, true);
  switch (estadoPostulacion(beca)) {
    case 'ABIERTA': return `Cierra el ${cierre}`;
    case 'PROXIMA': return `Abre el ${formatCalendarDate(beca.fechaInicioPostulacion ?? null, true)}`;
    case 'CERRADA': return `Cerró el ${cierre}`;
    case 'CONVOCATORIA_ANUAL': return cierre ? `Último cierre: ${cierre}` : 'Sin fecha de cierre';
    default: return cierre ? `Cierre cargado: ${cierre}` : 'Sin fecha de cierre';
  }
}

function Estado({ beca }: { beca: AdminBecaSummary }) {
  return <div>
    <EstadoPostulacion beca={beca} neutro />
    <p className="mt-0.5 text-xs text-body tabular">{fechaDelEstado(beca)}{!beca.estadoActiva && <> · <span className="font-medium text-ink-deep">Ficha inactiva</span></>}</p>
  </div>;
}

function Publicacion({ beca }: { beca: AdminBecaSummary }) {
  if (beca.publicada === undefined) return <span className="text-sm text-body">Sin dato</span>;
  const Icon = beca.publicada ? Eye : EyeOff;
  return <span className={`inline-flex items-center gap-1.5 whitespace-nowrap text-sm ${beca.publicada ? 'text-ink-deep' : 'text-body'}`}>
    <Icon aria-hidden="true" className={`size-4 shrink-0 ${beca.publicada ? 'text-open' : ''}`} />{beca.publicada ? 'Publicada' : 'No publicada'}
  </span>;
}

export default function AdminBecasPage() {
  usePageTitle('Gestión de becas');
  const [searchParams, setSearchParams] = useSearchParams();
  // La lista manda y la URL la sigue: al recargar o volver al panel quedan los mismos filtros y la misma página.
  const [state, setState] = useState<ListState>(() => readListState(searchParams));
  const [becas, setBecas] = useState<AdminBecaSummary[]>([]);
  const [totalPages, setTotalPages] = useState(0);
  const [totalElements, setTotalElements] = useState(0);
  const [loading, setLoading] = useState(true);
  const [error, setError] = useState('');
  const [showFilters, setShowFilters] = useState(false);
  const [catalogs, setCatalogs] = useState<Catalogs>(NO_CATALOGS);
  const [catalogStatus, setCatalogStatus] = useState<'pending' | 'ready' | 'error'>('pending');
  const [showForm, setShowForm] = useState(false);
  const [editId, setEditId] = useState<number | null>(null);
  const [editData, setEditData] = useState<Record<string, unknown> | null>(null);
  const [toDelete, setToDelete] = useState<AdminBecaSummary | null>(null);
  const [showImport, setShowImport] = useState(false);
  const [importFile, setImportFile] = useState<File | null>(null);
  const [importResult, setImportResult] = useState<ImportResult | null>(null);
  const [importLoading, setImportLoading] = useState(false);
  const [deleteError, setDeleteError] = useState('');
  const [deleting, setDeleting] = useState(false);
  const [editing, setEditing] = useState(false);
  const [refresh, setRefresh] = useState(0);
  const fileInputRef = useRef<HTMLInputElement>(null);
  const results = useRef<HTMLDivElement>(null);
  const typing = useRef(false);
  const isWide = useMediaQuery('(min-width: 48rem)');
  const desktop = useMediaQuery('(min-width: 64rem)');

  useEffect(() => {
    let active = true;
    const controller = new AbortController();
    const delay = typing.current ? 400 : 0;
    typing.current = false;
    const timer = setTimeout(async () => {
      setLoading(true);
      setError('');
      try {
        const { data } = await adminService.getBecas(state.page, state.size, toApiFilters(state), controller.signal);
        if (!active) return;
        if (state.page > 0 && state.page >= data.data.totalPages) {
          setState(current => ({ ...current, page: Math.max(0, data.data.totalPages - 1) }));
          return;
        }
        setBecas(data.data.content);
        setTotalPages(data.data.totalPages);
        setTotalElements(data.data.totalElements);
      } catch {
        if (active) {
          setBecas([]);
          setTotalPages(0);
          setTotalElements(0);
          setError('No se pudieron cargar las becas. Reintenta la consulta.');
        }
      } finally { if (active) setLoading(false); }
    }, delay);
    return () => { active = false; clearTimeout(timer); controller.abort(); };
  }, [state, refresh]);

  const urlState = writeListState(state);
  const currentUrl = searchParams.toString();
  useEffect(() => {
    if (urlState !== currentUrl) setSearchParams(new URLSearchParams(urlState), { replace: true });
    // setSearchParams cambia en cada navegación; solo importa que la URL calce con la lista.
    // eslint-disable-next-line react-hooks/exhaustive-deps
  }, [urlState, currentUrl]);

  // Las opciones se piden recién cuando hacen falta: al abrir los filtros o si la URL ya trae uno que nombrar.
  const needsCatalogs = showFilters || CATALOG_KEYS.some(key => state[key]);
  useEffect(() => {
    if (!needsCatalogs || catalogStatus !== 'pending') return;
    let active = true;
    Promise.all([adminService.getTiposBeca(), adminService.getTiposInstitucion(), adminService.getInstituciones(), adminService.getRegiones()])
      .then(([tipos, categorias, instituciones, regiones]) => {
        if (!active) return;
        setCatalogs({ tipos: tipos.data.data, categorias: categorias.data.data, instituciones: instituciones.data.data, regiones: regiones.data.data });
        setCatalogStatus('ready');
      })
      .catch(() => { if (active) setCatalogStatus('error'); });
    return () => { active = false; };
  }, [needsCatalogs, catalogStatus]);

  const options = useMemo(() => {
    // Mismo orden que los filtros del explorador: categorías e instituciones por tipo, y el resto por nombre.
    const sorted = <T extends { nombre: string }>(list: T[], rank: (item: T) => number = () => 0) =>
      [...list].sort((a, b) => rank(a) - rank(b) || a.nombre.localeCompare(b.nombre, 'es'));
    return {
      ...FIXED_OPTIONS,
      cat: sorted(catalogs.categorias, c => categoryRank(c.nombre)).map(c => ({ value: String(c.idTipoInst), label: c.nombre === 'Municipal' ? 'Municipalidades' : c.nombre })),
      inst: sorted(catalogs.instituciones.filter(i => !state.cat || String(i.tipoInstitucion?.idTipoInst) === state.cat), i => institutionRank(i.tipoInstitucion?.nombre))
        .map(i => ({ value: String(i.idInstitucion), label: i.nombre })),
      tipo: sorted(catalogs.tipos).map(t => ({ value: String(t.idTipoBeca), label: t.nombre })),
      region: sorted(catalogs.regiones).map(r => ({ value: String(r.idRegion), label: r.nombre })),
    };
  }, [catalogs, state.cat]);

  const closeFilters = useCallback(() => setShowFilters(false), []);
  const reload = () => setRefresh(v => v + 1);
  const applyFilter = (key: FilterKey, value: string) => setState(current => {
    const next = { ...current, [key]: value, page: 0 };
    // Una institución de otra categoría dejaría la lista siempre vacía: se suelta.
    if (key === 'cat' && value && current.inst && !catalogs.instituciones.some(i => String(i.idInstitucion) === current.inst && String(i.tipoInstitucion?.idTipoInst) === value)) next.inst = '';
    return next;
  });
  const clearFilters = () => setState(current => ({ ...current, ...NO_FILTERS, page: 0 }));
  const changePage = (page: number) => {
    setState(current => ({ ...current, page }));
    results.current?.scrollIntoView({ block: 'start' });
  };

  const chips = FILTER_KEYS.filter(key => state[key]).map(key => ({ key,
    label: `${FILTER_META[key].title}: ${options[key].find(option => option.value === state[key])?.label ?? '…'}` }));
  const filtered = Boolean(state.q.trim()) || chips.length > 0;
  const countLabel = filtered
    ? `${formatCount(totalElements)} ${totalElements === 1 ? 'beca' : 'becas'} con esta búsqueda`
    : `${formatCount(totalElements)} ${totalElements === 1 ? 'beca' : 'becas'} en total`;

  const handleEdit = async (id: number) => {
    if (editing) return;
    setEditing(true);
    setError('');
    try {
      const { data } = await adminService.getBeca(id);
      const d = data.data;
      setEditData({
        nombre: d.nombre,
        descripcionCorta: d.descripcionCorta,
        descripcionLarga: d.descripcionLarga,
        montoCobertura: d.montoCobertura,
        cobertura: d.cobertura,
        idTipoBeca: d.tipoBeca?.idTipoBeca,
        idInstitucion: d.institucion?.idInstitucion,
        fechaInicioPostulacion: d.fechaInicioPostulacion,
        fechaCierrePostulacion: d.fechaCierrePostulacion,
        version: d.version,
        urlOficial: d.urlOficial,
        estadoActiva: d.estadoActiva,
        regionesIds: d.regiones?.map(r => r.idRegion),
        rshMaximoPorcentaje: d.requisitoPerfil?.rshMaximoPorcentaje?.toString(),
        nemMinimo: d.requisitoPerfil?.nemMinimo?.toString(),
        paesMinimo: d.requisitoPerfil?.paesMinimo?.toString(),
        esParaPrimerAnio: d.requisitoPerfil?.esParaPrimerAnio,
        esParaCursoSuperior: d.requisitoPerfil?.esParaCursoSuperior,
        documentosRequeridos: d.documentosRequeridos,
      });
      setEditId(id);
      setShowForm(true);
    } catch { setError('No se pudo cargar la beca para editar. Reintenta desde la fila.'); }
    finally { setEditing(false); }
  };

  const handleDelete = async () => {
    if (!toDelete || deleting) return;
    setDeleting(true);
    setDeleteError('');
    try {
      await adminService.deleteBeca(toDelete.idBeca);
      setToDelete(null);
      reload();
    } catch { setDeleteError('No se pudo eliminar la beca. Puedes reintentar.'); }
    finally { setDeleting(false); }
  };

  const handleFormSave = () => {
    // Al editar se queda en la misma página de la lista; una beca nueva vuelve al inicio.
    if (!editId) setState(current => ({ ...current, page: 0 }));
    setShowForm(false);
    setEditId(null);
    setEditData(null);
    reload();
  };

  const actions = (beca: AdminBecaSummary) => <div className="flex items-center">
    {beca.publicada && <a href={`/becas/${beca.publicId}`} aria-label={`Ver detalle de ${beca.nombre}`} title="Ver en el sitio público" target="_blank" rel="noopener noreferrer" className={`${iconButton} hover:bg-primary-wash hover:text-primary`}>
      <ExternalLink aria-hidden="true" className="size-4" />
    </a>}
    <button type="button" disabled={editing} aria-label={`Editar ${beca.nombre}`} title="Editar" onClick={() => handleEdit(beca.idBeca)} className={`${iconButton} hover:bg-primary-wash hover:text-primary`}>
      <Edit aria-hidden="true" className="size-4" />
    </button>
    <button type="button" aria-label={`Eliminar ${beca.nombre}`} title="Eliminar" onClick={() => { setDeleteError(''); setToDelete(beca); }} className={`${iconButton} hover:bg-danger-wash hover:text-danger`}>
      <Trash2 aria-hidden="true" className="size-4" />
    </button>
  </div>;
  const nombre = (beca: AdminBecaSummary) => <>
    <span className="font-medium text-ink-deep">{beca.nombre}</span>
    <span className="mt-0.5 block text-xs text-body">{[beca.nombreInstitucion, beca.nombreTipoBeca].filter(Boolean).join(' · ')}</span>
    {beca.informacion && <span className="mt-1 block text-xs text-body"><span className="font-medium text-ink-deep">{INFORMACION_LABELS[beca.informacion]}:</span> {beca.motivoInformacion}</span>}
  </>;
  const th = 'px-5 py-3 text-xs font-medium text-body';

  return (
    <>
      <AdminHeader title="Gestión de becas" actions={<>
        <button type="button" onClick={() => { setShowImport(true); setImportResult(null); setImportFile(null); }} className={buttonSecondary}>
          <Upload aria-hidden="true" className="size-4" />Importar CSV
        </button>
        <button type="button" onClick={() => { setEditId(null); setEditData(null); setShowForm(true); }} className={buttonPrimary}>
          <Plus aria-hidden="true" className="size-4" />Nueva beca
        </button>
      </>} />
      <div ref={results} className="mx-auto max-w-7xl px-4 pb-10 pt-2 sm:px-6">
      {/* El buscador acompaña al bajar, bajo el encabezado en móvil, para cambiar de búsqueda sin volver arriba. */}
      <div className="sticky top-14 z-20 -mx-4 bg-canvas-soft/95 px-4 py-3 backdrop-blur supports-[backdrop-filter]:bg-canvas-soft/85 lg:top-0 sm:-mx-6 sm:px-6">
        <div className="flex gap-2">
          <div className="relative min-w-0 flex-1">
            <SearchIcon aria-hidden="true" className="pointer-events-none absolute left-3.5 top-1/2 size-5 -translate-y-1/2 text-secondary" />
            <input type="text" autoComplete="off" placeholder="Beca, institución o tipo…" aria-label="Buscar beca" maxLength={200} value={state.q}
              onChange={event => { const q = event.target.value; typing.current = Boolean(q); setState(current => ({ ...current, q, page: 0 })); }}
              className={`${fieldInput} min-h-12 pl-11 text-base`} />
          </div>
          <button type="button" aria-label={chips.length ? `Filtros, ${chips.length} en uso` : "Filtros"} aria-expanded={showFilters} aria-haspopup={desktop ? undefined : 'dialog'} aria-controls={desktop ? FILTERS_ID : undefined} onClick={() => setShowFilters(open => !open)}
            className={`${buttonSecondary} min-h-12 shrink-0 ${showFilters ? 'border-primary/50 bg-primary-wash' : ''}`}>
            <SlidersHorizontal aria-hidden="true" className="size-4" />Filtros{chips.length > 0 && <span className="rounded-full bg-primary px-1.5 text-xs text-white tabular">{chips.length}</span>}
          </button>
        </div>
      </div>

      {desktop ? showFilters && <BecasFilterPanel id={FILTERS_ID} state={state} options={options} catalogError={catalogStatus === 'error'}
        onRetryCatalog={() => setCatalogStatus('pending')} onFilter={applyFilter} />
        : <BecasFilterSheet open={showFilters} state={state} options={options} catalogStatus={catalogStatus} activeCount={chips.length}
          resultsLabel={`Ver ${formatCount(totalElements)} ${totalElements === 1 ? 'beca' : 'becas'}`}
          onRetryCatalog={() => setCatalogStatus('pending')} onFilter={applyFilter} onReset={clearFilters} onClose={closeFilters} />}

      <div className="flex min-h-14 flex-wrap items-center gap-2 py-2">
        <p role="status" className="mr-2 text-sm font-medium text-ink-deep tabular">{loading && !becas.length ? 'Cargando becas…' : countLabel}</p>
        {chips.map(({ key, label }) => <button key={key} type="button" onClick={() => applyFilter(key, '')} aria-label={`Quitar filtro ${label}`}
          className={`inline-flex min-h-9 max-w-full cursor-pointer items-center gap-1.5 rounded-full border border-primary/25 bg-primary-wash px-3 text-left text-sm text-primary hover:border-primary ${focusRing}`}>
          {label}<X aria-hidden="true" className="size-3.5 shrink-0" />
        </button>)}
        {chips.length > 0 && <button type="button" onClick={clearFilters} className={`${buttonLink} cursor-pointer px-1`}>Quitar todos</button>}
      </div>

      {error && <div role="alert" className={`${noticeError} mb-4`}>{error} <button type="button" onClick={reload} className={`${buttonLink} cursor-pointer text-danger`}>Reintentar consulta</button></div>}
      {loading && !becas.length ? (
        <div className="space-y-3">
          {Array.from({ length: 5 }).map((_, i) => <div key={i} className="h-16 animate-pulse rounded-2xl bg-surface-muted motion-reduce:animate-none" />)}
        </div>
      ) : becas.length === 0 ? !error && (
        <div className={`${panel} px-6 py-10 text-center`}>
          <p className="font-semibold text-ink-deep">{filtered ? 'No hay becas con esta búsqueda' : 'No hay becas registradas'}</p>
          {filtered && <button type="button" onClick={clearFilters} className={`${buttonSecondary} mt-4`}>Quitar búsqueda y filtros</button>}
        </div>
      ) : (
        <div aria-busy={loading} className={`transition-opacity duration-150 ${loading ? 'opacity-60' : ''}`}>
          {isWide ? <div className={`${panel} relative overflow-x-auto`}>
            <table className="w-full table-fixed text-sm">
              <thead>
                <tr className="border-b border-hairline text-left">
                  <th scope="col" className={th}>Beca</th>
                  <th scope="col" className={`${th} w-60 lg:w-80`}>Estado</th>
                  <th scope="col" className={`${th} w-36 lg:w-44`}>Explorador</th>
                  <th scope="col" className="w-36"><span className="sr-only">Acciones</span></th>
                </tr>
              </thead>
              <tbody className="divide-y divide-hairline">
                {becas.map(beca => <tr key={beca.idBeca} className="transition-colors hover:bg-canvas-soft">
                  <td className="px-5 py-3.5">{nombre(beca)}</td>
                  <td className="px-5 py-3.5"><Estado beca={beca} /></td>
                  <td className="px-5 py-3.5"><Publicacion beca={beca} /></td>
                  <td className="px-3"><div className="flex justify-end">{actions(beca)}</div></td>
                </tr>)}
              </tbody>
            </table>
          </div> : <ul className="space-y-3">
            {becas.map(beca => <li key={beca.idBeca} className={`${panel} p-4 text-sm`}>
              {nombre(beca)}
              <div className="mt-3"><Estado beca={beca} /></div>
              <div className="mt-3 flex items-center justify-between gap-2">
                <Publicacion beca={beca} /><div className="-mr-3">{actions(beca)}</div>
              </div>
            </li>)}
          </ul>}
          <p className="mt-4 px-1 text-xs leading-relaxed text-body">Una beca activa con plazo vigente se publica sola en el explorador. Las demás se ven solo si están en la lista del catálogo público.</p>
        </div>
      )}

      {totalPages > 0 && <Pagination page={state.page} totalPages={totalPages} totalElements={totalElements} pageSize={state.size} pageSizes={PAGE_SIZES}
        sizeLabel="Becas por página" onPage={changePage} onPageSize={size => setState(current => ({ ...current, size, page: Math.floor(current.page * current.size / size) }))} />}

      {showForm && <BecaForm onClose={() => setShowForm(false)} onSave={handleFormSave} editId={editId} initialData={editData} />}

      {toDelete && (
        <AdminDialog title="¿Eliminar esta beca?" busy={deleting} onClose={() => setToDelete(null)}>
          <p className="text-sm leading-relaxed text-body">Vas a eliminar «{toDelete.nombre}». Esta acción no se puede deshacer.</p>
          {deleteError && <p role="alert" className={`${noticeError} mt-3`}>{deleteError}</p>}
          <div className="mt-5 flex justify-end gap-2">
            <button type="button" disabled={deleting} onClick={() => setToDelete(null)} className={buttonSecondary}>Cancelar</button>
            <button type="button" disabled={deleting} onClick={handleDelete} className={buttonDanger}>{deleting ? 'Eliminando…' : 'Eliminar'}</button>
          </div>
        </AdminDialog>
      )}

      {showImport && (
        <AdminDialog title="Importar becas desde CSV" busy={importLoading} onClose={() => setShowImport(false)}>
            {importResult ? (
              <div className="space-y-3">
                <dl className="divide-y divide-hairline text-sm">
                  {([['Creadas', importResult.creadas], ['Actualizadas', importResult.actualizadas], ['Existentes conservadas', importResult.omitidas ?? 0], ['Errores', importResult.errores]] as const).map(([label, value]) =>
                    <div key={label} className="flex justify-between py-2.5"><dt className="text-body">{label}</dt><dd className={`font-semibold tabular ${label === 'Errores' && value > 0 ? 'text-danger' : ''}`}>{value}</dd></div>)}
                </dl>
                {importResult.mensajesError && importResult.mensajesError.length > 0 && (
                  <div className={`${noticeError} max-h-32 overflow-y-auto`}>
                    {importResult.mensajesError.map((msg, i) => (
                      <p key={i} className="text-xs">{msg}</p>
                    ))}
                  </div>
                )}
                <button onClick={() => { setShowImport(false); setState(current => ({ ...current, page: 0 })); reload(); }}
                  className={`${buttonPrimary} w-full`}>
                  Cerrar
                </button>
              </div>
            ) : (
              <>
                <p className="mb-4 text-sm leading-relaxed text-body">
                  Selecciona un archivo CSV con las becas a importar. El sistema detectará duplicados y los actualizará automáticamente.
                </p>
                <input aria-label="Archivo CSV de becas" disabled={importLoading} type="file" accept=".csv" ref={fileInputRef}
                  onChange={e => setImportFile(e.target.files?.[0] || null)}
                  className={`w-full cursor-pointer rounded-lg text-sm text-body file:mr-4 file:min-h-11 file:cursor-pointer file:rounded-lg file:border-0 file:bg-primary-wash file:px-4 file:font-medium file:text-primary ${focusRing}`} />
                <div className="mt-5 flex justify-end gap-2">
                  <button disabled={importLoading} onClick={() => setShowImport(false)}
                    className={buttonSecondary}>Cancelar</button>
                  <button
                    disabled={!importFile || importLoading}
                    onClick={async () => {
                      if (!importFile) return;
                      setImportLoading(true);
                      try {
                        const { data } = await adminService.importCsv(importFile);
                        setImportResult(data.data);
                      } catch (e) {
                        console.error(e);
                        const err = e as { response?: { data?: { message?: string; data?: { mensajesError?: string[] } } } };
                        const message = err?.response?.data?.data?.mensajesError?.[0]
                                     || err?.response?.data?.message
                                     || 'Error al importar el archivo';
                        setImportResult({ creadas: 0, actualizadas: 0, errores: 1, mensajesError: [message] });
                      }
                      finally { setImportLoading(false); }
                    }}
                    className={buttonPrimary}>
                    {importLoading ? 'Importando…' : 'Importar'}
                  </button>
                </div>
              </>
            )}
        </AdminDialog>
      )}
      </div>
    </>
  );
}
