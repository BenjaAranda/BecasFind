// Ordena la descripción larga de una beca en secciones legibles.
// El catálogo guarda la descripción como texto con encabezados en mayúsculas
// («BENEFICIO:», «REQUISITOS PRINCIPALES:», «DOCUMENTOS REQUERIDOS:», …) y, en
// muchas fichas, notas de revisión documental encima de los antecedentes.

export type SeccionClave = 'beneficio' | 'requisitos' | 'documentos' | 'restricciones' | 'calendario' | 'revision';

export interface DocumentoTexto { nombre: string; obligatorio: boolean | null }

export interface DescripcionOrdenada {
  beneficio: string | null;
  requisitos: string[];
  documentos: DocumentoTexto[];
  /** true cuando la ficha dice expresamente que no se especifican documentos. */
  documentosSinDetalle: boolean;
  restricciones: string[];
  calendario: string[];
  /** Notas de la revisión documental (dictámenes, alcance, fuentes), en el orden original. */
  revision: { titulo: string; texto: string }[];
  /** false si el texto no trae ningún encabezado reconocible: se muestra tal cual. */
  estructurada: boolean;
}

// Una línea que empieza con un rótulo en mayúsculas seguido de dos puntos,
// o una línea completa en mayúsculas (p. ej. «ACLARACIÓN DOCUMENTAL · 03/11/2026»).
const ENCABEZADO = /^([A-ZÁÉÍÓÚÑÜ][A-ZÁÉÍÓÚÑÜ0-9 /·.,-]*[A-ZÁÉÍÓÚÑÜ0-9])(\s*\([^)]*\))?\s*:\s*(.*)$/;
const LINEA_TITULO = /^[A-ZÁÉÍÓÚÑÜ][A-ZÁÉÍÓÚÑÜ ]{3,}(?:\s*·.*)?$/;

function clasificar(rotulo: string): SeccionClave {
  const r = rotulo.toUpperCase();
  if (r === 'BENEFICIO') return 'beneficio';
  if (r === 'REQUISITOS PRINCIPALES' || r === 'REQUISITOS') return 'requisitos';
  if (r === 'DOCUMENTOS REQUERIDOS') return 'documentos';
  if (r === 'CALENDARIO VERIFICADO' || r === 'LÍMITES DEL CALENDARIO') return 'calendario';
  if (r === 'LÍMITES') return 'restricciones';
  return 'revision';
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

function leerDocumentos(texto: string): { documentos: DocumentoTexto[]; sinDetalle: boolean } {
  const plano = texto.trim();
  if (!plano || /^no (se )?especificad/i.test(plano)) return { documentos: [], sinDetalle: true };
  if (/\[(OBLIGATORIO|OPCIONAL)\]/i.test(plano)) {
    const documentos = plano.split(/(?=\[(?:OBLIGATORIO|OPCIONAL)\])/i)
      .map(parte => {
        const marca = parte.match(/^\[(OBLIGATORIO|OPCIONAL)\]/i);
        const obligatorio = marca ? marca[1].toUpperCase() === 'OBLIGATORIO' : null;
        return dividirEnPuntos(parte.replace(/^\[(OBLIGATORIO|OPCIONAL)\]/i, '')).map(nombre => ({ nombre, obligatorio }));
      })
      .flat();
    return { documentos, sinDetalle: false };
  }
  return { documentos: dividirEnPuntos(plano).map(nombre => ({ nombre, obligatorio: null })), sinDetalle: false };
}

export function ordenarDescripcion(texto: string | null | undefined): DescripcionOrdenada {
  const resultado: DescripcionOrdenada = {
    beneficio: null, requisitos: [], documentos: [], documentosSinDetalle: false,
    restricciones: [], calendario: [], revision: [], estructurada: false,
  };
  if (!texto) return resultado;

  const bloques: { rotulo: string; lineas: string[] }[] = [];
  let actual: { rotulo: string; lineas: string[] } | null = null;
  for (const linea of texto.replace(/\r/g, '').split('\n')) {
    const limpia = linea.trim();
    const m = limpia.match(ENCABEZADO);
    if (m) {
      actual = { rotulo: m[1].trim(), lineas: m[3] ? [m[3]] : [] };
      bloques.push(actual);
    } else if (limpia && LINEA_TITULO.test(limpia)) {
      actual = { rotulo: limpia, lineas: [] };
      bloques.push(actual);
    } else if (actual) {
      actual.lineas.push(limpia);
    } else if (limpia) {
      actual = { rotulo: '', lineas: [limpia] };
      bloques.push(actual);
    }
  }

  const vistos = new Set<SeccionClave>();
  for (const bloque of bloques) {
    const clave = bloque.rotulo ? clasificar(bloque.rotulo) : 'revision';
    const cuerpo = bloque.lineas.join('\n').trim();
    // La primera aparición es la más reciente: las siguientes quedan en «antecedentes conservados».
    if (clave !== 'revision' && clave !== 'calendario' && vistos.has(clave)) {
      if (cuerpo) resultado.revision.push({ titulo: capitalizar(bloque.rotulo.toLowerCase()), texto: cuerpo });
      continue;
    }
    vistos.add(clave);
    if (clave !== 'revision') resultado.estructurada = true;
    switch (clave) {
      case 'beneficio': resultado.beneficio = cuerpo ? capitalizar(limpiar(cuerpo)) : null; break;
      case 'requisitos': resultado.requisitos = dividirEnPuntos(cuerpo); break;
      case 'restricciones': resultado.restricciones = dividirEnPuntos(cuerpo).filter(p => !NOTA_INTERNA.test(p)); break;
      case 'calendario': resultado.calendario.push(...dividirEnPuntos(cuerpo)); break;
      case 'documentos': {
        const { documentos, sinDetalle } = leerDocumentos(cuerpo);
        resultado.documentos = documentos;
        resultado.documentosSinDetalle = sinDetalle;
        break;
      }
      default:
        if (cuerpo || bloque.rotulo) resultado.revision.push({ titulo: bloque.rotulo ? capitalizar(bloque.rotulo.toLowerCase()) : 'Nota', texto: cuerpo });
    }
  }
  return resultado;
}
