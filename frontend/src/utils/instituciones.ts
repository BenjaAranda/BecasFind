import type { Institucion } from '../types';

/** Tipos de institución donde una persona puede estudiar, en el orden en que se muestran. */
export const TIPOS_EDUCACION_SUPERIOR = ['Universidad', 'Instituto Profesional', 'Centro de Formación Técnica'] as const;

export interface GrupoInstituciones {
  tipo: string;
  instituciones: Institucion[];
}

const normalizar = (texto: string) => texto.normalize('NFD').replace(/[̀-ͯ]/g, '')
  .toLowerCase().replace(/\s+/g, ' ').trim();

const tildes = (texto: string) => texto.normalize('NFD').replace(/[^̀-ͯ]/g, '').length;

/**
 * Deja solo universidades, institutos profesionales y CFT, sin duplicados que difieren
 * solo en tildes («Universidad del Bio-Bio» y «Universidad del Bío-Bío»), ordenados
 * alfabéticamente y agrupados por tipo. Entre duplicados se conserva el nombre con tildes.
 */
export function agruparInstitucionesEducacion(instituciones: Institucion[]): GrupoInstituciones[] {
  const porNombre = new Map<string, Institucion>();
  for (const institucion of instituciones) {
    const tipo = institucion.tipoInstitucion?.nombre;
    if (!tipo || !(TIPOS_EDUCACION_SUPERIOR as readonly string[]).includes(tipo)) continue;
    const clave = `${tipo}|${normalizar(institucion.nombre)}`;
    const actual = porNombre.get(clave);
    if (!actual || tildes(institucion.nombre) > tildes(actual.nombre)
      || (tildes(institucion.nombre) === tildes(actual.nombre) && institucion.idInstitucion < actual.idInstitucion)) {
      porNombre.set(clave, institucion);
    }
  }
  const unicas = [...porNombre.values()];
  return TIPOS_EDUCACION_SUPERIOR.map(tipo => ({
    tipo,
    instituciones: unicas.filter(i => i.tipoInstitucion?.nombre === tipo)
      .sort((a, b) => a.nombre.localeCompare(b.nombre, 'es', { sensitivity: 'base' })),
  })).filter(grupo => grupo.instituciones.length > 0);
}

/**
 * Traduce una institución guardada a la opción visible: si era un duplicado sin tildes,
 * devuelve el id de la versión que se muestra. Si no es una casa de estudios, devuelve null.
 */
export function resolverInstitucionGuardada(id: string, instituciones: Institucion[], grupos: GrupoInstituciones[]): string | null {
  if (!id) return '';
  const visibles = grupos.flatMap(g => g.instituciones);
  if (visibles.some(i => String(i.idInstitucion) === id)) return id;
  const guardada = instituciones.find(i => String(i.idInstitucion) === id);
  if (!guardada) return null;
  const equivalente = visibles.find(i => i.tipoInstitucion?.nombre === guardada.tipoInstitucion?.nombre
    && normalizar(i.nombre) === normalizar(guardada.nombre));
  return equivalente ? String(equivalente.idInstitucion) : null;
}
