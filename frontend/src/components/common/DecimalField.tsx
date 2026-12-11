import { useState } from 'react';
import { normalizeDecimalInput } from '../../utils/numbers';
import { fieldHelp, fieldInput, fieldLabel } from '../ui/styles';

/**
 * Campo numérico con estado propio: lo escrito no depende de quien lo guarda (así no se pierden letras
 * ni la coma). Acepta «5,5» y entrega «5.5».
 */
export default function DecimalField({ id, label, help, value, placeholder, onCommit, maxLength = 5 }: {
  id: string; label: string; help?: string; value: string; placeholder: string; onCommit: (v: string) => void; maxLength?: number;
}) {
  const [text, setText] = useState(value);
  return <div>
    <label htmlFor={id} className={fieldLabel}>{label}</label>
    <input id={id} type="text" inputMode="decimal" autoComplete="off" spellCheck={false} maxLength={maxLength} value={text}
      onChange={event => { setText(event.target.value); onCommit(normalizeDecimalInput(event.target.value)); }}
      placeholder={placeholder} aria-describedby={help ? `${id}-help` : undefined} className={fieldInput} />
    {help && <p id={`${id}-help`} className={fieldHelp}>{help}</p>}
  </div>;
}
