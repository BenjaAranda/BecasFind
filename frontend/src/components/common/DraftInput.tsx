import { useState, type InputHTMLAttributes } from 'react';

type DraftInputProps = Omit<InputHTMLAttributes<HTMLInputElement>, 'value' | 'onChange'> & {
  value: string;
  onValueChange: (value: string) => void;
};

/**
 * Campo que conserva lo escrito mientras tiene el foco. El valor real vive en la URL y se actualiza
 * de forma asíncrona; si el campo dependiera solo de ella, una tecla muerta (´ + i = «í») podía
 * perderse al volver a pintarse con el valor anterior.
 */
export default function DraftInput({ value, onValueChange, onFocus, onBlur, ...props }: DraftInputProps) {
  const [draft, setDraft] = useState(value);
  const [focused, setFocused] = useState(false);
  return (
    <input
      {...props}
      value={focused ? draft : value}
      onFocus={event => { setDraft(value); setFocused(true); onFocus?.(event); }}
      onBlur={event => { setFocused(false); onBlur?.(event); }}
      onChange={event => { setDraft(event.target.value); onValueChange(event.target.value); }}
    />
  );
}
