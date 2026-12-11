import { useState, useEffect, useRef } from 'react';
import { Link } from 'react-router-dom';
import { Bookmark } from 'lucide-react';
import { favoritoService } from '../services/favoritoService';
import type { BecaSummary } from '../types';
import BecaCard from '../components/common/BecaCard';
import PublicNavbar, { MAIN_ID } from '../components/layout/PublicNavbar';
import { usePageTitle } from '../hooks/usePageTitle';
import { buttonLink, buttonPrimary, eyebrow, noticeError } from '../components/ui/styles';

interface Removed { beca: BecaSummary; index: number }

export default function FavoritosPage() {
  usePageTitle('Mis favoritos');
  const [becas, setBecas] = useState<BecaSummary[]>([]);
  const [loading, setLoading] = useState(true);
  const [loadError, setLoadError] = useState('');
  const [writeError, setWriteError] = useState('');
  const [status, setStatus] = useState('');
  const [removed, setRemoved] = useState<Removed | null>(null);
  const [retry, setRetry] = useState(0);
  const inFlight = useRef(new Set<string>());
  const [pending, setPending] = useState<Set<string>>(new Set());

  useEffect(() => {
    let active = true;
    const controller = new AbortController();
    favoritoService.listar(controller.signal)
      .then(({ data }) => { if (active) { setBecas(data.data); setLoadError(''); } })
      .catch(() => { if (active) setLoadError('No pudimos cargar tus favoritas. Revisa tu conexión e inténtalo nuevamente.'); })
      .finally(() => { if (active) setLoading(false); });
    return () => { active = false; controller.abort(); };
  }, [retry]);

  const track = (id: string, on: boolean) => {
    if (on) inFlight.current.add(id); else inFlight.current.delete(id);
    setPending(new Set(inFlight.current));
  };

  const remove = async (id: string) => {
    if (inFlight.current.has(id)) return;
    track(id, true); setWriteError(''); setStatus(''); setRemoved(null);
    try {
      await favoritoService.eliminar(id);
      const index = becas.findIndex(b => b.idBeca === id);
      const beca = becas[index];
      setBecas(previous => previous.filter(b => b.idBeca !== id));
      setStatus(beca ? `Beca quitada de favoritos: ${beca.nombre}.` : 'Beca quitada de favoritos.');
      if (beca) setRemoved({ beca, index });
    } catch { setWriteError('No pudimos quitar la beca de favoritos. Sigue guardada; puedes volver a intentarlo.'); }
    finally { track(id, false); }
  };

  const undo = async () => {
    if (!removed || inFlight.current.has(removed.beca.idBeca)) return;
    const { beca, index } = removed;
    track(beca.idBeca, true); setWriteError('');
    try {
      await favoritoService.guardar(beca.idBeca);
      setBecas(previous => previous.some(b => b.idBeca === beca.idBeca) ? previous : [...previous.slice(0, index), beca, ...previous.slice(index)]);
      setRemoved(null);
      setStatus(`Volvimos a guardar ${beca.nombre}.`);
    } catch { setWriteError('No pudimos volver a guardarla. Puedes buscarla en el buscador y guardarla de nuevo.'); }
    finally { track(beca.idBeca, false); }
  };

  return <div className="min-h-screen bg-canvas-soft text-ink-deep">
    <PublicNavbar />
    <main id={MAIN_ID} tabIndex={-1} className="mx-auto max-w-6xl px-5 py-10 outline-none sm:px-8">
      <Link to="/explorar" className={buttonLink}>Volver al buscador</Link>
      <p className={`${eyebrow} mt-6 mb-2`}>Tu selección de oportunidades</p>
      <h1 className="mb-3 text-3xl font-semibold tracking-tight text-primary sm:text-4xl">Mis favoritos</h1>
      <p className="mb-8 max-w-xl leading-relaxed text-body">Vuelve a las becas que te interesan y compara sus condiciones. Guardarlas no realiza una postulación; revisa sus plazos y requisitos oficiales.</p>
      {status && <div role="status" className="mb-5 flex flex-wrap items-center gap-x-4 gap-y-1 rounded-sm border-l-2 border-primary bg-primary-wash px-4 py-2 text-sm text-primary">
        <span>{status}</span>
        {removed && <button type="button" onClick={undo} disabled={pending.has(removed.beca.idBeca)} className={buttonLink}>Deshacer</button>}
      </div>}
      {writeError && <p role="alert" className={`${noticeError} mb-5`}>{writeError}</p>}
      {loading ? <p role="status" className="text-body">Cargando tus favoritas…</p>
        : loadError ? <div role="alert" className={noticeError}><p>{loadError}</p><button type="button" onClick={() => { setLoading(true); setRetry(value => value + 1); }} className={`${buttonLink} mt-1 text-danger`}>Reintentar</button></div>
        : becas.length ? <>
          <p className="mb-4 text-sm text-body tabular">{becas.length} beca{becas.length === 1 ? '' : 's'} guardada{becas.length === 1 ? '' : 's'}</p>
          <ul className="grid gap-4 md:grid-cols-2 lg:grid-cols-3">{becas.map(b => <li key={b.idBeca}><BecaCard beca={b} href={`/becas/${b.idBeca}`} isFavorito onToggleFavorito={remove} favoritoPending={pending.has(b.idBeca)} /></li>)}</ul>
        </> : <div className="rounded-xl border border-black/[0.06] bg-white shadow-[0_1px_2px_rgba(15,23,42,0.04),0_4px_16px_rgba(15,23,42,0.04)] p-8 text-center sm:p-12">
          <Bookmark size={32} aria-hidden="true" className="mx-auto mb-5 text-secondary" />
          <h2 className="mb-2 text-xl font-semibold text-primary">No tienes becas guardadas</h2>
          <p className="mb-5 text-sm text-body">Usa el botón de favoritos en las tarjetas para reunir tus opciones aquí.</p>
          <Link to="/explorar" className={buttonPrimary}>Explorar becas disponibles</Link>
        </div>}
    </main>
  </div>;
}
