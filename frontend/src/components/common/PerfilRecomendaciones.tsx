import { useEffect, useRef, useState, type FormEvent } from 'react';
import { Link } from 'react-router-dom';
import { UserRound } from 'lucide-react';
import { perfilService } from '../../services/perfilService';
import type { PerfilEstudiante } from '../../types';
import DecimalField from './DecimalField';
import { buttonLink, buttonPrimary, card, noticeError } from '../ui/styles';

/**
 * RSH y NEM viven en el perfil y solo se usan para recomendar. Este panel los muestra junto a las
 * recomendaciones y permite corregirlos sin salir de la página.
 */
export default function PerfilRecomendaciones({ onSaved }: { onSaved: () => void }) {
  const [perfil, setPerfil] = useState<PerfilEstudiante | null>(null);
  const [loading, setLoading] = useState(true);
  const [rsh, setRsh] = useState('');
  const [nem, setNem] = useState('');
  const [saving, setSaving] = useState(false);
  const [error, setError] = useState('');
  const [saved, setSaved] = useState(false);
  const [version, setVersion] = useState(0);
  const pending = useRef(false);

  useEffect(() => {
    let active = true;
    perfilService.getPerfil()
      .then(({ data }) => {
        if (!active) return;
        setPerfil(data.data);
        setRsh(data.data?.rshPorcentaje?.toString() ?? '');
        setNem(data.data?.nemPromedio?.toString() ?? '');
        setVersion(value => value + 1);
      })
      .catch(() => { if (active) setError('No pudimos cargar tu perfil.'); })
      .finally(() => { if (active) setLoading(false); });
    return () => { active = false; };
  }, []);

  const submit = async (event: FormEvent) => {
    event.preventDefault();
    if (pending.current) return;
    setError(''); setSaved(false);
    const rshValue = rsh.trim() === '' ? null : Number(rsh);
    const nemValue = nem.trim() === '' ? null : Number(nem);
    if (rshValue !== null && (!Number.isInteger(rshValue) || rshValue < 0 || rshValue > 100)) { setError('El RSH debe ser un porcentaje entero entre 0 y 100.'); return; }
    if (nemValue !== null && (!Number.isFinite(nemValue) || nemValue < 1 || nemValue > 7 || Math.abs(nemValue * 10 - Math.round(nemValue * 10)) > 0.000001)) { setError('El NEM debe estar entre 1 y 7, con un decimal como máximo.'); return; }
    pending.current = true; setSaving(true);
    try {
      const { data } = await perfilService.savePerfil({
        rshPorcentaje: rshValue, nemPromedio: nemValue,
        idRegion: perfil?.region?.idRegion ?? null, idInstitucion: perfil?.institucion?.idInstitucion ?? null,
        carreraInteres: perfil?.carreraInteres ?? null, esPrimerAnio: perfil?.esPrimerAnio ?? false, esCursoSuperior: perfil?.esCursoSuperior ?? false,
      });
      setPerfil(data.data);
      setSaved(true);
      onSaved();
    } catch {
      setError('No pudimos guardar tus datos. Inténtalo nuevamente.');
    } finally { pending.current = false; setSaving(false); }
  };

  return <div className={`${card} p-5`}>
    <h2 className="mb-1 flex items-center gap-2 text-base font-semibold text-primary"><UserRound className="size-4" />Tu perfil</h2>
    <p className="mb-4 text-xs leading-relaxed text-body">Con estos datos ordenamos tus recomendaciones. Las becas que no publican un límite siguen apareciendo.</p>
    {loading ? <p role="status" className="text-sm text-body">Cargando tu perfil…</p> : <form onSubmit={submit} aria-busy={saving} className="space-y-4">
      <fieldset disabled={saving} className="grid grid-cols-2 gap-3 lg:grid-cols-1">
        <DecimalField key={`rsh-${version}`} id="reco-rsh" label="RSH (%)" value={rsh} placeholder="Ej.: 60" maxLength={3} onCommit={setRsh} />
        <DecimalField key={`nem-${version}`} id="reco-nem" label="Promedio NEM" value={nem.replace('.', ',')} placeholder="Ej.: 5,5" maxLength={4} onCommit={setNem} />
      </fieldset>
      {(perfil?.region || perfil?.institucion) && <dl className="space-y-1 text-xs text-body">
        {perfil?.institucion && <div><dt className="inline font-medium text-ink-deep">Institución: </dt><dd className="inline">{perfil.institucion.nombre}</dd></div>}
        {perfil?.region && <div><dt className="inline font-medium text-ink-deep">Región: </dt><dd className="inline">{perfil.region.nombre}</dd></div>}
      </dl>}
      {error && <p role="alert" className={noticeError}>{error}</p>}
      {saved && <p role="status" className="text-sm text-open">Perfil guardado. Recomendaciones actualizadas.</p>}
      <button type="submit" className={`${buttonPrimary} w-full`}>{saving ? 'Guardando…' : 'Guardar y actualizar'}</button>
      <Link to="/perfil" className={`${buttonLink} w-full justify-center`}>Editar perfil completo</Link>
    </form>}
  </div>;
}
