import type { SearchFilterOptions } from '../../services/becaService';

type Option = { id: number; nombre: string };

export interface FilterValues { regionId: string; idTipoInstitucion: string; idInstitucion: string; idTipoBeca: string }
export type FilterKey = 'region' | 'cat' | 'inst' | 'tipo';

/** Orden pedido por Benja: región, categoría, institución y tipo de beca. */
export function filterGroups(options: SearchFilterOptions | undefined, values: FilterValues) {
  const categorias = options?.categorias?.map(item => item.nombre === 'Municipal' ? { ...item, nombre: 'Municipalidades' } : item);
  return [
    { key: 'region' as const, id: 'search-region', title: 'Región', all: 'Todas', value: values.regionId, items: options?.regiones },
    { key: 'cat' as const, id: 'search-category', title: 'Categoría', all: 'Todas', value: values.idTipoInstitucion, items: categorias },
    { key: 'inst' as const, id: 'search-institution', title: 'Institución', all: 'Todas', value: values.idInstitucion, items: options?.instituciones },
    { key: 'tipo' as const, id: 'search-type', title: 'Tipo de beca', all: 'Todos', value: values.idTipoBeca, items: options?.tiposBeca },
  ] satisfies { key: FilterKey; id: string; title: string; all: string; value: string; items?: Option[] }[];
}
