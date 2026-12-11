import { useState } from 'react';
import type { SearchFilterOptions } from '../../services/becaService';
import { normalizeDecimalInput } from '../../utils/numbers';
import { buttonPrimary, buttonSecondary, fieldHelp, fieldInput, fieldLabel } from '../ui/styles';

interface SearchFiltersProps {
  options?: SearchFilterOptions;
  catalogError?: string;
  rsh: string;
  nem: string;
  regionId: string;
  idTipoBeca: string;
  idInstitucion: string;
  idTipoInstitucion: string;
  onRshChange: (v: string) => void;
  onNemChange: (v: string) => void;
  onRegionChange: (v: string) => void;
  onTipoBecaChange: (v: string) => void;
  onInstitucionChange: (v: string) => void;
  onTipoInstitucionChange: (v: string) => void;
  onSearch: () => void;
  onReset: () => void;
  /** Cerrar el panel en pantallas pequeñas después de aplicar. */
  onDone?: () => void;
}

/**
 * Campo de texto con estado propio: lo escrito no depende del ciclo de la URL (así no se pierden letras
 * como la «í»). El padre lo vuelve a montar con otra `key` cuando la URL cambia desde fuera.
 */
function DecimalField({ id, label, help, value, placeholder, onCommit }: {
  id: string; label: string; help: string; value: string; placeholder: string; onCommit: (v: string) => void;
}) {
  const [text, setText] = useState(value);
  return <div>
    <label htmlFor={id} className={fieldLabel}>{label}</label>
    <input id={id} type="text" inputMode="decimal" autoComplete="off" spellCheck={false} maxLength={5} value={text}
      onChange={event => { setText(event.target.value); onCommit(normalizeDecimalInput(event.target.value)); }}
      placeholder={placeholder} aria-describedby={`${id}-help`} className={fieldInput} />
    <p id={`${id}-help`} className={fieldHelp}>{help}</p>
  </div>;
}

export default function SearchFilters({
  options, catalogError, rsh, nem, regionId, idTipoBeca, idInstitucion, idTipoInstitucion,
  onRshChange, onNemChange, onRegionChange, onTipoBecaChange, onInstitucionChange, onTipoInstitucionChange,
  onSearch, onReset, onDone,
}: SearchFiltersProps) {
  const select = (id: string, label: string, value: string, onChange: (v: string) => void, all: string, items?: { id: number; nombre: string }[], rename?: (n: string) => string) =>
    <div>
      <label htmlFor={id} className={fieldLabel}>{label}</label>
      <select id={id} value={value} onChange={e => onChange(e.target.value)} className={`${fieldInput} pr-8`}>
        <option value="">{all}</option>
        {items?.map(item => <option key={item.id} value={item.id}>{rename ? rename(item.nombre) : item.nombre}</option>)}
      </select>
    </div>;

  return (
    <form aria-label="Filtros de búsqueda" className="space-y-5" onSubmit={event => { event.preventDefault(); onSearch(); onDone?.(); }}>
      {catalogError && <p role="alert" className="text-sm text-danger">{catalogError}</p>}
      <fieldset className="space-y-4">
        <legend className="mb-3 text-sm font-semibold text-primary">Tu situación</legend>
        <DecimalField id="search-rsh" label="RSH (%)" value={rsh} placeholder="Ej.: 60" onCommit={onRshChange}
          help="Muestra becas que aceptan tu porcentaje o que no publican un tope." />
        <DecimalField id="search-nem" label="Tu promedio NEM" value={nem} placeholder="Ej.: 5,5" onCommit={onNemChange}
          help="Muestra becas cuyo mínimo cumples o que no publican un mínimo." />
      </fieldset>
      <fieldset className="space-y-4 border-t border-hairline pt-5">
        <legend className="sr-only">Beca e institución</legend>
        {select('search-region', 'Región', regionId, onRegionChange, 'Todas', options?.regiones)}
        {select('search-type', 'Tipo de beca', idTipoBeca, onTipoBecaChange, 'Todos', options?.tiposBeca)}
        {select('search-institution', 'Institución', idInstitucion, onInstitucionChange, 'Todas', options?.instituciones)}
        {select('search-category', 'Categoría', idTipoInstitucion, onTipoInstitucionChange, 'Todas', options?.categorias, n => n === 'Municipal' ? 'Municipalidades' : n)}
      </fieldset>
      <div className="flex flex-col gap-2 border-t border-hairline pt-5">
        <button type="submit" className={buttonPrimary}>Aplicar filtros</button>
        <button type="button" onClick={onReset} className={buttonSecondary}>Reiniciar filtros</button>
      </div>
    </form>
  );
}
