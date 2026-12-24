import AdminDialog from './AdminDialog';
import { buttonLink, buttonPrimary, buttonSecondary, fieldInput, fieldLabel, iconButton, noticeError } from '../ui/styles';
import { useState, useEffect } from 'react';
import type { TipoBeca, Institucion, Region, Cobertura } from '../../types';
import CoberturaFields from './CoberturaFields';
import { coverageError } from './coverageValidation';
import { authFormError } from '../../utils/authFormError';
import { adminService } from '../../services/adminService';
import { Plus, Trash2 } from 'lucide-react';

interface BecaFormProps {
  onClose: () => void;
  onSave: () => void;
  editId?: number | null;
  initialData?: Record<string, unknown> | null;
}

export default function BecaForm({ onClose, onSave, editId, initialData }: BecaFormProps) {
  const [tiposBeca, setTiposBeca] = useState<TipoBeca[]>([]);
  const [instituciones, setInstituciones] = useState<Institucion[]>([]);
  const [regiones, setRegiones] = useState<Region[]>([]);
  const [loading, setLoading] = useState(false);
  const [error, setError] = useState('');

  const d = initialData ?? {};
  const [catalogLoading, setCatalogLoading] = useState(true);
  const [catalogVersion, setCatalogVersion] = useState(0);

  const [nombre, setNombre] = useState(() => String(d.nombre ?? ''));
  const [descripcionCorta, setDescripcionCorta] = useState(() => String(d.descripcionCorta ?? ''));
  const [descripcionLarga, setDescripcionLarga] = useState(() => String(d.descripcionLarga ?? ''));
  const [montoCobertura, setMontoCobertura] = useState(() => String(d.montoCobertura ?? ''));
  const [cobertura, setCobertura] = useState<Cobertura>(() => (d.cobertura as Cobertura | undefined) ?? { tipo: 'DESCONOCIDA' });
  const [idTipoBeca, setIdTipoBeca] = useState(() => String(d.idTipoBeca ?? ''));
  const [idInstitucion, setIdInstitucion] = useState(() => String(d.idInstitucion ?? ''));
  const [fechaInicio, setFechaInicio] = useState(() => String(d.fechaInicioPostulacion ?? ''));
  const [fechaCierre, setFechaCierre] = useState(() => String(d.fechaCierrePostulacion ?? ''));
  const [urlOficial, setUrlOficial] = useState(() => String(d.urlOficial ?? ''));
  const [estadoActiva, setEstadoActiva] = useState(d.estadoActiva !== false);
  const [regionesIds, setRegionesIds] = useState<number[]>(() => (d.regionesIds as number[]) ?? []);
  const [rshMaximo, setRshMaximo] = useState(() => String(d.rshMaximoPorcentaje ?? ''));
  const [nemMinimo, setNemMinimo] = useState(() => String(d.nemMinimo ?? ''));
  const [paesMinimo, setPaesMinimo] = useState(() => String(d.paesMinimo ?? ''));
  const [esPrimerAnio, setEsPrimerAnio] = useState(Boolean(d.esParaPrimerAnio));
  const [esCursoSuperior, setEsCursoSuperior] = useState(Boolean(d.esParaCursoSuperior));
  const [documentos, setDocumentos] = useState<{ nombreDocumento: string; esObligatorio: boolean }[]>(() => (d.documentosRequeridos as { nombreDocumento: string; esObligatorio: boolean }[]) ?? []);

  useEffect(() => {
    let active = true;
    Promise.all([adminService.getTiposBeca(), adminService.getInstituciones(), adminService.getRegiones()])
      .then(([tipos, instituciones, regiones]) => {
        if (!active) return;
        setTiposBeca(tipos.data.data);
        setInstituciones(instituciones.data.data);
        setRegiones(regiones.data.data);
      })
      .catch(() => { if (active) setError('No se pudieron cargar los catálogos. Reintenta antes de guardar.'); })
      .finally(() => { if (active) setCatalogLoading(false); });
    return () => { active = false; };
  }, [catalogVersion]);

  const toggleRegion = (id: number) => {
    setRegionesIds(prev => prev.includes(id) ? prev.filter(r => r !== id) : [...prev, id]);
  };

  const addDocumento = () => setDocumentos([...documentos, { nombreDocumento: '', esObligatorio: true }]);

  const removeDocumento = (i: number) => setDocumentos(documentos.filter((_, idx) => idx !== i));

  const updateDocumento = (i: number, field: string, value: string | boolean) => {
    const updated = [...documentos];
    updated[i] = { ...updated[i], [field]: value };
    setDocumentos(updated);
  };

  const handleSubmit = async (e: React.FormEvent) => {
    e.preventDefault();
    if (loading || catalogLoading || !tiposBeca.length || !instituciones.length) return;
    setError('');
    const invalidCoverage = coverageError(cobertura);
    if (invalidCoverage) { setError(invalidCoverage); return; }
    if (!nombre.trim() || documentos.some(doc => !doc.nombreDocumento.trim())) {
      setError('Completa el nombre de la beca y de cada documento.');
      return;
    }
    if (fechaInicio && fechaCierre && fechaInicio > fechaCierre) {
      setError('La fecha de cierre debe ser igual o posterior al inicio.');
      return;
    }
    if (urlOficial && !/^https?:\/\//i.test(urlOficial)) {
      setError('La URL oficial debe comenzar con https:// o http://.');
      return;
    }
    setLoading(true);

    const payload: Record<string, unknown> = {
      nombre: nombre.trim(),
      descripcionCorta: descripcionCorta || null,
      descripcionLarga: descripcionLarga || null,
      montoCobertura: montoCobertura || null,
      cobertura,
      idTipoBeca: Number(idTipoBeca),
      idInstitucion: Number(idInstitucion),
      fechaInicioPostulacion: fechaInicio || null,
      fechaCierrePostulacion: fechaCierre || null,
      version: d.version,
      urlOficial: urlOficial || null,
      estadoActiva,
      regionesIds,
      rshMaximoPorcentaje: rshMaximo ? Number(rshMaximo) : null,
      nemMinimo: nemMinimo ? Number(nemMinimo) : null,
      paesMinimo: paesMinimo ? Number(paesMinimo) : null,
      esParaPrimerAnio: esPrimerAnio,
      esParaCursoSuperior: esCursoSuperior,
      documentosRequeridos: documentos.map(doc => ({ nombreDocumento: doc.nombreDocumento.trim(), esObligatorio: doc.esObligatorio })),
    };

    try {
      if (editId) await adminService.updateBeca(editId, payload);
      else await adminService.createBeca(payload);
      onSave();
    } catch (err: unknown) {
      setError(authFormError(err, 'Error al guardar la beca. Conservamos tus cambios para reintentar.'));
    } finally {
      setLoading(false);
    }
  };

  return (
    <AdminDialog title={editId ? 'Editar beca' : 'Nueva beca'} busy={loading} onClose={onClose} wide>
        {error && <div role="alert" className={`${noticeError} mb-4`}>{error}</div>}

        {!catalogLoading && (!tiposBeca.length || !instituciones.length) && <button type="button" onClick={() => { setCatalogLoading(true); setError(''); setCatalogVersion(v => v + 1); }} className={buttonLink}>Reintentar catálogos</button>}
        {catalogLoading && <p role="status" className="mb-4 text-sm text-body">Cargando catálogos…</p>}
        <form onSubmit={handleSubmit}>
          <fieldset disabled={loading} className="space-y-4 min-w-0">
          <div className="grid grid-cols-1 sm:grid-cols-2 gap-4">
            <div className="sm:col-span-2">
              <label htmlFor="beca-field-1" className={fieldLabel}>Nombre *</label>
              <input id="beca-field-1" required value={nombre} onChange={e => setNombre(e.target.value)} className={fieldInput} />
            </div>
            <div>
              <label htmlFor="beca-field-2" className={fieldLabel}>Tipo de beca *</label>
              <select id="beca-field-2" required value={idTipoBeca} onChange={e => setIdTipoBeca(e.target.value)} className={fieldInput}>
                <option value="">Seleccionar</option>
                {tiposBeca.map(t => <option key={t.idTipoBeca} value={t.idTipoBeca}>{t.nombre}</option>)}
              </select>
            </div>
            <div>
              <label htmlFor="beca-field-3" className={fieldLabel}>Institución *</label>
              <select id="beca-field-3" required value={idInstitucion} onChange={e => setIdInstitucion(e.target.value)} className={fieldInput}>
                <option value="">Seleccionar</option>
                {instituciones.map(i => <option key={i.idInstitucion} value={i.idInstitucion}>{i.nombre}</option>)}
              </select>
            </div>
            <div>
              <label htmlFor="beca-field-4" className={fieldLabel}>Monto de cobertura</label>
              <input id="beca-field-4" value={montoCobertura} onChange={e => setMontoCobertura(e.target.value)} placeholder="Ej: $600.000 anual" className={fieldInput} />
            </div>
            <div>
              <label htmlFor="beca-field-5" className={fieldLabel}>URL oficial</label>
              <input id="beca-field-5" type="url" value={urlOficial} onChange={e => setUrlOficial(e.target.value)} placeholder="https://…" className={fieldInput} />
            </div>
            <div>
              <label htmlFor="beca-field-6" className={fieldLabel}>Inicio de postulación</label>
              <input id="beca-field-6" type="date" value={fechaInicio} onChange={e => setFechaInicio(e.target.value)} className={fieldInput} />
            </div>
            <div>
              <label htmlFor="beca-field-7" className={fieldLabel}>Cierre de postulación</label>
              <input id="beca-field-7" type="date" aria-describedby="closing-date-help" value={fechaCierre} onChange={e => setFechaCierre(e.target.value)} className={fieldInput} />
            </div>
            <p id="closing-date-help" className="sm:col-span-2 text-sm text-body">Si el cierre no está confirmado, déjalo vacío. La beca no aparecerá en la búsqueda vigente.</p>
            <div className="sm:col-span-2">
              <label htmlFor="beca-field-8" className={fieldLabel}>Descripción corta</label>
              <textarea id="beca-field-8" value={descripcionCorta} onChange={e => setDescripcionCorta(e.target.value)} rows={2} className={fieldInput} />
            </div>
            <div className="sm:col-span-2">
              <label htmlFor="beca-field-9" className={fieldLabel}>Descripción larga</label>
              <textarea id="beca-field-9" value={descripcionLarga} onChange={e => setDescripcionLarga(e.target.value)} rows={3} className={fieldInput} />
            </div>
            <div className="sm:col-span-2">
              <label className="flex items-center gap-2 cursor-pointer">
                <input type="checkbox" checked={estadoActiva} onChange={e => setEstadoActiva(e.target.checked)} className="w-4 h-4" />
                <span className="text-sm text-ink-deep">Beca activa</span>
              </label>
            </div>
          </div>

          <CoberturaFields value={cobertura} onChange={setCobertura} />

          <div className="border-t border-hairline pt-4">
            <h3 className="text-sm font-semibold text-ink-deep mb-2">Requisitos del perfil</h3>
            <div className="grid grid-cols-1 gap-3 sm:grid-cols-3">
              <div>
                <label htmlFor="beca-field-10" className={fieldLabel}>RSH máximo (%)</label>
                <input id="beca-field-10" type="number" min="0" max="100" value={rshMaximo} onChange={e => setRshMaximo(e.target.value)} className={fieldInput} />
              </div>
              <div>
                <label htmlFor="beca-field-11" className={fieldLabel}>NEM mínimo</label>
                <input id="beca-field-11" type="number" min="1" max="7" step="0.01" value={nemMinimo} onChange={e => setNemMinimo(e.target.value)} className={fieldInput} />
              </div>
              <div>
                <label htmlFor="beca-field-12" className={fieldLabel}>PAES mínimo</label>
                <input id="beca-field-12" type="number" min="0" max="1000" value={paesMinimo} onChange={e => setPaesMinimo(e.target.value)} className={fieldInput} />
              </div>
              <div className="flex flex-wrap gap-4 sm:col-span-3">
                <label className="flex items-center gap-2 cursor-pointer">
                  <input type="checkbox" checked={esPrimerAnio} onChange={e => setEsPrimerAnio(e.target.checked)} className="w-4 h-4" />
                  <span className="text-xs text-ink-deep">Para primer año</span>
                </label>
                <label className="flex items-center gap-2 cursor-pointer">
                  <input type="checkbox" checked={esCursoSuperior} onChange={e => setEsCursoSuperior(e.target.checked)} className="w-4 h-4" />
                  <span className="text-xs text-ink-deep">Para curso superior</span>
                </label>
              </div>
            </div>
          </div>

          <div className="border-t border-hairline pt-4">
            <h3 className="text-sm font-semibold text-ink-deep mb-2">Regiones</h3>
            <p className="text-xs text-body mb-2">Sin regiones seleccionadas: cobertura nacional.</p>
            <div className="flex flex-wrap gap-2">
              {regiones.map(r => (
                <button
                  key={r.idRegion}
                  type="button"
                  aria-pressed={regionesIds.includes(r.idRegion)} onClick={() => toggleRegion(r.idRegion)}
                  className={`min-h-9 px-3 text-sm rounded-full border transition-colors cursor-pointer focus-visible:outline-2 focus-visible:outline-offset-2 focus-visible:outline-primary-mid ${regionesIds.includes(r.idRegion) ? 'bg-primary-wash border-primary text-primary' : 'bg-white border-hairline-strong text-body hover:border-primary/40'}`}
                >
                  {r.nombre}
                </button>
              ))}
            </div>
          </div>

          <div className="border-t border-hairline pt-4">
            <div className="flex items-center justify-between mb-2">
              <h3 className="text-sm font-semibold text-ink-deep">Documentos requeridos</h3>
              <button type="button" onClick={addDocumento} className={`${buttonLink} cursor-pointer`}>
                <Plus className="w-3 h-3" /> Agregar
              </button>
            </div>
            {documentos.map((doc, i) => (
              <div key={i} className="flex items-center gap-2 mb-2">
                <input
                  required aria-label={`Nombre del documento ${i + 1}`} value={doc.nombreDocumento}
                  onChange={e => updateDocumento(i, 'nombreDocumento', e.target.value)}
                  placeholder="Nombre del documento"
                  className={`${fieldInput} min-w-0 flex-1`}
                />
                <label className="flex items-center gap-1 text-xs text-body shrink-0 cursor-pointer">
                  <input type="checkbox" checked={doc.esObligatorio} onChange={e => updateDocumento(i, 'esObligatorio', e.target.checked)} className="w-3.5 h-3.5" />
                  Obligatorio
                </label>
                <button type="button" aria-label={`Eliminar documento ${i + 1}`} onClick={() => removeDocumento(i)} className={`${iconButton} shrink-0 hover:bg-danger-wash hover:text-danger`}>
                  <Trash2 className="w-4 h-4" />
                </button>
              </div>
            ))}
          </div>

          <div className="flex justify-end gap-3 border-t border-hairline pt-4">
            <button type="button" disabled={loading} onClick={onClose} className={buttonSecondary}>Cancelar</button>
            <button type="submit" disabled={loading || catalogLoading || !tiposBeca.length || !instituciones.length} className={buttonPrimary}>
              {loading ? 'Guardando…' : editId ? 'Actualizar' : 'Crear beca'}
            </button>
          </div>
          </fieldset>
        </form>
    </AdminDialog>
  );
}
