import { Award, BookOpen, Bus, GraduationCap, HandCoins, Home, Medal, Utensils, Wallet, type LucideIcon } from 'lucide-react';

export interface TipoBecaVisual { icon: LucideIcon; wash: string; ink: string }

const visual = (icon: LucideIcon, tone: 'blue' | 'green' | 'amber' | 'rose' | 'teal' | 'violet'): TipoBecaVisual => ({
  icon,
  // Clases completas para que Tailwind las detecte.
  wash: { blue: 'bg-cat-blue-wash', green: 'bg-cat-green-wash', amber: 'bg-cat-amber-wash', rose: 'bg-cat-rose-wash', teal: 'bg-cat-teal-wash', violet: 'bg-cat-violet-wash' }[tone],
  ink: { blue: 'text-cat-blue', green: 'text-cat-green', amber: 'text-cat-amber', rose: 'text-cat-rose', teal: 'text-cat-teal', violet: 'text-cat-violet' }[tone],
});

const rules: [RegExp, TipoBecaVisual][] = [
  [/aliment/, visual(Utensils, 'green')],
  [/deport/, visual(Medal, 'rose')],
  [/excelencia|merito|academ|puntaje|rendimiento|talento/, visual(Award, 'amber')],
  [/manten|manuten|socioecon|apoyo|municipal/, visual(Wallet, 'teal')],
  [/residen|vivienda|aloja|hogar/, visual(Home, 'violet')],
  [/transporte|movilizacion/, visual(Bus, 'violet')],
  [/descuento|credito|financ/, visual(HandCoins, 'teal')],
  [/arancel|matricula|gratuidad|titulad|continuidad/, visual(GraduationCap, 'blue')],
];
const fallback = visual(BookOpen, 'violet');

/** Icono y color de fondo según el tipo de beca. Las becas no tienen foto: el tipo hace de «imagen del producto». */
export function tipoBecaVisual(tipo?: string | null): TipoBecaVisual {
  const text = (tipo ?? '').normalize('NFD').replace(/\p{Diacritic}/gu, '').toLowerCase();
  return rules.find(([pattern]) => pattern.test(text))?.[1] ?? fallback;
}
