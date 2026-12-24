import { Link, NavLink, Outlet, useNavigate } from 'react-router-dom';
import { useAuth } from '../../context/useAuth';
import { LayoutGrid, Users, LogOut, ArrowLeft, Menu, X } from 'lucide-react';
import BrandLogo from '../common/BrandLogo';
import { focusRing, navExit, navLink } from '../ui/styles';
import { useEffect, useRef, useState } from 'react';

export default function AdminLayout() {
  const { logout } = useAuth();
  const navigate = useNavigate();
  const [open, setOpen] = useState(false);
  const toggle = useRef<HTMLButtonElement>(null);
  useEffect(() => {
    if (!open) return;
    const escape = (event: KeyboardEvent) => {
      if (event.key === 'Escape') { setOpen(false); toggle.current?.focus(); }
    };
    window.addEventListener('keydown', escape);
    return () => window.removeEventListener('keydown', escape);
  }, [open]);
  const close = () => setOpen(false);
  return (
    <div className="min-h-screen bg-canvas-soft">
      <a href="#admin-main" className="sr-only focus:not-sr-only focus:fixed focus:left-3 focus:top-3 focus:z-50 focus:rounded-lg focus:bg-white focus:p-3 focus:text-primary focus:shadow">Saltar al contenido</a>
      <header className="sticky top-0 z-30 border-b border-hairline border-t-4 border-t-primary bg-white/95 text-primary backdrop-blur supports-[backdrop-filter]:bg-white/85">
        <div className="relative mx-auto flex h-16 max-w-7xl items-center justify-between gap-4 px-4 sm:px-6">
          <div className="flex min-w-0 items-center gap-3">
            <Link to="/" translate="no" className={`inline-flex items-center gap-2 rounded-lg text-[1.1875rem] font-semibold tracking-tight ${focusRing}`}><BrandLogo /> BecasFind</Link>
            <span className="border-l border-hairline-strong pl-3 text-sm text-body">Administración</span>
          </div>
          <button ref={toggle} type="button" aria-label={open ? 'Cerrar navegación administrativa' : 'Abrir navegación administrativa'} aria-expanded={open} aria-controls="admin-navigation"
            onClick={() => setOpen(current => !current)} className={`flex min-h-11 min-w-11 items-center justify-center rounded-lg border border-hairline-strong lg:hidden ${focusRing}`}>
            {open ? <X size={21} aria-hidden="true" /> : <Menu size={21} aria-hidden="true" />}
          </button>
          <nav id="admin-navigation" aria-label="Administración" className={`${open ? 'flex' : 'hidden'} absolute left-0 right-0 top-16 flex-col gap-1 border-b border-hairline bg-white p-4 shadow-sm lg:static lg:flex lg:flex-row lg:items-center lg:border-0 lg:bg-transparent lg:p-0 lg:shadow-none`}>
            <NavLink to="/admin/becas" onClick={close} className={navLink}><LayoutGrid aria-hidden="true" className="size-4" />Becas</NavLink>
            <NavLink to="/admin/usuarios" onClick={close} className={navLink}><Users aria-hidden="true" className="size-4" />Usuarios</NavLink>
            <Link to="/explorar" onClick={close} className={navLink({ isActive: false })}><ArrowLeft aria-hidden="true" className="size-4" />Volver al buscador</Link>
            <button type="button" onClick={() => { logout(); navigate('/login'); }} className={navExit}><LogOut aria-hidden="true" className="size-4" />Cerrar sesión</button>
          </nav>
        </div>
      </header>
      <main id="admin-main" tabIndex={-1} className="focus:outline-none"><Outlet /></main>
    </div>
  );
}
