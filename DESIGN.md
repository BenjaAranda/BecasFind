---
name: BecasFind
description: Portal público de becas para estudiantes en Chile. Institucional, sobrio y legible.
colors:
  primary: "#1a5fb4"          # marca, títulos, botón principal
  primary-hover: "#154f98"
  primary-mid: "#2b70c6"
  secondary: "#3b6ea5"        # texto de apoyo, iconos, etiquetas
  primary-wash: "#eff6ff"     # avisos informativos, estado activo
  primary-tint: "#bfdbfe"
  primary-tint-soft: "#dbeafe"
  ink-deep: "#17375c"         # texto principal
  body: "#475569"             # texto secundario
  hairline: "#dbe3ed"         # bordes de tarjetas
  hairline-strong: "#cbd5e1"
  field: "#94a3b8"            # borde de campos
  canvas: "#ffffff"
  canvas-soft: "#f8fafc"      # fondo de página
  surface-muted: "#f1f5f9"
  open: "#166534"             # postulación abierta
  open-wash: "#f0fdf4"
  pending: "#92400e"          # fechas por confirmar, revisión
  pending-wash: "#fffbeb"
  soon: "#9e6900"             # próxima convocatoria y «Quedan N días»
  danger: "#991b1b"           # errores, cerrada
  danger-wash: "#fef2f2"
  chile-blue: "#0039a6"       # solo bandera y franja tricolor de la portada
  chile-red: "#d52b1e"
typography:
  family: "Inter Variable (autoalojada con @fontsource-variable/inter), system-ui de respaldo"
  h1: "text-3xl/4xl, semibold, tracking-tight, color primary"
  h2: "text-lg/xl, semibold, color primary"
  body: "text-sm/base, leading-relaxed, color body o ink-deep"
  eyebrow: "text-xs, semibold, mayúsculas, tracking 0.16em, color secondary"
  numbers: "utilidad .tabular (cifras tabulares) en conteos, fechas y montos"
radius: "rounded-lg (8px) en botones y campos, rounded-2xl (16px) en tarjetas de beca, secciones y hoja de filtros, rounded-full en chips y favorito"
spacing: "escala Tailwind; tarjetas p-5/p-6, secciones py-10/py-16"
shadows: "muy leves: 0 1px 2px en tarjetas y botón principal; al pasar el cursor la tarjeta sube con una sombra difusa"
---

# BecasFind · DESIGN.md

## Overview

Portal público de becas para estudiantes en Chile. La identidad es institucional: azul y blanco, tipografía sans-serif, bordes discretos y controles sobrios. No se presenta como un organismo gubernamental. El contenido manda: el estudiante llega a buscar, comparar y abrir la convocatoria oficial, así que la búsqueda y los datos clave (estado, monto, cierre) van primero.

Los tokens viven en `frontend/src/index.css` (`@theme`) y las clases compartidas por rol en `frontend/src/components/ui/styles.ts`. Usa siempre el token o la clase compartida; no escribas hex sueltos en componentes.

## Colors

- **primary** para marca, títulos y la acción principal. **secondary** para texto de apoyo e iconos.
- **ink-deep** para texto principal y **body** para texto secundario, sobre **canvas** o **canvas-soft**.
- Estados: **open** (abierta), **pending** (fechas por confirmar, en revisión), **danger** (errores y convocatoria cerrada). Cada uno con su fondo `-wash`.
- El contraste mínimo es AA (4,5:1 para texto). Lo verifica `e2e/helpers/contrast.ts` en todas las rutas.

## Typography

Inter Variable autoalojada, sin pedir fuentes a terceros. Títulos en semibold con `tracking-tight`; texto en `leading-relaxed`. Cifras con `.tabular`. Textos en español de Chile, con mayúscula solo al inicio («Mi perfil académico», no «Mi Perfil Académico»), puntos suspensivos «…» y decimales con coma («5,5»).

## Layout

- Navbar fija de 64 px con enlace «Saltar al contenido»; cada opción del menú lleva icono. Cada página tiene un único `<main id="contenido" tabIndex={-1}>`.
- `/explorar` sigue el patrón de una tienda (Falabella, Paris, Adidas): migas («Inicio › Becas › sección»), título con la búsqueda a la derecha en escritorio, y cuatro secciones como «departamentos» (Catálogo completo, Postulaciones abiertas, Estatales y JUNAEB, Recomendadas): fila de 4 en escritorio y cuadrícula de 2×2 en móvil. En escritorio, columna «Filtrar por» con listas desplegables nativas (se abren encima, no agrandan el panel) en este orden: Región, Categoría, Institución, Tipo de beca; RSH y NEM no van, viven en el perfil. Debajo, «Reiniciar filtros». Resultados con conteo, «Ordenar por», chips de filtros activos, tarjetas en 2 columnas y paginación numerada (1 … 4 5 6 … 21).
- En móvil, bajo el menú queda fija una barra con el buscador y dos botones del mismo ancho y texto completo: «Filtrar» y el orden actual («Más relevantes»); las secciones van debajo, en 2×2. El menú está siempre en pantalla. Cuando la línea «N becas encontradas» llega a la barra, al bajar la barra se esconde bajo el menú y al subir vuelve más lento que la página (0,4 px por píxel, con un suavizado de 120 ms): nunca se completa sola, si se sube un poco aparece un poco (`useScrollLinkedBar`; no se mueve mientras se escribe y con teclado aparece completa al recibir el foco). Ambos botones abren una hoja de unos 4/5 de pantalla (`role="dialog"`, Escape la cierra, el fondo no se desplaza): a la izquierda las pestañas Ordenar, Sección, Región, Categoría, Institución y Tipo de beca; a la derecha las opciones como filas con check (buscador si hay más de 8). Abajo, en la zona del pulgar, «Reiniciar filtros» y «Ver N becas».
- Recomendadas: sin filtros ni columna lateral. Arriba de los resultados, una sección «Crea tu perfil…» con el botón «Crear mi perfil», o, si ya hay perfil, un resumen (RSH, NEM, región, institución) con «Editar mi perfil».
- Ficha de beca: cabecera con estado, título, acción «Ver convocatoria oficial», favorito y datos clave; cuerpo en dos columnas (descripción y documentos; requisitos al lado).
- Administración en escritorio: barra lateral azul fija (`AdminLayout`) con Becas, Usuarios y Dashboard, y abajo «Volver al buscador» y «Cerrar sesión», con solo el icono en rojo; franja blanca de título (`AdminHeader`). En móvil no hay menú desplegable: encabezado delgado y pestañas fijas abajo (Dashboard, Becas, Usuarios); `/admin` abre el Dashboard en móvil y Becas en escritorio. Los diálogos ponen el título y el botón de cerrar en `AdminDialog`.
- Panel `/admin/becas`: solo la lista con su buscador y filtros. El buscador y el botón «Filtros», que despliega el panel, quedan fijos al bajar. La tabla (tarjetas bajo 768 px) separa el **estado** de postulación (`EstadoPostulacion`) de si está **publicada** en el explorador. Cada filtro usa el control que calza con lo que elige: botones con el color del estado, interruptores de pocas opciones (explorador, ficha, plazo), listas para las opciones largas e iconos para los datos que faltan. En móvil se abre la misma hoja con pestañas del explorador (`TabSheet`), con sus cuatro filtros primero y los de administración después. Las opciones siguen el orden del explorador (`categoryRank` e `institutionRank` en `filterGroups.ts`) y la lista viene por relevancia, igual que «Más relevantes»; con el filtro de cierre, por fecha. Filtros, página y cantidad quedan en la URL. La paginación es `components/ui/Pagination`, la misma del explorador.
- Panel `/admin/dashboard`: cifras generales, «Becas por estado» (barra de colores por estado) y gráficos de `components/admin/charts.tsx`. Las barras de una sola serie van todas en `primary`; los colores de estado se reservan para los estados. En móvil se ve una sección a la vez (Resumen, Fechas, Tipos, Lugares, Faltantes) con una barra fija bajo el encabezado; en escritorio, todas juntas. Cada cifra abre la lista con el filtro equivalente, y ambos números deben coincidir (lo prueba `AdminScholarshipListingTest`).
- El panel va en un archivo JS aparte (`pages/admin/AdminApp`), que solo descarga quien administra. `measure-performance.mjs` limita por separado el JS del sitio (150 KB) y el del panel (40 KB).
- Sin desbordamiento horizontal desde 360 px ni a 720 px con zoom 200 %.

## Components

- **Botones**: `buttonPrimary` (uno por vista), `buttonSecondary`, `buttonLink`, `buttonOnDark` (sobre azul). Alto mínimo 44 px. Foco visible con `focusRing`.
- **Campos**: `fieldLabel`, `fieldInput`, `fieldHelp`. Los números decimales usan `type="text" inputMode="decimal"` y aceptan coma o punto.
- **Tarjeta de beca** (`BecaCard`): sin imagen ni icono propio. Arriba el estado con su fecha debajo («Quedan N días» en la misma línea cuando faltan 14 días o menos) y el favorito; luego la institución como «marca» (15 px, mayúsculas, hasta 2 líneas), el nombre, tipo y región, la descripción corta (el beneficio, 3 líneas como máximo) en lugar del monto. No lleva pie. No lleva botón «Ver beca»: toda la tarjeta abre la ficha. El título es un enlace real (`<Link>`) que cubre la tarjeta, así Ctrl+clic abre otra pestaña. El favorito es un botón aparte, por encima del enlace.
- **Estado** (`EstadoPostulacion`): una sola fuente para tarjetas, ficha, favoritos y panel. Icono de línea de 16 px y texto del color del estado, sin fondo ni borde, alineados con el borde izquierdo del contenido. Cada estado tiene su icono, así no depende solo del color. En la lista del panel de administración va sin color (`neutro`). Nombres: Postulación abierta, Disponible todos los años, Próxima convocatoria, Cerrada, Fechas por confirmar, Información en revisión.
- **Avisos**: `noticeInfo` y `noticeError`. Un error de carga nunca aparece junto al estado vacío.
- **Favoritos**: quitar uno ofrece «Deshacer».

## Catálogo y estados

`/explorar` abre el catálogo completo. `vista=abiertas` limita a la regla de vigencia existente. Filtros, página y vista quedan en la URL; volver desde la ficha conserva la búsqueda. La lectura no requiere sesión; guardar favoritos sí. La búsqueda de texto no distingue tildes ni mayúsculas.

Fechas por confirmar significa calendario no acreditado; Información en revisión señala investigación inconclusa. Ninguna significa descarte. La apertura no se deduce de la probabilidad ni se inventan fechas. Convocatoria cerrada muestra sus fechas para identificar su alcance histórico.

## Do's and Don'ts

- **Sí**: usar tokens y clases de `styles.ts`; mantener paginación, cancelación de consultas, espera de búsqueda, carga, error con reintento y resultados vacíos; mantener campos de texto con estado local para no perder caracteres al actualizar la URL.
- **Sí**: poner `usePageTitle` en cada página.
- **No**: sombras marcadas, degradados decorativos ni paneles que repitan el titular. El único degradado es el velo azul sobre la foto de la portada.
- **Sí** (skill `apple-design`): respuesta inmediata al presionar (`active:scale-[0.97]`, desactivada con reduce motion), tracking negativo en titulares, navbar translúcida.
- **No**: hex sueltos, `gray-*` (usa `slate-*` o tokens), ni «...» en textos.
- **No**: afirmar que una coincidencia con el perfil garantiza la beca.
- **Sí** (skill `mobile-app-ui-design`): acciones principales en la zona del pulgar, valores más destacados que sus etiquetas, estados vacíos con guía y una acción, espaciado múltiplo de 4/8.
