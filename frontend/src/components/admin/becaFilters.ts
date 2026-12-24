import type { AdminBecaFilters, DatoFaltante, InformacionFicha } from '../../types';
import { ESTADO_LABELS, type Estado } from '../../utils/estadoPostulacion';

export const PAGE_SIZES = [25, 50, 100];
const DEFAULT_SIZE = 50;

/** Filtros del listado, con los mismos nombres que llevan en la URL; '' no filtra. */
export const FILTER_KEYS = ['estado', 'publicada', 'activa', 'cierre', 'cat', 'inst', 'tipo', 'region', 'info', 'falta'] as const;
export type FilterKey = typeof FILTER_KEYS[number];
export type ListState = Record<FilterKey | 'q', string> & { page: number; size: number };

export const NO_FILTERS: Record<FilterKey | 'q', string> = { q: '', estado: '', publicada: '', activa: '', cierre: '', cat: '', inst: '', tipo: '', region: '', info: '', falta: '' };

export const FILTER_META: Record<FilterKey, { title: string; all: string }> = {
  estado: { title: 'Estado', all: 'Todos' },
  publicada: { title: 'Explorador público', all: 'Todas' },
  activa: { title: 'Ficha', all: 'Activas e inactivas' },
  cierre: { title: 'Cierre', all: 'Cualquier fecha' },
  cat: { title: 'Categoría', all: 'Todas' },
  inst: { title: 'Institución', all: 'Todas' },
  tipo: { title: 'Tipo de beca', all: 'Todos' },
  region: { title: 'Región', all: 'Todas' },
  info: { title: 'Solo en administración', all: 'Todas las fichas' },
  falta: { title: 'Datos que faltan', all: 'Todas las fichas' },
};

/** Orden en que se leen los estados: de lo que se puede postular hoy a lo que falta revisar. */
export const ESTADOS: Estado[] = ['ABIERTA', 'PROXIMA', 'CONVOCATORIA_ANUAL', 'FECHAS_POR_CONFIRMAR', 'EN_REVISION', 'CERRADA'];

/** Fichas apartadas del explorador por falta de información. */
export const INFORMACION_LABELS: Record<InformacionFicha, string> = { POR_COMPLETAR: 'Por completar', INSUFICIENTE: 'Información insuficiente' };

export const FIXED_OPTIONS = {
  estado: ESTADOS.map(value => ({ value: value as string, label: ESTADO_LABELS[value] })),
  publicada: [{ value: 'si', label: 'Publicadas' }, { value: 'no', label: 'No publicadas' }],
  activa: [{ value: 'si', label: 'Activas' }, { value: 'no', label: 'Inactivas' }],
  cierre: ['7', '30', '90'].map(value => ({ value, label: `En los próximos ${value} días` })),
  info: Object.entries(INFORMACION_LABELS).map(([value, label]) => ({ value, label })),
  falta: ([['CIERRE', 'Sin fecha de cierre'], ['MONTO', 'Sin monto'], ['ENLACE', 'Sin enlace oficial'], ['DESCRIPCION', 'Sin descripción corta']] as [DatoFaltante, string][]).map(([value, label]) => ({ value, label })),
};

/** Lee la URL y descarta valores que el panel no ofrece, para que un enlace viejo nunca deje la lista en error. */
export function readListState(params: URLSearchParams): ListState {
  const state: ListState = { ...NO_FILTERS, page: 0, size: DEFAULT_SIZE };
  state.q = (params.get('q') ?? '').slice(0, 200);
  for (const key of FILTER_KEYS) {
    const value = params.get(key) ?? '';
    const valid = key in FIXED_OPTIONS ? FIXED_OPTIONS[key as keyof typeof FIXED_OPTIONS].some(option => option.value === value) : /^[1-9]\d{0,9}$/.test(value);
    if (valid) state[key] = value;
  }
  const page = Number(params.get('page'));
  if (Number.isInteger(page) && page > 1) state.page = page - 1;
  const size = Number(params.get('size'));
  if (PAGE_SIZES.includes(size)) state.size = size;
  return state;
}

export function writeListState(state: ListState): string {
  const params = new URLSearchParams();
  for (const key of ['q', ...FILTER_KEYS] as const) if (state[key]) params.set(key, state[key]);
  if (state.page > 0) params.set('page', String(state.page + 1));
  if (state.size !== DEFAULT_SIZE) params.set('size', String(state.size));
  return params.toString();
}

export function toApiFilters(state: ListState): AdminBecaFilters {
  const yesNo = (value: string) => value ? value === 'si' : undefined;
  const number = (value: string) => value ? Number(value) : undefined;
  return {
    query: state.q.trim() || undefined, estado: state.estado || undefined, publicada: yesNo(state.publicada), activa: yesNo(state.activa),
    cierraEnDias: number(state.cierre), regionId: number(state.region), idTipoBeca: number(state.tipo),
    idInstitucion: number(state.inst), idTipoInstitucion: number(state.cat),
    informacion: state.info || undefined, falta: state.falta || undefined,
  };
}
