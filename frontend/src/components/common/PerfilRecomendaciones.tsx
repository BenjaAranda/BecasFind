import { useEffect, useState } from 'react';
import { Link } from 'react-router-dom';
import { Sparkles, UserRound } from 'lucide-react';
import { perfilService } from '../../services/perfilService';
import type { PerfilEstudiante } from '../../types';
import { buttonPrimary, buttonSecondary, card, noticeError } from '../ui/styles';

const tieneDatos = (perfil: PerfilEstudiante | null) => !!perfil
  && (perfil.rshPorcentaje != null || perfil.nemPromedio != null || !!perfil.region || !!perfil.institucion);

/**
 * Cabecera de Recomendadas. Sin filtros: si el estudiante no tiene perfil lo invita a crearlo;
 * si lo tiene, resume los datos con que se ordenan las recomendaciones y enlaza a editarlos.
 */
export default function PerfilRecomendaciones() {
  const [perfil, setPerfil] = useState<PerfilEstudiante | null>(null);
  const [loading, setLoading] = useState(true);
  const [error, setError] = useState(false);

  useEffect(() => {
    let active = true;
    perfilService.getPerfil()
      .then(({ data }) => { if (active) setPerfil(data.data); })
      .catch(() => { if (active) setError(true); })
      .finally(() => { if (active) setLoading(false); });
    return () => { active = false; };
  }, []);

  if (loading) return <div role="status" className={`${card} p-5 text-sm text-body`}>Cargando tu perfil…</div>;
  if (error) return <p role="alert" className={noticeError}>No pudimos cargar tu perfil. Las recomendaciones pueden ser menos precisas.</p>;

  if (!tieneDatos(perfil)) return <section aria-labelledby="crear-perfil-titulo"
    className="flex flex-col gap-4 rounded-xl border border-primary-tint bg-primary-wash p-5 sm:flex-row sm:items-center sm:justify-between sm:p-6">
    <div className="flex gap-3">
      <span aria-hidden="true" className="flex size-10 shrink-0 items-center justify-center rounded-full bg-white text-primary"><Sparkles className="size-5" /></span>
      <div>
        <h2 id="crear-perfil-titulo" className="text-lg font-semibold text-primary">Crea tu perfil para recibir recomendaciones</h2>
        <p className="mt-1 text-sm text-body">Con tu RSH, tu promedio NEM, tu región y tu institución te mostramos primero las becas que te calzan.</p>
      </div>
    </div>
    <Link to="/perfil" className={`${buttonPrimary} shrink-0`}><UserRound className="size-4" />Crear mi perfil</Link>
  </section>;

  const datos: [string, string][] = [];
  if (perfil!.rshPorcentaje != null) datos.push(['RSH', `${perfil!.rshPorcentaje}%`]);
  if (perfil!.nemPromedio != null) datos.push(['NEM', perfil!.nemPromedio.toString().replace('.', ',')]);
  if (perfil!.region) datos.push(['Región', perfil!.region.nombre]);
  if (perfil!.institucion) datos.push(['Institución', perfil!.institucion.nombre]);

  return <section aria-labelledby="perfil-reco-titulo" className={`${card} flex flex-col gap-4 p-5 sm:flex-row sm:items-center sm:justify-between`}>
    <div className="min-w-0">
      <h2 id="perfil-reco-titulo" className="flex items-center gap-2 text-base font-semibold text-primary"><UserRound className="size-4" />Recomendadas según tu perfil</h2>
      <dl className="mt-2 flex flex-wrap gap-x-5 gap-y-1 text-sm text-body">
        {datos.map(([label, value]) => <div key={label} className="min-w-0"><dt className="inline font-medium text-ink-deep">{label}: </dt><dd className="inline break-words">{value}</dd></div>)}
      </dl>
    </div>
    <Link to="/perfil" className={`${buttonSecondary} shrink-0`}>Editar mi perfil</Link>
  </section>;
}
