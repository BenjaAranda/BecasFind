import { useState, useEffect, useMemo, useRef, type FormEvent } from 'react';
import { Link } from 'react-router-dom';
import { perfilService } from '../services/perfilService';
import { catalogoService } from '../services/becaService';
import { adminService } from '../services/adminService';
import type { Region, Institucion } from '../types';
import PublicNavbar, { MAIN_ID } from '../components/layout/PublicNavbar';
import { usePageTitle } from '../hooks/usePageTitle';
import { normalizeDecimalInput } from '../utils/numbers';
import { buttonLink, buttonPrimary, eyebrow, fieldInput, fieldHelp, fieldLabel, noticeError } from '../components/ui/styles';
import { Save, ArrowRight } from 'lucide-react';
import { agruparInstitucionesEducacion, resolverInstitucionGuardada } from '../utils/instituciones';

const initial = { rsh: '', nem: '', region: '', institution: '', career: '', firstYear: false, upperYear: false };
const inputClass = `${fieldInput} min-h-12`;

export default function ProfilePage() {
  usePageTitle('Mi perfil');
  const [form, setForm] = useState(initial);
  const [regions, setRegions] = useState<Region[]>([]);
  const [institutions, setInstitutions] = useState<Institucion[]>([]);
  const [loading, setLoading] = useState(true);
  const [loadError, setLoadError] = useState('');
  const [retry, setRetry] = useState(0);
  const [saving, setSaving] = useState(false);
  const pending = useRef(false);
  const [success, setSuccess] = useState('');
  const [error, setError] = useState('');
  const [institucionDescartada, setInstitucionDescartada] = useState('');
  const gruposInstituciones = useMemo(() => agruparInstitucionesEducacion(institutions), [institutions]);

  useEffect(() => {
    let active = true;
    Promise.all([catalogoService.getRegiones(), adminService.getInstituciones(), perfilService.getPerfil()])
      .then(([regionResponse, institutionResponse, profileResponse]) => {
        if (!active) return;
        setRegions(regionResponse.data.data);
        setInstitutions(institutionResponse.data.data);
        const p = profileResponse.data.data;
        const todas = institutionResponse.data.data;
        const guardada = p?.institucion?.idInstitucion?.toString() ?? '';
        const institucion = resolverInstitucionGuardada(guardada, todas, agruparInstitucionesEducacion(todas));
        setInstitucionDescartada(institucion === null ? p?.institucion?.nombre ?? '' : '');
        setForm(p ? { rsh: p.rshPorcentaje?.toString() ?? '', nem: p.nemPromedio?.toString().replace('.', ',') ?? '',
          region: p.region?.idRegion?.toString() ?? '', institution: institucion ?? '',
          career: p.carreraInteres ?? '', firstYear: !!p.esPrimerAnio, upperYear: !!p.esCursoSuperior } : initial);
        setLoadError('');
      }).catch(() => { if (active) setLoadError('No pudimos cargar tu perfil y sus opciones. Reintenta antes de editar para conservar tus datos.'); })
      .finally(() => { if (active) setLoading(false); });
    return () => { active = false; };
  }, [retry]);

  const change = <K extends keyof typeof initial>(key: K, value: typeof initial[K]) => {
    setForm(previous => ({ ...previous, [key]: value }));
    setSuccess('');
    setError('');
  };
  const handleSubmit = async (event: FormEvent) => {
    event.preventDefault();
    if (pending.current || loading || loadError) return;
    setError(''); setSuccess('');
    const rshText = form.rsh.trim();
    const nemText = normalizeDecimalInput(form.nem);
    const rsh = rshText === '' ? null : Number(rshText);
    const nem = nemText === '' ? null : Number(nemText);
    if (rsh !== null && (!Number.isInteger(rsh) || rsh < 0 || rsh > 100)) { setError('El RSH debe ser un porcentaje entero entre 0 y 100.'); return; }
    if (nem !== null && (!Number.isFinite(nem) || nem < 1 || nem > 7 || Math.abs(nem * 10 - Math.round(nem * 10)) > 0.000001)) { setError('El NEM debe estar entre 1 y 7, con un máximo de un decimal.'); return; }
    if (form.career.trim().length > 255) { setError('La carrera debe tener como máximo 255 caracteres.'); return; }
    pending.current = true; setSaving(true);
    try {
      await perfilService.savePerfil({ rshPorcentaje: rsh, nemPromedio: nem,
        idRegion: form.region ? Number(form.region) : null, idInstitucion: form.institution ? Number(form.institution) : null,
        carreraInteres: form.career.trim() || null, esPrimerAnio: form.firstYear, esCursoSuperior: form.upperYear });
      setSuccess('Perfil guardado exitosamente');
    } catch (err: unknown) {
      const response = err as { response?: { data?: { message?: string } } };
      setError(response.response?.data?.message || 'No pudimos guardar tu perfil. Tus cambios siguen aquí; inténtalo nuevamente.');
    } finally { pending.current = false; setSaving(false); }
  };

  return <div className="min-h-screen bg-canvas-soft text-ink-deep">
    <PublicNavbar />
    <main id={MAIN_ID} tabIndex={-1} className="mx-auto max-w-3xl px-5 py-10 outline-none sm:px-8">
      <Link to="/explorar" className={buttonLink}>Volver al buscador</Link>
      <p className={`${eyebrow} mt-6 mb-2`}>Tu punto de partida</p>
      <h1 className="mb-3 text-3xl font-semibold tracking-tight text-primary sm:text-4xl">Mi perfil académico</h1>
      <p className="mb-8 leading-relaxed text-body">Las recomendaciones usan tu RSH, promedio NEM, región e institución. Los campos son opcionales; dejar uno vacío omite ese criterio. Si una beca no publica límite de RSH o NEM, igual aparece para que revises sus requisitos.</p>
      {loading ? <p role="status">Cargando tu perfil…</p> : loadError ? <div role="alert" className={noticeError}><p>{loadError}</p><button type="button" onClick={() => { setLoading(true); setRetry(value => value + 1); }} className={`${buttonLink} mt-1 text-danger`}>Reintentar</button></div> : <>
        {success && <p role="status" className="mb-5 rounded-sm border-l-2 border-open bg-open-wash p-4 text-sm text-open">{success}</p>}
        {error && <p role="alert" className={`${noticeError} mb-5`}>{error}</p>}
        <form onSubmit={handleSubmit} aria-busy={saving} className="rounded-xl border border-black/[0.06] bg-white shadow-[0_1px_2px_rgba(15,23,42,0.04),0_4px_16px_rgba(15,23,42,0.04)] p-5 sm:p-8">
          <fieldset disabled={saving} className="space-y-6 disabled:opacity-70">
            <legend className="mb-5 text-xl font-semibold text-primary">Datos para recomendar</legend>
            <div className="grid sm:grid-cols-2 gap-5">
              <div><label htmlFor="profile-rsh" className={fieldLabel}>RSH (%)</label><input id="profile-rsh" type="text" inputMode="numeric" autoComplete="off" maxLength={3} value={form.rsh} onChange={e => change('rsh', e.target.value)} className={inputClass} placeholder="Ej: 60" aria-describedby="rsh-help" /><p id="rsh-help" className={fieldHelp}>Porcentaje de tu Registro Social de Hogares.</p></div>
              <div><label htmlFor="profile-nem" className={fieldLabel}>NEM promedio</label><input id="profile-nem" type="text" inputMode="decimal" autoComplete="off" maxLength={4} value={form.nem} onChange={e => change('nem', e.target.value)} className={inputClass} placeholder="Ej: 5,5" aria-describedby="nem-help" /><p id="nem-help" className={fieldHelp}>Promedio de enseñanza media. Escríbelo con coma o punto y un decimal, p. ej. 5,5.</p></div>
              <div className="sm:col-span-2"><label htmlFor="profile-region" className={fieldLabel}>Región</label><select id="profile-region" value={form.region} onChange={e => change('region', e.target.value)} className={inputClass}><option value="">Sin especificar</option>{regions.map(r => <option key={r.idRegion} value={r.idRegion}>{r.nombre}</option>)}</select></div>
            </div>
            <div className="border-t border-hairline pt-6"><h2 className="mb-2 text-xl font-semibold text-primary">Tu información académica</h2><p className="text-sm text-body mb-5">Te recomendamos primero las becas de tu institución y dejamos fuera las becas internas de otras casas de estudio.</p>
              <div className="space-y-5"><div><label htmlFor="profile-institution" className={fieldLabel}>Institución donde estudias</label><select id="profile-institution" value={form.institution} onChange={e => { setInstitucionDescartada(''); change('institution', e.target.value); }} className={inputClass} aria-describedby="institution-help"><option value="">Sin especificar</option>{gruposInstituciones.map(g => <optgroup key={g.tipo} label={g.tipo}>{g.instituciones.map(i => <option key={i.idInstitucion} value={i.idInstitucion}>{i.nombre}</option>)}</optgroup>)}</select><p id="institution-help" className={fieldHelp}>Universidades, institutos profesionales y centros de formación técnica.</p>{institucionDescartada && <p role="status" className="text-xs text-red-800 mt-2">Tenías guardada «{institucionDescartada}», que no es una casa de estudios. Elige dónde estudias y guarda tu perfil.</p>}</div>
              {/* Carrera y año de estudio quedan ocultos hasta que las fichas tengan esos datos; los valores guardados se conservan al guardar. */}
              </div>
            </div>
            <button type="submit" className={`${buttonPrimary} min-h-12`}><Save size={18} aria-hidden="true" />{saving ? 'Guardando…' : 'Guardar perfil'}</button>
          </fieldset>
        </form>
        <Link to="/explorar?mode=recomendar" className={`${buttonLink} mt-6`}>Ver recomendaciones con mi perfil guardado <ArrowRight size={18} aria-hidden="true" /></Link>
      </>}
      <p className="mt-5 text-sm text-body">Una coincidencia no garantiza elegibilidad ni adjudicación. Consulta siempre los requisitos oficiales.</p>
    </main>
  </div>;
}
