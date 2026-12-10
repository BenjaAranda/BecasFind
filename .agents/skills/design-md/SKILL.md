---
name: design-md
description: Leer, escribir o actualizar el DESIGN.md de BecasFind con el formato de awesome-design-md (tokens en front matter YAML + prosa). Úsala antes de crear o cambiar una pantalla, al definir colores, tipografía, espaciado o componentes, o cuando se pida "documentar el diseño" o "sistema de diseño".
license: MIT (ver LICENSE.txt). Formato y referencia tomados de https://github.com/VoltAgent/awesome-design-md
---

# DESIGN.md para BecasFind

`DESIGN.md` (raíz del repo) es el contrato visual que leen los agentes antes de tocar la interfaz, igual que `AGENTS.md` es el contrato de arquitectura. Esta skill adopta el formato de la colección awesome-design-md.

## Reglas del proyecto (tienen prioridad)

1. La identidad autorizada es institucional: azul y blanco, sans-serif, bordes discretos, controles sobrios. No se presenta como organismo del Estado ni imita la marca de otra empresa o institución.
2. Los valores autorizados (azul #0b3c75, secundario #375b80, bordes #dbe3ed, fondos #ffffff/#f8fafc) no se cambian sin autorización explícita de Benja. La referencia de esta carpeta sirve para estructura y criterio, nunca para copiar colores, tipografías o marca.
3. Las decisiones de `AGENTS.md` y del propio `DESIGN.md` mandan sobre esta skill.

## Formato

Un DESIGN.md tiene dos partes:

1. **Front matter YAML** con tokens con nombre: `colors`, `typography` (familia, tamaño, peso, interlineado), `rounded`, `spacing` y, si aplica, `components` (cada componente referencia tokens: `{colors.primary}`).
2. **Prosa** con estas secciones, en este orden:
   - `## Overview`: carácter del producto y 5–7 características clave.
   - `## Colors`: cada token con su rol (marca, superficies, texto, semánticos/estados).
   - `## Typography`: familia, tabla de jerarquía (token, tamaño, peso, interlineado, uso) y principios.
   - `## Layout`: unidad base, escala de espaciado, contenedores, breakpoints, tamaño mínimo táctil.
   - `## Elevation & Depth` y `## Shapes`: sombras y radios permitidos.
   - `## Components`: botones, tarjetas, campos, navegación, etiquetas de estado; cada uno con sus tokens y estados (hover, focus-visible, disabled).
   - `## Do's and Don'ts`.

Ver `references/nerdwallet.DESIGN.md` como ejemplo completo: es un comparador de productos financieros, el caso más parecido a un catálogo de becas (tablas densas, etiquetas, una sola acción primaria, casi sin sombras).

## Cómo usarla

- **Antes de escribir UI**: lee `DESIGN.md` y usa solo sus tokens. Si un valor no existe, no lo inventes en un componente: propón el token en DESIGN.md primero.
- **Tokens en código**: cada token de color, radio y tipografía debe existir también en `frontend/src/index.css` dentro de `@theme` (Tailwind v4), con el mismo nombre. Los componentes usan las clases generadas (`bg-primary`, `text-ink`, `border-hairline`), no hex sueltos (`bg-[#0b3c75]`).
- **Al cambiar el diseño**: actualiza en el mismo cambio el front matter, la prosa y `@theme`. Si cambia un valor autorizado, pide autorización y registra la fecha y la decisión.
- **Revisión**: después de escribir UI, corre la skill `web-design-guidelines` sobre los archivos cambiados.
