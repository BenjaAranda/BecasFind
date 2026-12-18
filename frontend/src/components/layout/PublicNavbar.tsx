import { NavLink, Link, useNavigate } from 'react-router-dom';
import { useAuth } from '../../context/useAuth';
import { Bookmark, GraduationCap, LogIn, LogOut, Menu, Search, Shield, UserPlus, UserRound, X } from 'lucide-react';
import { useEffect, useRef, useState } from 'react';
import { focusRing } from '../ui/styles';

/** Cada página pública pone id="contenido" y tabIndex={-1} en su <main>. */
export const MAIN_ID = 'contenido';

/** hidden: en móvil el menú se desliza hacia arriba (lo usa el explorador al bajar por los resultados). */
export default function PublicNavbar({ hidden = false }: { hidden?: boolean }) {
  const { isAuthenticated, isAdmin, user, logout } = useAuth();
  const navigate = useNavigate();
  const [open, setOpen] = useState(false);
  const toggle = useRef<HTMLButtonElement>(null);
  const close = () => setOpen(false);
  useEffect(() => {
    if (!open) return;
    const escape = (event: KeyboardEvent) => {
      if (event.key === 'Escape') { setOpen(false); toggle.current?.focus(); }
    };
    window.addEventListener('keydown', escape);
    return () => window.removeEventListener('keydown', escape);
  }, [open]);
  const linkClass = ({ isActive }: { isActive: boolean }) => `inline-flex min-h-11 items-center gap-2 rounded-lg px-3 text-sm transition-colors ${focusRing} ${isActive ? 'bg-primary-wash font-semibold text-primary' : 'text-body hover:bg-surface-muted hover:text-primary'}`;
  return (
    <>
      <a href={`#${MAIN_ID}`} className="sr-only focus:not-sr-only focus:fixed focus:left-3 focus:top-3 focus:z-50 focus:rounded-lg focus:bg-white focus:p-3 focus:text-primary focus:shadow">Saltar al contenido</a>
      <header className={`sticky top-0 z-30 transition-[transform,opacity] duration-500 ease-[cubic-bezier(0.22,1,0.36,1)] motion-reduce:transition-none ${hidden && !open ? 'max-lg:-translate-y-full max-lg:opacity-0' : ''} border-b border-hairline border-t-4 border-t-primary bg-white/95 text-primary backdrop-blur supports-[backdrop-filter]:bg-white/85`}>
        <div className="relative mx-auto max-w-7xl px-4 sm:px-6">
          <div className="flex h-16 items-center justify-between gap-4">
            <Link to="/" onClick={close} translate="no" className={`inline-flex items-center gap-2 rounded-lg text-lg font-semibold tracking-tight ${focusRing}`}>
              <GraduationCap size={26} aria-hidden="true" /> BecasFind
            </Link>
            <button ref={toggle} type="button" aria-label={open ? 'Cerrar menú' : 'Abrir menú'} aria-expanded={open} aria-controls="public-navigation"
              onClick={() => setOpen(current => !current)} className={`flex min-h-11 min-w-11 items-center justify-center rounded-lg border border-hairline-strong lg:hidden ${focusRing}`}>
              {open ? <X size={21} aria-hidden="true" /> : <Menu size={21} aria-hidden="true" />}
            </button>
            <nav id="public-navigation" aria-label="Navegación principal" className={`${open ? 'flex' : 'hidden'} absolute left-0 right-0 top-16 flex-col gap-1 border-b border-hairline bg-white p-4 shadow-sm lg:static lg:flex lg:flex-row lg:items-center lg:border-0 lg:bg-transparent lg:p-0 lg:shadow-none`}>
              <NavLink to="/explorar" onClick={close} className={linkClass}><Search className="size-4" />Explorar becas</NavLink>
              {isAuthenticated ? <>
                <NavLink to="/favoritos" onClick={close} className={linkClass}><Bookmark className="size-4" />Favoritos</NavLink>
                <NavLink to="/perfil" onClick={close} className={linkClass}><UserRound className="size-4" />Mi perfil</NavLink>
                {isAdmin && <NavLink to="/admin" onClick={close} className={linkClass}><Shield className="size-4" />Admin</NavLink>}
                <span className="max-w-40 truncate px-3 py-2 text-xs text-secondary" title={user?.nombreCompleto}>{user?.nombreCompleto}</span>
                <button onClick={() => { close(); logout(); navigate('/'); }} className={`inline-flex min-h-11 items-center gap-2 rounded-lg px-3 text-left text-sm text-danger transition-colors hover:bg-danger-wash ${focusRing}`}><LogOut className="size-4" />Salir</button>
              </> : <>
                <NavLink to="/login" onClick={close} className={linkClass}><LogIn className="size-4" />Ingresar</NavLink>
                <NavLink to="/register" onClick={close} className={`inline-flex min-h-11 items-center justify-center gap-2 rounded-lg bg-primary px-4 text-sm font-semibold text-white transition-colors hover:bg-primary-hover lg:ml-2 ${focusRing}`}><UserPlus className="size-4" />Registrarse</NavLink>
              </>}
            </nav>
          </div>
        </div>
      </header>
    </>
  );
}
