const decimal = new Intl.NumberFormat('es-CL', { minimumFractionDigits: 1, maximumFractionDigits: 1 });
const integer = new Intl.NumberFormat('es-CL', { maximumFractionDigits: 0 });

/** NEM con un decimal y coma chilena: 5 → «5,0». */
export function formatNem(value: number) {
  return decimal.format(value);
}

export function formatCount(value: number) {
  return integer.format(value);
}

/**
 * Acepta lo que escribe un estudiante en Chile («5,5», « 5.5 ») y lo deja como «5.5».
 * Devuelve el texto tal cual si no es un número, para que la validación lo informe.
 */
export function normalizeDecimalInput(value: string) {
  return value.trim().replace(',', '.');
}
