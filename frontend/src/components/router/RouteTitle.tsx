import { useEffect } from 'react';
import { useLocation } from 'react-router-dom';

const SITIO = 'BecasFind';

const TITULOS: Record<string, string> = {
  '/': `${SITIO} · Becas y beneficios para estudiar en Chile`,
  '/explorar': `Explorar becas · ${SITIO}`,
  '/login': `Ingresar · ${SITIO}`,
  '/register': `Crear cuenta · ${SITIO}`,
  '/forgot-password': `Recuperar contraseña · ${SITIO}`,
  '/reset-password': `Nueva contraseña · ${SITIO}`,
  '/perfil': `Mi perfil · ${SITIO}`,
  '/favoritos': `Mis favoritos · ${SITIO}`,
};

/** Título de la pestaña por ruta; la ficha de una beca lo reemplaza con su nombre al cargar. */
export default function RouteTitle() {
  const { pathname } = useLocation();
  useEffect(() => {
    const ruta = pathname.length > 1 ? pathname.replace(/\/+$/, '') : pathname;
    if (ruta.startsWith('/becas/')) document.title = `Detalle de beca · ${SITIO}`;
    else if (ruta.startsWith('/admin')) document.title = `Administración · ${SITIO}`;
    else document.title = TITULOS[ruta] ?? SITIO;
  }, [pathname]);
  return null;
}
