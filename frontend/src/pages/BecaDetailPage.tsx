import { useState, useEffect, useCallback, type ReactNode } from 'react';
import { useParams, useNavigate, useSearchParams } from 'react-router-dom';
import { ArrowLeft, Bookmark, ExternalLink, FileCheck, ListChecks } from 'lucide-react';
import EstadoPostulacion from '../components/common/EstadoPostulacion';
import { estadoPostulacion } from '../utils/estadoPostulacion';
import PublicNavbar, { MAIN_ID } from '../components/layout/PublicNavbar';
import { becaService } from '../services/becaService';
import { favoritoService } from '../services/favoritoService';
import { useAuth } from '../context/useAuth';
import type { BecaDetail } from '../types';
import { formatCalendarDate } from '../utils/dates';
import { formatNem } from '../utils/numbers';
import { usePageTitle } from '../hooks/usePageTitle';
import { buttonLink, buttonPrimary, buttonSecondary, card, focusRing, noticeError, noticeInfo } from '../components/ui/styles';

const UUID = /^[0-9a-f]{8}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{12}$/i;

function Fact({ label, children }: { label: string; children: ReactNode }) {
  return <div className="min-w-0">
    <dt className="text-xs font-medium text-body">{label}</dt>
    <dd className="mt-0.5 break-words text-sm font-semibold text-ink-deep">{children}</dd>
  </div>;
}

function Section({ title, icon, children }: { title: string; icon?: ReactNode; children: ReactNode }) {
  return <section className={`${card} p-5 sm:p-6`}>
    <h2 className="mb-4 flex items-center gap-2 text-lg font-semibold text-primary">{icon}{title}</h2>
    {children}
  </section>;
}

function DocumentItem({ nombre, obligatorio }: { nombre: string; obligatorio: boolean }) {
  return <li className="flex flex-wrap items-baseline gap-x-2 gap-y-0.5 border-b border-hairline py-2.5 text-sm text-ink-deep last:border-0">
    <span aria-hidden="true" className={`size-1.5 shrink-0 translate-y-[-2px] rounded-full ${obligatorio ? 'bg-danger' : 'bg-pending'}`} />
    {nombre}
    <span className={`text-xs font-medium ${obligatorio ? 'text-danger' : 'text-pending'}`}>({obligatorio ? 'Obligatorio' : 'Opcional'})</span>
  </li>;
}

function LoadingSkeleton() {
  return <div className="min-h-screen bg-canvas-soft">
    <PublicNavbar />
    <main id={MAIN_ID} tabIndex={-1} className="mx-auto max-w-5xl px-4 py-8 outline-none sm:px-6">
      <p role="status" className="sr-only">Cargando la beca…</p>
      <div aria-hidden="true" className="animate-pulse motion-reduce:animate-none">
        <div className="mb-6 h-5 w-20 rounded-lg bg-surface-muted" />
        <div className={`${card} p-6`}>
          <div className="mb-4 h-5 w-40 rounded-lg bg-surface-muted" />
          <div className="mb-3 h-9 w-3/4 rounded-lg bg-surface-muted" />
          <div className="mb-6 h-4 w-1/2 rounded-lg bg-surface-muted" />
          <div className="grid grid-cols-2 gap-4 sm:grid-cols-4">{[0, 1, 2, 3].map(i => <div key={i} className="h-10 rounded-lg bg-surface-muted" />)}</div>
        </div>
      </div>
    </main>
  </div>;
}

export default function BecaDetailPage() {
  const { id } = useParams<{ id: string }>();
  const navigate = useNavigate();
  const [params] = useSearchParams();
  const { isAuthenticated } = useAuth();
  const catalogo = params.get('catalogo') !== '0';
  const [beca, setBeca] = useState<BecaDetail | null>(null);
  const [loading, setLoading] = useState(true);
  const [error, setError] = useState('');
  const [retry, setRetry] = useState(0);
  const [favorito, setFavorito] = useState(false);
  const [favoritoPending, setFavoritoPending] = useState(false);
  const [favoritoError, setFavoritoError] = useState('');
  usePageTitle(beca?.nombre ?? (loading ? null : 'Beca no disponible'));

  useEffect(() => {
    let active = true;
    const controller = new AbortController();
    const request = id && UUID.test(id)
      ? (catalogo ? becaService.detalleCatalogo(id, controller.signal) : becaService.findById(id, controller.signal))
      : Promise.reject(new Error('Identificador inválido'));
    request.then(({ data }) => { if (active) { setBeca(data.data); setError(''); } })
      .catch(() => { if (active) { setBeca(null); setError('No pudimos abrir esta beca. El enlace puede no estar disponible o hubo un problema de conexión.'); } })
      .finally(() => { if (active) setLoading(false); });
    return () => { active = false; controller.abort(); };
  }, [id, retry, catalogo]);

  useEffect(() => {
    if (!isAuthenticated || !id || !UUID.test(id)) return;
    let active = true;
    favoritoService.check(id)
      .then(({ data }) => { if (active) setFavorito(!!data.data?.favorito); })
      .catch(() => { /* La ficha sigue disponible aunque no sepamos si está guardada. */ });
    return () => { active = false; };
  }, [id, isAuthenticated]);

  const goBack = useCallback(() => {
    if (window.history.state?.idx > 0) navigate(-1);
    else navigate('/explorar');
  }, [navigate]);

  const toggleFavorito = async () => {
    if (!beca || favoritoPending) return;
    if (!isAuthenticated) { navigate('/login'); return; }
    const was = favorito;
    setFavoritoPending(true); setFavoritoError(''); setFavorito(!was);
    try {
      if (was) await favoritoService.eliminar(beca.idBeca);
      else await favoritoService.guardar(beca.idBeca);
    } catch {
      setFavorito(was);
      setFavoritoError('No pudimos actualizar tus favoritos. Inténtalo nuevamente.');
    } finally { setFavoritoPending(false); }
  };

  if (loading) return <LoadingSkeleton />;

  if (!beca) return <div className="min-h-screen bg-canvas-soft">
    <PublicNavbar />
    <main id={MAIN_ID} tabIndex={-1} className="mx-auto max-w-2xl px-6 py-16 outline-none">
      <h1 className="mb-4 text-3xl font-semibold tracking-tight text-primary">No pudimos abrir esta beca</h1>
      <p role="alert" className="mb-6 text-body">{error}</p>
      <div className="flex flex-wrap gap-3">
        <button type="button" onClick={() => { setLoading(true); setRetry(value => value + 1); }} className={buttonPrimary}>Reintentar</button>
        <button type="button" onClick={() => navigate('/explorar')} className={buttonSecondary}>Volver al buscador</button>
      </div>
    </main>
  </div>;

  const estado = estadoPostulacion(beca);
  const ultimoProceso = estado === 'CONVOCATORIA_ANUAL';
  const requisitos = beca.requisitoPerfil;
  const documentosEnTexto = beca.documentosRequeridos.length === 0 && beca.descripcionLarga && /\[(OBLIGATORIO|OPCIONAL)\]/i.test(beca.descripcionLarga)
    ? (beca.descripcionLarga.match(/\[(OBLIGATORIO|OPCIONAL)\]\s*([^;[\r\n]+)/gi) ?? []).map(item => ({
      obligatorio: item.toUpperCase().includes('OBLIGATORIO'),
      nombre: item.replace(/\[(OBLIGATORIO|OPCIONAL)\]\s*/i, '').trim(),
    }))
    : [];
  const nivel = requisitos ? [requisitos.esParaPrimerAnio && 'Primer año', requisitos.esParaCursoSuperior && 'Curso superior'].filter(Boolean).join(' / ') || 'Sin restricción' : '';

  return (
    <div className="min-h-screen bg-canvas-soft">
      <PublicNavbar />
      <main id={MAIN_ID} tabIndex={-1} className="mx-auto max-w-5xl px-4 py-6 outline-none sm:px-6 sm:py-8">
        <button type="button" onClick={goBack} className={`${buttonLink} -ml-1 mb-4 px-1`}><ArrowLeft size={16} aria-hidden="true" />Volver</button>

        <header className={`${card} p-5 sm:p-7`}>
          <div className="mb-3 flex flex-wrap items-center gap-x-3 gap-y-1">
            <EstadoPostulacion beca={beca} />
            {beca.tipoBeca?.nombre && <span className="text-xs font-medium text-secondary">{beca.tipoBeca.nombre}</span>}
          </div>
          <h1 className="break-words text-2xl font-semibold leading-tight tracking-tight text-primary sm:text-4xl">{beca.nombre}</h1>
          {beca.descripcionCorta && <p className="mt-3 max-w-3xl leading-relaxed text-body">{beca.descripcionCorta}</p>}

          <div className="mt-5 flex flex-wrap items-center gap-3">
            {beca.urlOficial && <a href={beca.urlOficial} target="_blank" rel="noopener noreferrer" className={buttonPrimary}>
              Ver convocatoria oficial<ExternalLink size={16} aria-hidden="true" /><span className="sr-only"> (se abre en otra pestaña)</span>
            </a>}
            {isAuthenticated && <button type="button" onClick={toggleFavorito} disabled={favoritoPending} aria-pressed={favorito} className={buttonSecondary}>
              <Bookmark size={16} aria-hidden="true" fill={favorito ? 'currentColor' : 'none'} />{favorito ? 'Guardada en favoritos' : 'Guardar en favoritos'}
            </button>}
          </div>
          {favoritoError && <p role="alert" className={`${noticeError} mt-4`}>{favoritoError}</p>}

          {ultimoProceso && <p role="note" className={`${noticeInfo} mt-5`}>Esta beca se convoca todos los años, pero solo se postula en ciertos plazos del año.{beca.periodoPostulacion ? ` ${beca.periodoPostulacion}` : ''} Confirma el plazo del próximo proceso en la fuente oficial.</p>}
          {estado !== 'ABIERTA' && !ultimoProceso && <p role="note" className={`${noticeInfo} mt-5`}>Esta ficha conserva la información documentada del programa. No acredita una postulación abierta hoy. Revisa el año, los requisitos y los plazos en la fuente oficial.</p>}

          <dl className="mt-6 grid grid-cols-2 gap-x-6 gap-y-4 border-t border-hairline pt-5 sm:grid-cols-[repeat(auto-fit,minmax(10rem,1fr))]">
            <Fact label="Institución">{beca.institucion?.nombre || 'Sin información'}</Fact>
            <Fact label="Monto">{beca.montoCobertura || 'No publicado'}</Fact>
            {beca.regiones.length > 0 && <Fact label={beca.regiones.length === 1 ? 'Región' : 'Regiones'}>{beca.regiones.map(r => r.nombre).join(', ')}</Fact>}
            {beca.fechaInicioPostulacion && <Fact label={ultimoProceso ? 'Inicio último proceso' : 'Inicio postulación'}><span className="tabular">{formatCalendarDate(beca.fechaInicioPostulacion)}</span></Fact>}
            <Fact label={ultimoProceso ? 'Cierre último proceso' : 'Cierre postulación'}><span className="tabular">{formatCalendarDate(beca.fechaCierrePostulacion)}</span></Fact>
          </dl>
        </header>

        <div className="mt-5 grid items-start gap-5 lg:grid-cols-[minmax(0,1fr)_20rem]">
          <div className="grid gap-5">
            {beca.descripcionLarga && <Section title="Descripción completa">
              <p className="whitespace-pre-line break-words leading-relaxed text-body">{beca.descripcionLarga}</p>
            </Section>}
            {beca.documentosRequeridos.length > 0 ? <Section title="Documentos requeridos" icon={<FileCheck size={18} aria-hidden="true" />}>
              <ul>{beca.documentosRequeridos.map(doc => <DocumentItem key={doc.idDocumento} nombre={doc.nombreDocumento} obligatorio={doc.esObligatorio} />)}</ul>
            </Section> : documentosEnTexto.length > 0 ? <Section title="Documentos requeridos" icon={<FileCheck size={18} aria-hidden="true" />}>
              <ul>{documentosEnTexto.map((doc, i) => <DocumentItem key={i} nombre={doc.nombre} obligatorio={doc.obligatorio} />)}</ul>
            </Section> : null}
          </div>

          {requisitos && <Section title="Requisitos del perfil" icon={<ListChecks size={18} aria-hidden="true" />}>
            <dl className="grid grid-cols-2 gap-3 lg:grid-cols-1">
              {requisitos.rshMaximoPorcentaje != null && <div className="rounded-lg bg-canvas-soft p-3"><dt className="text-xs font-medium text-body">RSH máximo</dt><dd className="text-lg font-semibold text-ink-deep tabular">{requisitos.rshMaximoPorcentaje}%</dd></div>}
              {requisitos.nemMinimo != null && <div className="rounded-lg bg-canvas-soft p-3"><dt className="text-xs font-medium text-body">NEM mínimo</dt><dd className="text-lg font-semibold text-ink-deep tabular">{formatNem(requisitos.nemMinimo)}</dd></div>}
              {requisitos.paesMinimo != null && <div className="rounded-lg bg-canvas-soft p-3"><dt className="text-xs font-medium text-body">PAES mínimo</dt><dd className="text-lg font-semibold text-ink-deep tabular">{requisitos.paesMinimo}</dd></div>}
              <div className="rounded-lg bg-canvas-soft p-3"><dt className="text-xs font-medium text-body">Nivel</dt><dd className="text-sm font-semibold text-ink-deep">{nivel}</dd></div>
            </dl>
            <p className="mt-4 text-xs leading-relaxed text-body">Cumplir estos datos no garantiza la beca. La institución confirma los requisitos en su convocatoria.</p>
          </Section>}
        </div>

        {beca.urlOficial && <p className="mt-6 text-sm text-body">¿Todo claro? <a href={beca.urlOficial} target="_blank" rel="noopener noreferrer" className={`font-medium text-primary underline underline-offset-4 ${focusRing}`}>Revisa las bases en el sitio oficial<span className="sr-only"> (se abre en otra pestaña)</span></a>.</p>}
      </main>
    </div>
  );
}
