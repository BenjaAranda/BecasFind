import type { ReactNode } from 'react';
import { NavLink, Link, useNavigate } from 'react-router-dom';
import { useAuth } from '../../context/useAuth';
import { Bookmark, LogIn, LogOut, Search, Shield, UserPlus, UserRound } from 'lucide-react';
import BrandLogo from '../common/BrandLogo';
import { focusRing, navExit, navLink } from '../ui/styles';

/** Cada página pública pone id="contenido" y tabIndex={-1} en su <main>. */
export const MAIN_ID = 'contenido';

/** En móvil cada opción es un botón cuadrado de 44 px con su icono; el nombre queda para lectores de pantalla. */
const compact = 'max-lg:size-11 max-lg:shrink-0 max-lg:justify-center max-lg:p-0';
const link = (state: { isActive: boolean }) => `${navLink(state)} ${compact}`;
const icon = 'size-5 shrink-0 lg:size-4';
const Label = ({ children }: { children: ReactNode }) => <span className="sr-only lg:not-sr-only">{children}</span>;

export default function PublicNavbar() {
  const { isAuthenticated, isAdmin, user, logout } = useAuth();
  const navigate = useNavigate();
  return (
    <>
      <a href={`#${MAIN_ID}`} className="sr-only focus:not-sr-only focus:fixed focus:left-3 focus:top-3 focus:z-50 focus:rounded-lg focus:bg-white focus:p-3 focus:text-primary focus:shadow">Saltar al contenido</a>
      <header className="sticky top-0 z-30 border-b border-hairline border-t-4 border-t-primary bg-white/95 text-primary backdrop-blur supports-[backdrop-filter]:bg-white/85">
        <div className="mx-auto max-w-7xl px-4 sm:px-6">
          <div className="@container flex h-16 items-center justify-between gap-2 lg:gap-4">
            <Link to="/" translate="no" className={`inline-flex min-h-11 items-center gap-2 rounded-lg text-[1.1875rem] font-semibold tracking-tight ${focusRing}`}>
              {/* Con sesión de administrador hay cinco botones: en pantallas angostas queda solo el logo. */}
              <BrandLogo /> <span className={isAdmin ? '@max-sm:sr-only' : ''}>BecasFind</span>
            </Link>
            <nav aria-label="Navegación principal" className="flex items-center lg:gap-1">
              <NavLink to="/explorar" className={link}><Search aria-hidden="true" className={icon} /><Label>Explorar becas</Label></NavLink>
              {isAuthenticated ? <>
                <NavLink to="/favoritos" className={link}><Bookmark aria-hidden="true" className={icon} /><Label>Favoritos</Label></NavLink>
                <NavLink to="/perfil" className={link}><UserRound aria-hidden="true" className={icon} /><Label>Mi perfil</Label></NavLink>
                {isAdmin && <NavLink to="/admin" className={link}><Shield aria-hidden="true" className={icon} /><Label>Admin</Label></NavLink>}
                <span className="hidden max-w-40 truncate px-3 py-2 text-xs text-secondary lg:inline" title={user?.nombreCompleto}>{user?.nombreCompleto}</span>
                <button type="button" onClick={() => { logout(); navigate('/'); }} className={`${navExit} ${compact}`}><LogOut aria-hidden="true" className={icon} /><Label>Salir</Label></button>
              </> : <>
                <NavLink to="/login" className={link}><LogIn aria-hidden="true" className={icon} /><Label>Ingresar</Label></NavLink>
                <NavLink to="/register" className={`inline-flex min-h-11 items-center justify-center gap-2 rounded-lg bg-primary px-4 text-sm font-semibold text-white transition-colors hover:bg-primary-hover ml-1 lg:ml-2 ${compact} ${focusRing}`}><UserPlus aria-hidden="true" className={icon} /><Label>Registrarse</Label></NavLink>
              </>}
            </nav>
          </div>
        </div>
      </header>
    </>
  );
}
