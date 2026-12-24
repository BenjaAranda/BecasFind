import { useEffect, useState } from 'react';
import { Link, useSearchParams } from 'react-router-dom';
import { CalendarClock, Eye, EyeOff, LayoutGrid } from 'lucide-react';
import AdminHeader from '../../components/admin/AdminHeader';
import { BarList, ChartCard, MonthColumns } from '../../components/admin/charts';
import { ESTADOS, FIXED_OPTIONS, NO_FILTERS, writeListState, type FilterKey } from '../../components/admin/becaFilters';
import { buttonLink, focusRing, noticeError, panel } from '../../components/ui/styles';
import { useMediaQuery } from '../../hooks/useMediaQuery';
import { usePageTitle } from '../../hooks/usePageTitle';
import { adminService } from '../../services/adminService';
import type { AdminBecaSummary, AdminBecasResumen } from '../../types';
import { formatCalendarDate, todayInChile } from '../../utils/dates';
import { ESTADO_DOTS, ESTADO_LABELS } from '../../utils/estadoPostulacion';
import { formatCount } from '../../utils/numbers';

/** Lista de becas ya filtrada: cada cifra del Dashboard lleva a las becas que cuenta. */
const listUrl = (key?: FilterKey, value = '') => {
  const query = key ? writeListState({ ...NO_FILTERS, [key]: value, page: 0, size: 50 }) : '';
  return `/admin/becas${query && `?${query}`}`;
};
const daysLeft = (date: string) => {
  const days = Math.round((Date.parse(date) - Date.parse(todayInChile())) / 86_400_000);
  return days <= 0 ? 'Cierra hoy' : days === 1 ? 'Queda 1 día' : `Quedan ${days} días`;
};
const pressable = `transition-[background-color,border-color,box-shadow,transform] duration-150 ease-out active:scale-[0.98] motion-reduce:active:scale-100 ${focusRing}`;

function Tiles({ resumen }: { resumen: AdminBecasResumen }) {
  const dias = String(resumen.diasCierrePronto);
  const tiles = [
    { icon: Eye, label: 'Publicadas', count: resumen.publicadas, hint: 'Se ven en el explorador', to: listUrl('publicada', 'si') },
    { icon: EyeOff, label: 'No publicadas', count: resumen.noPublicadas, hint: 'Solo se ven en este panel', to: listUrl('publicada', 'no') },
    { icon: CalendarClock, label: 'Cierran pronto', count: resumen.cierranPronto, hint: `En los próximos ${dias} días`, to: listUrl('cierre', dias) },
  ];
  // En móvil el total va como tarjeta destacada y las otras tres cifras en una fila.
  return <section aria-label="Resumen de becas" className="grid grid-cols-3 gap-2 sm:gap-3 xl:grid-cols-4">
    <Link to={listUrl()} className={`${pressable} col-span-3 flex items-center gap-3 rounded-2xl border border-primary bg-primary p-5 text-white hover:bg-primary-hover xl:col-span-1 xl:border-hairline xl:bg-white xl:p-4 xl:text-ink-deep xl:hover:border-primary-tint xl:hover:bg-white`}>
      <span aria-hidden="true" className="hidden size-11 shrink-0 items-center justify-center rounded-xl bg-primary-wash text-primary xl:flex"><LayoutGrid className="size-5" /></span>
      <span>
        <span className="block text-sm xl:text-body">Todas las becas</span>
        <span className="block text-5xl font-semibold leading-tight tracking-tight xl:text-2xl">{formatCount(resumen.total)}</span>
        <span className="block text-sm xl:text-xs xl:text-body">{formatCount(resumen.activas)} activas, {formatCount(resumen.inactivas)} inactivas</span>
      </span>
    </Link>
    {tiles.map(({ icon: Icon, label, count, hint, to }) => <Link key={label} to={to}
      className={`${pressable} flex min-w-0 items-center gap-3 rounded-2xl border border-hairline bg-white p-3 hover:border-primary-tint xl:p-4`}>
      <span aria-hidden="true" className="hidden size-11 shrink-0 items-center justify-center rounded-xl bg-primary-wash text-primary md:flex"><Icon className="size-5" /></span>
      <span className="flex min-w-0 flex-col self-stretch md:self-auto">
        <span className="text-xs text-body sm:text-sm">{label}</span>
        <span className="mt-auto text-2xl font-semibold leading-tight tracking-tight text-ink-deep">{formatCount(count)}</span>
        <span className="hidden text-xs text-body md:block">{hint}</span>
      </span>
    </Link>)}
  </section>;
}

function Estados({ resumen }: { resumen: AdminBecasResumen }) {
  return <ChartCard title="Becas por estado">
    <div aria-hidden="true" className="flex h-2.5 gap-0.5 overflow-hidden rounded-full">
      {ESTADOS.filter(estado => resumen.porEstado[estado] > 0).map(estado =>
        <span key={estado} title={`${ESTADO_LABELS[estado]}: ${formatCount(resumen.porEstado[estado])}`} className={`min-w-1 ${ESTADO_DOTS[estado]}`} style={{ flexGrow: resumen.porEstado[estado], flexBasis: 0 }} />)}
    </div>
    <ul className="-mx-2 mt-3 grid grid-cols-1 gap-x-3 sm:grid-cols-2 xl:grid-cols-3">
      {ESTADOS.map(estado => <li key={estado}><Link to={listUrl('estado', estado)} className={`flex min-h-11 items-center gap-2 rounded-lg px-2 text-sm text-ink-deep transition-colors hover:bg-canvas-soft ${focusRing}`}>
        <span aria-hidden="true" className={`size-2.5 shrink-0 rounded-full ${ESTADO_DOTS[estado]}`} />
        <span className="min-w-0 flex-1">{ESTADO_LABELS[estado]}</span>
        <span className="font-semibold tabular">{formatCount(resumen.porEstado[estado] ?? 0)}</span>
      </Link></li>)}
    </ul>
  </ChartCard>;
}

function Cierres({ becas, dias }: { becas: AdminBecaSummary[]; dias: string }) {
  return <ChartCard title="Próximas en cerrar" hint={`Plazos que terminan en los próximos ${dias} días`}>
    {becas.length ? <ul className="-mt-2 divide-y divide-hairline">
      {becas.map(beca => <li key={beca.idBeca} className="flex items-center justify-between gap-4 py-2.5 text-sm">
        <span className="min-w-0"><span className="line-clamp-1 font-medium text-ink-deep">{beca.nombre}</span><span className="line-clamp-1 text-xs text-body">{beca.nombreInstitucion}</span></span>
        <span className="shrink-0 text-right"><span className="block font-medium text-ink-deep">{daysLeft(beca.fechaCierrePostulacion!)}</span><span className="block text-xs text-body tabular">{formatCalendarDate(beca.fechaCierrePostulacion, true)}</span></span>
      </li>)}
    </ul> : <p className="text-sm text-body">Ninguna beca cierra en este plazo.</p>}
    <Link to={listUrl('cierre', dias)} className={buttonLink}>Ver todas las que cierran pronto</Link>
  </ChartCard>;
}

/** Secciones del Dashboard. En escritorio se ven todas; en móvil, una a la vez con la barra de arriba. */
const SECTIONS = [['resumen', 'Resumen'], ['fechas', 'Fechas'], ['tipos', 'Tipos'], ['lugares', 'Lugares'], ['faltan', 'Faltantes']] as const;
type Section = typeof SECTIONS[number][0];
const group = 'space-y-3 sm:space-y-4';
const pair = 'grid gap-3 sm:gap-4 xl:grid-cols-2';

export default function AdminDashboardPage() {
  usePageTitle('Dashboard de becas');
  const [resumen, setResumen] = useState<AdminBecasResumen | null>(null);
  const [cierres, setCierres] = useState<AdminBecaSummary[]>([]);
  const [error, setError] = useState(false);
  const [attempt, setAttempt] = useState(0);
  const desktop = useMediaQuery('(min-width: 64rem)');
  // La sección va en la URL: al abrir una lista y volver, se vuelve a la misma.
  const [params, setParams] = useSearchParams();
  const section: Section = SECTIONS.find(([key]) => key === params.get('ver'))?.[0] ?? 'resumen';
  const shows = (key: Section) => desktop || section === key;
  const open = (key: Section) => {
    setParams(key === 'resumen' ? {} : { ver: key }, { replace: true });
    window.scrollTo({ top: 0, behavior: 'instant' });
  };

  useEffect(() => {
    const controller = new AbortController();
    adminService.getResumenBecas(controller.signal).then(async ({ data }) => {
      if (!data.data?.porCategoria) throw new Error('Resumen incompleto');
      // Esta lista es un extra: si falla, el resto del Dashboard se muestra igual.
      const next = await adminService.getBecas(0, 5, { cierraEnDias: data.data.diasCierrePronto }, controller.signal).catch(() => null);
      if (controller.signal.aborted) return;
      setCierres(next?.data.data.content ?? []);
      setResumen(data.data);
    }).catch(() => { if (!controller.signal.aborted) setError(true); });
    return () => controller.abort();
  }, [attempt]);

  return <>
    <AdminHeader title="Dashboard" />
    {!desktop && <nav aria-label="Secciones del Dashboard" className="sticky top-14 z-20 border-b border-hairline bg-white/95 px-2 backdrop-blur supports-[backdrop-filter]:bg-white/85 sm:px-4">
      <ul className="mx-auto flex max-w-2xl">
        {SECTIONS.map(([key, label]) => <li key={key} className="flex-auto">
          <button type="button" aria-current={section === key ? 'true' : undefined} onClick={() => open(key)}
            className={`relative min-h-12 w-full cursor-pointer rounded-lg px-1 text-sm transition-colors ${focusRing} ${section === key ? 'font-semibold text-primary after:absolute after:inset-x-1 after:bottom-0 after:h-0.5 after:rounded-full after:bg-primary' : 'text-body'}`}>{label}</button>
        </li>)}
      </ul>
    </nav>}
    <div className="mx-auto max-w-7xl space-y-3 px-4 py-4 sm:space-y-4 sm:px-6 sm:py-6">
      {error ? <div role="alert" className={noticeError}>No se pudieron cargar los datos del Dashboard. <button type="button" onClick={() => { setError(false); setAttempt(n => n + 1); }} className={`${buttonLink} cursor-pointer text-danger`}>Reintentar</button></div>
        : !resumen ? <div role="status" className="space-y-4"><span className="sr-only">Cargando el Dashboard…</span>
          {[28, 40, 72].map(height => <div key={height} className={`${panel} animate-pulse motion-reduce:animate-none`} style={{ height: `${height / 4}rem` }} />)}
        </div>
        : <>
          {shows('resumen') && <div className={group}><Tiles resumen={resumen} /><Estados resumen={resumen} /></div>}
          {shows('fechas') && <div className={pair}>
            <ChartCard title="Cierres por mes" hint="Becas con plazo vigente que cierran en cada mes"><MonthColumns items={resumen.cierresPorMes} /></ChartCard>
            <Cierres becas={cierres} dias={String(resumen.diasCierrePronto)} />
          </div>}
          {shows('tipos') && <div className={pair}>
            <ChartCard title="Becas por categoría"><BarList items={resumen.porCategoria.map(item => item.nombre === 'Municipal' ? { ...item, nombre: 'Municipalidades' } : item)} href={id => listUrl('cat', String(id))} /></ChartCard>
            <ChartCard title="Becas por tipo"><BarList items={resumen.porTipo} href={id => listUrl('tipo', String(id))} /></ChartCard>
          </div>}
          {shows('lugares') && <div className={pair}>
            <ChartCard title="Becas por región" hint="Incluye las becas nacionales, que valen en todas"><BarList items={resumen.porRegion} href={id => listUrl('region', String(id))} /></ChartCard>
            <ChartCard title="Instituciones con más becas" hint="Las 10 primeras del catálogo"><BarList items={resumen.porInstitucion} href={id => listUrl('inst', String(id))} /></ChartCard>
          </div>}
          {shows('faltan') && <ChartCard title="Datos que faltan" hint="Fichas con un dato vacío, para saber qué completar">
            <ul className="grid grid-cols-2 gap-2 xl:grid-cols-4">
              {FIXED_OPTIONS.falta.map(({ value, label }) => <li key={value}><Link to={listUrl('falta', value)} className={`${pressable} block h-full rounded-xl border border-hairline p-3 hover:border-primary-tint hover:bg-canvas-soft`}>
                <span className="block text-sm text-body">{label}</span>
                <span className="text-2xl font-semibold tracking-tight text-ink-deep">{formatCount(resumen.datosFaltantes[value] ?? 0)}</span>
                <span className="text-sm text-body"> de {formatCount(resumen.total)}</span>
              </Link></li>)}
            </ul>
          </ChartCard>}
        </>}
    </div>
  </>;
}
