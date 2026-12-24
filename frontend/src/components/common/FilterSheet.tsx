import { useState } from 'react';
import type { SearchFilterOptions } from '../../services/becaService';
import { filterGroups, type FilterKey, type FilterValues } from './filterGroups';
import TabSheet, { type SheetChoice, type SheetTabData } from './TabSheet';

export type SheetTab = 'sort' | 'section' | FilterKey;

interface FilterSheetProps extends FilterValues {
  open: boolean;
  initialTab: SheetTab;
  options?: SearchFilterOptions;
  sort: string;
  sortChoices: SheetChoice[];
  section: string;
  sectionChoices: SheetChoice[];
  resultsLabel: string;
  activeCount: number;
  onSort: (value: string) => void;
  onSection: (value: string) => void;
  onFilter: (key: FilterKey, value: string) => void;
  onReset: () => void;
  onClose: () => void;
}

/** Filtros del explorador en móvil: la hoja común con orden, sección y los filtros del catálogo. */
export default function FilterSheet(props: FilterSheetProps) {
  const { open, initialTab, options, resultsLabel, activeCount, onClose } = props;
  const [seenOpen, setSeenOpen] = useState(open);
  // Elección optimista: la URL cambia en una transición y la marca no debe parpadear.
  const [picked, setPicked] = useState<Partial<Record<SheetTab, string>>>({});
  if (seenOpen !== open) { setSeenOpen(open); if (open) setPicked({}); }
  if (!open) return null;

  const tabs: SheetTabData<SheetTab>[] = [
    { id: 'sort', label: 'Ordenar', value: props.sort, choices: props.sortChoices, neutral: true },
    { id: 'section', label: 'Sección', value: props.section, choices: props.sectionChoices, neutral: true },
    ...filterGroups(options, props).map(group => ({ id: group.key, label: group.title, value: group.value, searchable: (group.items?.length ?? 0) > 8,
      notice: group.empty ? { summary: 'No aplica', content: `${group.emptyText}. Cambia la categoría u otro filtro para ver opciones.` } : undefined,
      choices: [{ value: '', label: group.all }, ...(group.items ?? []).map(item => ({ value: String(item.id), label: item.nombre }))] })),
  ];
  const choose = (tab: SheetTab, value: string) => {
    setPicked(previous => ({ ...previous, [tab]: value }));
    if (tab === 'sort') props.onSort(value);
    else if (tab === 'section') props.onSection(value);
    else props.onFilter(tab, value);
  };
  return <TabSheet open={open} initialTab={initialTab} title="Filtrar y ordenar" tabs={tabs.map(tab => ({ ...tab, value: picked[tab.id] ?? tab.value }))}
    resultsLabel={resultsLabel} activeCount={activeCount} onChoose={choose} onReset={() => { setPicked({}); props.onReset(); }} onClose={onClose} />;
}
