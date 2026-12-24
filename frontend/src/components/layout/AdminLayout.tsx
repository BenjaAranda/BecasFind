import { Link, NavLink, Outlet, useNavigate } from 'react-router-dom';
import { ArrowLeft, ChartColumn, LayoutGrid, LogOut, Users } from 'lucide-react';
import { useAuth } from '../../context/useAuth';
import { useMediaQuery } from '../../hooks/useMediaQuery';
import BrandLogo from '../common/BrandLogo';
import { focusRing } from '../ui/styles';

const BECAS = { to: '/admin/becas', label: 'Becas', icon: LayoutGrid };
const USUARIOS = { to: '/admin/usuarios', label: 'Usuarios', icon: Users };
const DASHBOARD = { to: '/admin/dashboard', label: 'Dashboard', icon: ChartColumn };

const side = 'flex min-h-11 w-full items-center gap-3 rounded-lg px-3 text-sm transition-colors focus-visible:outline-2 focus-visible:outline-offset-2 focus-visible:outline-white';
const sideLink = ({ isActive }: { isActive: boolean }) => `${side} ${isActive ? 'bg-white font-semibold text-primary' : 'text-white hover:bg-white/10'}`;
const tabLink = ({ isActive }: { isActive: boolean }) => `group flex min-h-14 flex-1 flex-col items-center justify-center gap-0.5 rounded-lg text-xs transition-colors ${focusRing} ${isActive ? 'font-semibold text-primary' : 'text-body'}`;
const topButton = `inline-flex size-11 cursor-pointer items-center justify-center rounded-full transition-colors ${focusRing}`;

/** En escritorio, barra lateral; en móvil, encabezado delgado y pestañas abajo, al alcance del pulgar, con el Dashboard primero. */
export default function AdminLayout() {
  const { logout } = useAuth();
  const navigate = useNavigate();
  const desktop = useMediaQuery('(min-width: 64rem)');
  const exit = () => { logout(); navigate('/login'); };
  return (
    <div className="min-h-screen bg-canvas-soft lg:flex">
      <a href="#admin-main" className="sr-only focus:not-sr-only focus:fixed focus:left-3 focus:top-3 focus:z-50 focus:rounded-lg focus:bg-white focus:p-3 focus:text-primary focus:shadow">Saltar al contenido</a>
      {desktop ? <aside className="sticky top-0 flex h-screen w-60 shrink-0 flex-col overflow-y-auto bg-primary text-white">
        <div className="border-b border-white/15 p-5">
          <Link to="/" translate="no" className="inline-flex items-center gap-2 rounded-lg text-[1.1875rem] font-semibold tracking-tight focus-visible:outline-2 focus-visible:outline-offset-4 focus-visible:outline-white"><BrandLogo /> BecasFind</Link>
          <p className="mt-1 text-xs">Panel de administración</p>
        </div>
        <nav aria-label="Administración" className="flex-1 space-y-1 p-3">
          {[BECAS, USUARIOS, DASHBOARD].map(({ to, label, icon: Icon }) =>
            <NavLink key={to} to={to} className={sideLink}><Icon aria-hidden="true" className="size-[1.125rem]" />{label}</NavLink>)}
        </nav>
        <div className="space-y-1 border-t border-white/15 p-3">
          <Link to="/explorar" className={sideLink({ isActive: false })}><ArrowLeft aria-hidden="true" className="size-[1.125rem]" />Volver al buscador</Link>
          <button type="button" onClick={exit} className={`${sideLink({ isActive: false })} cursor-pointer`}><span aria-hidden="true" className="-mx-1 flex size-[1.625rem] items-center justify-center rounded-md bg-white text-danger"><LogOut className="size-4" /></span>Cerrar sesión</button>
        </div>
      </aside> : <header className="sticky top-0 z-30 border-b border-hairline bg-white/95 backdrop-blur supports-[backdrop-filter]:bg-white/85">
        <div className="flex h-14 items-center justify-between px-4 sm:px-6">
          <Link to="/" translate="no" className={`inline-flex items-center gap-2 rounded-lg text-[1.0625rem] font-semibold tracking-tight text-primary ${focusRing}`}><BrandLogo /> BecasFind</Link>
          <div className="-mr-2 flex">
            <Link to="/explorar" aria-label="Volver al buscador" title="Volver al buscador" className={`${topButton} text-body hover:bg-surface-muted hover:text-primary`}><ArrowLeft aria-hidden="true" className="size-5" /></Link>
            <button type="button" aria-label="Cerrar sesión" title="Cerrar sesión" onClick={exit} className={`${topButton} text-danger hover:bg-danger-wash`}><LogOut aria-hidden="true" className="size-5" /></button>
          </div>
        </div>
      </header>}
      <main id="admin-main" tabIndex={-1} className="min-w-0 flex-1 pb-[calc(4.5rem+env(safe-area-inset-bottom))] focus:outline-none lg:pb-0"><Outlet /></main>
      {!desktop && <nav aria-label="Administración" className="fixed inset-x-0 bottom-0 z-30 flex gap-1 border-t border-hairline bg-white/95 px-3 pb-[env(safe-area-inset-bottom)] backdrop-blur supports-[backdrop-filter]:bg-white/85">
        {[DASHBOARD, BECAS, USUARIOS].map(({ to, label, icon: Icon }) => <NavLink key={to} to={to} className={tabLink}>
          <span className="rounded-full px-4 py-0.5 transition-colors group-aria-[current=page]:bg-primary-tint-soft"><Icon aria-hidden="true" className="size-5" /></span>{label}
        </NavLink>)}
      </nav>}
    </div>
  );
}
