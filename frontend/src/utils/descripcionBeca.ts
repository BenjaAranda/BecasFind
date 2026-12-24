// Ordena la descripción larga de una beca en secciones legibles.
// El catálogo guarda la descripción como texto con encabezados en mayúsculas
// («BENEFICIO:», «REQUISITOS PRINCIPALES:», «DOCUMENTOS REQUERIDOS:», «LÍMITES:»).
// Cualquier otro rótulo es una nota interna del catálogo y no se muestra.

type SeccionClave = 'beneficio' | 'requisitos' | 'documentos' | 'restricciones';

export interface DocumentoTexto { nombre: string; obligatorio: boolean | null }

export interface DescripcionOrdenada {
  beneficio: string | null;
  requisitos: string[];
  documentos: DocumentoTexto[];
  restricciones: string[];
  /** false si el texto no trae ningún encabezado reconocible: se muestra tal cual. */
  estructurada: boolean;
}

// Una línea que empieza con un rótulo en mayúsculas seguido de dos puntos,
// o un título suelto con fecha (p. ej. «ACLARACIÓN DOCUMENTAL · 03/11/2026»).
const ENCABEZADO = /^([A-ZÁÉÍÓÚÑÜ][A-ZÁÉÍÓÚÑÜ0-9 /·.,-]*[A-ZÁÉÍÓÚÑÜ0-9])(\s*\([^)]*\))?\s*:\s*(.*)$/;
const LINEA_TITULO = /^[A-ZÁÉÍÓÚÑÜ][A-ZÁÉÍÓÚÑÜ ]{3,}\s*·.*$/;
const TRAZABILIDAD = /TRAZABILIDAD EDITORIAL:/i;

function clasificar(rotulo: string): SeccionClave | null {
  const r = rotulo.toUpperCase();
  if (r === 'BENEFICIO') return 'beneficio';
  if (r === 'REQUISITOS PRINCIPALES' || r === 'REQUISITOS') return 'requisitos';
  if (r === 'DOCUMENTOS REQUERIDOS') return 'documentos';
  if (r === 'LÍMITES') return 'restricciones';
  return null;
}

// Notas editoriales del equipo de catálogo que no le sirven a quien postula.
const NOTA_INTERNA = /sobrescritura|sin activaci[oó]n|no activar|se conservan? (los )?originales|no (se )?certific|no transferir|no trasladar|no confundir|exhaustivos? no certificad/i;

const capitalizar = (s: string) => s.charAt(0).toUpperCase() + s.slice(1);
const limpiar = (s: string) => s.replace(/\s+/g, ' ').replace(/^[\s;,.·-]+|[\s;,]+$/g, '').trim();

/** Separa un texto en puntos por «;» y por fin de oración. */
export function dividirEnPuntos(texto: string): string[] {
  return texto
    .split(/;\s*|\n+|(?<=[A-Za-zÁÉÍÓÚÑáéíóúñ0-9)%])\.\s+(?=[A-ZÁÉÍÓÚÑ¿])/)
    .map(limpiar)
    .filter(Boolean)
    .map(p => capitalizar(p.replace(/\.$/, '')));
}

function leerDocumentos(texto: string): DocumentoTexto[] {
  const plano = texto.trim();
  if (!plano || /^no (se )?especificad/i.test(plano)) return [];
  if (/\[(OBLIGATORIO|OPCIONAL)\]/i.test(plano)) {
    return plano.split(/(?=\[(?:OBLIGATORIO|OPCIONAL)\])/i).flatMap(parte => {
      const marca = parte.match(/^\[(OBLIGATORIO|OPCIONAL)\]/i);
      const obligatorio = marca ? marca[1].toUpperCase() === 'OBLIGATORIO' : null;
      return dividirEnPuntos(parte.replace(/^\[(OBLIGATORIO|OPCIONAL)\]/i, '')).map(nombre => ({ nombre, obligatorio }));
    });
  }
  return dividirEnPuntos(plano).map(nombre => ({ nombre, obligatorio: null }));
}

export function ordenarDescripcion(texto: string | null | undefined): DescripcionOrdenada {
  const resultado: DescripcionOrdenada = { beneficio: null, requisitos: [], documentos: [], restricciones: [], estructurada: false };
  if (!texto) return resultado;

  const bloques: { rotulo: string; lineas: string[] }[] = [];
  for (const linea of texto.split(TRAZABILIDAD)[0].replace(/\r/g, '').split('\n')) {
    const limpia = linea.trim();
    const m = limpia.match(ENCABEZADO);
    if (m) bloques.push({ rotulo: m[1].trim(), lineas: m[3] ? [m[3]] : [] });
    else if (LINEA_TITULO.test(limpia)) bloques.push({ rotulo: limpia, lineas: [] });
    else bloques.at(-1)?.lineas.push(limpia);
  }
  resultado.estructurada = bloques.length > 0;

  const vistos = new Set<SeccionClave>();
  for (const bloque of bloques) {
    const clave = clasificar(bloque.rotulo);
    // Una sección repetida es una versión anterior de la ficha: vale la primera.
    if (!clave || vistos.has(clave)) continue;
    vistos.add(clave);
    const cuerpo = bloque.lineas.join('\n').trim();
    if (clave === 'beneficio') resultado.beneficio = cuerpo ? capitalizar(limpiar(cuerpo)) : null;
    else if (clave === 'requisitos') resultado.requisitos = dividirEnPuntos(cuerpo);
    else if (clave === 'documentos') resultado.documentos = leerDocumentos(cuerpo);
    else resultado.restricciones = dividirEnPuntos(cuerpo).filter(p => !NOTA_INTERNA.test(p));
  }
  return resultado;
}
