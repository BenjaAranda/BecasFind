import type { FilterCombo, SearchFilterOptions } from '../../services/becaService';

type Option = { id: number; nombre: string };

export interface FilterValues { regionId: string; idTipoInstitucion: string; idInstitucion: string; idTipoBeca: string }
export type FilterKey = 'region' | 'cat' | 'inst' | 'tipo';

/** Orden pedido por Benja: región, categoría, institución y tipo de beca. */
export const FILTER_KEYS: FilterKey[] = ['region', 'cat', 'inst', 'tipo'];
const column: Record<FilterKey, number> = { region: 0, tipo: 1, inst: 2, cat: 3 };
export const valueKey = { region: 'regionId', cat: 'idTipoInstitucion', inst: 'idInstitucion', tipo: 'idTipoBeca' } as const satisfies Record<FilterKey, keyof FilterValues>;

/**
 * Opciones de `key` que todavía dan becas con los demás filtros elegidos, según las combinaciones que entrega el API.
 * Sin combinaciones (un API anterior) devuelve undefined y se muestran todas las opciones.
 */
export function availableIds(options: SearchFilterOptions | undefined, values: FilterValues, key: FilterKey): Set<number> | undefined {
  const combos = options?.combinaciones;
  if (!combos?.length) return undefined;
  const others = FILTER_KEYS.filter(other => other !== key && values[valueKey[other]]);
  const ids = new Set<number>();
  // Una fila sin región es una beca nacional: calza con cualquier región elegida y suma todas las regiones.
  const matches = (row: FilterCombo, other: FilterKey) =>
    row[column[other]] === Number(values[valueKey[other]]) || (other === 'region' && row[column.region] == null);
  for (const row of combos) {
    if (!others.every(other => matches(row, other))) continue;
    const value = row[column[key]];
    if (value != null) ids.add(value);
    else if (key === 'region') options?.regiones?.forEach(region => ids.add(region.id));
  }
  return ids;
}

/**
 * Filtros que dejan de tener sentido con lo elegido (por ejemplo, una universidad con la categoría Municipalidades).
 * Se conserva `kept`, el que la persona acaba de cambiar; entre los demás manda el orden de la lista.
 */
export function incompatibleFilters(options: SearchFilterOptions | undefined, values: FilterValues, kept?: FilterKey): FilterKey[] {
  if (!options?.combinaciones?.length) return [];
  // Se aceptan de a uno, de arriba abajo: cada filtro se queda si calza con los ya aceptados.
  const accepted: FilterValues = { regionId: '', idTipoInstitucion: '', idInstitucion: '', idTipoBeca: '' };
  if (kept) accepted[valueKey[kept]] = values[valueKey[kept]];
  const dropped: FilterKey[] = [];
  for (const key of FILTER_KEYS) {
    const value = values[valueKey[key]];
    if (key === kept || !value) continue;
    if (availableIds(options, accepted, key)?.has(Number(value))) accepted[valueKey[key]] = value;
    else dropped.push(key);
  }
  return dropped;
}

const emptyText: Record<FilterKey, string> = {
  region: 'No hay regiones para esta combinación', cat: 'No hay categorías para esta combinación',
  inst: 'No aplica a la categoría elegida', tipo: 'No hay tipos de beca para esta combinación',
};

/** Orden pedido por Benja; una categoría que no esté aquí va antes de Centro de Formación Técnica, que cierra la lista. */
const categoryOrder = ['Universidad', 'Instituto Profesional', 'Municipal', 'Organismo Gubernamental'];
export const categoryRank = (nombre: string) => {
  if (nombre === 'Centro de Formación Técnica') return categoryOrder.length + 1;
  const index = categoryOrder.indexOf(nombre);
  return index < 0 ? categoryOrder.length : index;
};

/**
 * Orden de las instituciones, el mismo que entrega el API al explorador: universidades, institutos profesionales,
 * centros de formación técnica, organismos y, al final, las municipalidades (que solo lista la administración).
 */
const institutionOrder = ['Universidad', 'Instituto Profesional', 'Centro de Formación Técnica'];
export const institutionRank = (categoria = '') => {
  if (categoria === 'Municipal') return institutionOrder.length + 1;
  const index = institutionOrder.indexOf(categoria);
  return index < 0 ? institutionOrder.length : index;
};

export function filterGroups(options: SearchFilterOptions | undefined, values: FilterValues) {
  const categorias = options?.categorias && [...options.categorias].sort((a, b) => categoryRank(a.nombre) - categoryRank(b.nombre)).map(item => item.nombre === 'Municipal' ? { ...item, nombre: 'Municipalidades' } : item);
  const lists: Record<FilterKey, Option[] | undefined> = { region: options?.regiones, cat: categorias, inst: options?.instituciones, tipo: options?.tiposBeca };
  const meta = {
    region: { id: 'search-region', title: 'Región', all: 'Todas' },
    cat: { id: 'search-category', title: 'Categoría', all: 'Todas' },
    inst: { id: 'search-institution', title: 'Institución', all: 'Todas' },
    tipo: { id: 'search-type', title: 'Tipo de beca', all: 'Todos' },
  };
  return FILTER_KEYS.map(key => {
    const value = values[valueKey[key]];
    const allowed = availableIds(options, values, key);
    // La opción elegida se conserva aunque no calce, para que la lista nunca muestre algo distinto de la URL.
    const items = allowed ? lists[key]?.filter(item => allowed.has(item.id) || String(item.id) === value) : lists[key];
    const empty = Boolean(options && allowed && !value && items?.length === 0);
    return { key, ...meta[key], value, items, empty, emptyText: emptyText[key] };
  });
}
