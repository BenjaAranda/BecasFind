# Revisión de becas · 12 de diciembre de 2026

Revisión del catálogo público de producción (512 fichas) pedida en el hilo «Revisar y actualizar todas las becas».

**Estado:** los lotes 2 a 5 se aplicaron en producción desde el PC de Benja, según el reporte de esa sesión (no verificado desde el repo). Lote 4: la primera ejecución la frenó la guardia (33 de 35) porque el lote 2 cambió dos nombres; se corrigieron esos dos nombres en la guardia (commit 3318ef4) y se volvió a ejecutar. Total reportado: 528 fichas en la base (512 públicas), 361 activas, 361 anuales y 188 documentos. Los 528 requisitos que se citaron antes eran un conteo mal planteado; en las 512 públicas hay 30 perfiles de requisitos (`requisitos_perfil`), y así lo reproduce la copia local. De los 12 PDF que quedaban, 11 se leyeron y ninguno cambia nada; queda 1 (Ranquil) sin leer por limitación del visor. Lote 6, aplicado en producción el 13/12 (2 fichas, según el reporte de la sesión del PC, con COMMIT y respaldo previo): enlace oficial y fecha de inicio de la Beca de Atención Económica (UChile), y enlace oficial de la Beca Deportiva UNAB. Probado en copia local después de los lotes 2 a 5: el simulacro no cambia nada, la aplicación cambia 2 fichas, la guardia impide repetirla y la reversión restaura los valores. Archivos: `aplicar_lote6.sql`, `simular_lote6.sql` y `revertir_lote6.sql`. Lote 7 (13/12): desactiva Petorca y Ovalle y agrega el certificado de Beca Ejército. Aplicado en producción el 13/12 desde la sesión del PC, con respaldo previo; la sesión reporta que la tabla de respaldo existe y que Petorca y Ovalle quedaron inactivas. Lote 7b (13/12): quita el duplicado que el lote 7 creó en Beca Ejército. Aplicado con COMMIT tras simulacro, según la sesión del PC (respaldo previo de 1.680.479 bytes). Totales reportados tras el 7b: 528 fichas, 359 activas y 359 anuales. El lote 1 (borrador de 13 fichas, `aplicar_revision_BORRADOR.sql`) está incluido en el lote 2 y no se aplica por separado (sus 13 identificadores aparecen en `aplicar_lote2.sql`). Ver «Lote 7 y lote 7b».

## Resumen

- Se verificaron 19 fichas contra fuentes oficiales leídas en el navegador. De ellas, 13 tienen correcciones listas para el lote, 4 tienen una decisión pendiente y 2 estaban bien.
- Las otras 493 fichas **no están verificadas**. Las banderas automáticas (abajo) muestran dónde están los problemas, pero no reemplazan la lectura de la fuente oficial.
- El hallazgo más visible: 463 fichas tienen la misma descripción corta genérica («Ficha confirmada para el alcance indicado en el detalle…»). No dice qué beca es.
- La marca de convocatoria anual (363 fichas) tampoco está verificada una a una. Solo se revisaron las del lote y las de verificación.

## Método

1. Exportación del catálogo público de producción: lista y detalle de las 512 fichas (requisitos, documentos, fechas, URL).
2. Banderas automáticas sobre cada ficha (`revision_512.csv`, columna `banderas`).
3. Lectura de la fuente oficial en el navegador de Benja para las fichas prioritarias: las 12 abiertas, BMES, UMAG, Los Vilos y las becas de UNAB, UChile, UANDES y JUNAEB.
4. Cambios verificados en `cambios_verificados.csv`, con antes y después de cada campo.
5. Script SQL borrador con respaldo, guardia y reversión. Probado en PostgreSQL 16 local con las 512 fichas. Producción usa PostgreSQL 17, así que conviene repetir la prueba en el mismo motor antes de aplicar.

## Lote propuesto (13 fichas)

| Ficha | Cambios | Fuente oficial |
|---|---|---|
| Beca Socioeconomica UNAB | Fechas 1 al 15 dic 2026, periodo, RSH 70%, texto y documento | unab.cl/servicioestudiante/beca-cursos-superiores |
| Beca Copago UNAB | Igual que la anterior (ver decisión 2) | Igual |
| Beca de Atencion Económica (UChile) | Cierre 15 dic 2026, texto y 5 documentos | uchile.cl/noticias/246596 |
| Beca Ejercito UANDES | Fechas 4 dic 2026 al 7 ene 2027, texto y documentos | admision.uandes.cl/becas/beca-ejercito |
| Beca de Alimentación UANDES | Fechas 19 oct 2026 al 28 ene 2027, texto y documentos | admision.uandes.cl/becas/beca-alimentacion-uandes |
| Beca Armada de Chile UANDES | Fechas 4 dic 2026 al 7 ene 2027, texto y documentos | admision.uandes.cl/becas/beca-armada-de-chile |
| Beca Presidente de la Republica (JUNAEB) | Fechas 1 dic 2026 al 29 ene 2027, PAES 485, texto aclarado (solo renovación) | junaeb.cl |
| Beca Indigena (JUNAEB) | Fechas, RSH 60%, NEM 5,0, documentos | junaeb.cl/becas-junaeb/beca-indigena-bi-educacion-superior |
| Beca de Integración Territorial (BIT) | Fechas, RSH 80%, NEM 5,0, documento | junaeb.cl/becas-junaeb/beca-integracion-territorial-bit-educacion-superior |
| Beca Deportistas Destacados UMAG | URL oficial nueva (antes vacía), documentos | admision.umag.cl/?page_id=3911 |
| Beca Mayor Puntaje PAES UMAG | URL oficial nueva, PAES 810 | admision.umag.cl/?page_id=4099 |
| Beca Pueblos Originarios Magallanes UMAG | URL oficial nueva, documentos | admision.umag.cl/?page_id=4083 |
| Beca Municipal para Estudiantes de Educación Superior Los Vilos | URL nueva, documentos. La fuente es de febrero de 2025: confirma la convocatoria anual, no el calendario 2026 | munilosvilos.cl/?p=58415 |

**Sin cambios (verificadas):** Beca Deportiva UNAB (fechas 1 sep 2026 al 31 ene 2027, según noticia oficial) y Beca UANDES Económica.

Cada ficha del lote guarda el texto anterior en la tabla de respaldo.

## Decisiones pendientes

Estas fichas **no** están en el lote. Benja decide antes de tocarlas.

1. **BPR, tope RSH.** La beca tiene 70% para quienes fueron becados hasta 2022 y 40% desde 2023. La base no puede expresar dos topes. Propuesta: dejar el RSH vacío y explicarlo en el texto.
2. **UNAB, duplicados.** «Beca Socioeconomica UNAB» y «Beca Copago UNAB» son el mismo programa (Beca Cursos Superiores). Propuesta: dejar una sola ficha.
3. **BMES, duplicados.** Hay dos fichas (eaaeaf30 y a45dd673) con la misma beca, que ya no es postulable. Propuesta: dejar una activa y desactivar la otra.
4. **BIT, nombre.** «Beca de Integración Territorial (BIT) — Juan Fernández» sugiere que es solo para Juan Fernández. Cubre 12 zonas. Propuesta: renombrar.
5. **Juan Gómez Millas, cierre.** La app dice 5 nov 2026. La ficha oficial de Ventanilla Única dice 6 nov 2026 a las 14:00. La noticia de la UChile dice que el FUAS se extendió al 5 nov a las 14:00. Propuesta: confirmar en fuas.cl.
6. **Hijos de Funcionarios (UChile).** La rebaja se asigna sola en la matrícula. ¿Debe aparecer como beca con postulación abierta?
7. **Resto de fichas.** Quedan 493 fichas por verificar. Propuesta: lotes de unas 25, primero las de calendario contradictorio (60) y las de URL archivada o vacía (11). Luego las demás.
8. **Descripciones cortas.** 463 fichas tienen la frase genérica. Propuesta: reescribirlas junto con cada lote verificado.

## Banderas en las 512 fichas

Las banderas son pistas, no conclusiones. Cada una tiene que revisarse en la fuente.

| Bandera | Fichas |
|---|---|
| Descripción corta genérica | 463 |
| Sin lista de documentos verificable (texto «No especificado») | 489 |
| Monto no especificado | 136 |
| RSH mencionado en el texto, sin campo estructurado | 308 |
| NEM mencionado en el texto, sin campo estructurado | 228 |
| Calendario contradictorio (abierta o anual, con texto de «convocatoria cerrada») | 60 |
| URL a PDF | 195 |
| URL vacía | 7 |
| URL archivada (web.archive.org) | 4 |
| URL de raíz o con parámetro simple | 1 |

Otros datos:
- La API pública no devuelve el campo PAES (`paesMinimo`), así que no pude revisar PAES en la base de producción.
- Mineduc (Nuevo Milenio, Gratuidad, BAES, Bicentenario, JGM) sigue sin verificar: el portal de Mineduc estuvo fuera de servicio durante la revisión.
- Molina y Panquehue siguen sin fuente oficial 2026. Panquehue tiene una noticia de marzo de 2024.

## Prueba del SQL

Se probó en PostgreSQL 16 local (base UTF-8), cargada con las 512 fichas exportadas:

- Simulacro: termina en ROLLBACK, no cambia nada.
- Aplicación: toca 13 fichas, inserta 26 documentos nuevos y completa los requisitos RSH, NEM o PAES que estaban vacíos. Los conteos quedan en 363 activas y 363 anuales, como antes.
- Guardia: una segunda ejecución se detiene con «ya fue aplicada».
- Reversión: deja las fichas, requisitos y documentos idénticos al estado previo. Solo sube el número de versión de cada ficha, porque cada cambio cuenta como una versión nueva.

Notas técnicas:
- `monto_cobertura` tiene límite de 255 caracteres. La ficha Hijos de Funcionarios pasa de ese límite, por eso está fuera del lote. Si entra, hay que acortar el texto.
- `periodo_postulacion` tiene límite de 400 caracteres.
- Tras revertir, para volver a aplicar hay que borrar antes las tablas `*_respaldo_revision_20261212`.

## Cómo se aplicaría (no ejecutado)

1. Benja confirma por escrito en el hilo.
2. Se hace un respaldo completo de la base de producción.
3. Benja ejecuta el script desde su PC con su clave SSH (Claude no escribe contraseñas).
4. Revisa el conteo final que imprime el script.
5. Si algo sale mal: `revertir_revision_BORRADOR.sql`.

## Archivos

- `revision_512.csv`: las 512 fichas con banderas, fuente y acción propuesta.
- `cambios_verificados.csv`: antes y después de cada campo de las 19 fichas verificadas.
- `aplicar_revision_BORRADOR.sql`: lote de 13 fichas. Termina en ROLLBACK. No aplicado.
- `revertir_revision_BORRADOR.sql`: restaura desde las tablas de respaldo.
- `scripts/`: especificación de los cambios (`spec.py`) y generador (`generar.py`). El generador lee el catálogo exportado, que no está en el repositorio.

## Lote 2 (aprobado por Benja el 12/12/2026 a las 02:17 UTC)

Benja pidió corregir nombres, borrar duplicados, corregir fechas y descripciones cortas, aclarar la UChile y seguir. Esto cambia el lote anterior:

- **Lote 1 incluido.** Las 13 fichas verificadas, más Hijos de Funcionarios (UChile), que queda como convocatoria anual con asignación automática en la matrícula.
- **Nombres.** 45 fichas cambian de nombre: tildes en palabras comunes (Educación, Atención, Ejército, Indígena, Socioeconómica) y en topónimos (Maipú, Tomé, Copiapó, Peñaflor, etc.). La UNAB «Socioeconomica» pasa a «Beca Cursos Superiores UNAB». La BIT pasa a «Beca de Integración Territorial (BIT)».
- **Duplicados desactivados (no borrados).** «Beca Copago UNAB» (misma beca que Cursos Superiores). «Beca de Mantención Educación Superior» (ficha 111, duplicada de BMES). La BMES queda inactiva porque ya no es postulable. Desactivar mantiene las relaciones y permite revertir.
- **Molina.** Hay dos fichas municipales para la misma beca. Se desactiva la genérica (436dd866). La otra (0ae3b7e4) recibe el enlace oficial del municipio (resultados 2026 publicados el 7/05/2026). El calendario 2026 no está confirmado.
- **Calendario contradictorio (60 fichas).** No son contradicciones reales: son becas de convocatoria anual con la convocatoria 2026 ya cerrada. Eso es el estado esperado. No se cambian.
- **Fechas.** Juan Gómez Millas: cierre 6 de noviembre de 2026 a las 14:00, según Ventanilla Única (actualizada el 5/11). Es la fuente oficial más reciente entre las dos que dieron fechas distintas.
- **Descripción corta (512 fichas).** Se deriva de la línea BENEFICIO de cada ficha, cortada en una oración completa cuando pasa de 200 caracteres. Son 8 fichas sin línea BENEFICIO; a esas se les pone «Beneficio no especificado en la ficha.», salvo UANDES Económica y UNAB Deportiva, que tienen texto manual desde la fuente oficial. Detalle en `descripciones_cortas_512.csv`.
- **Límites de columna.** El monto de Hijos de Funcionarios se acortó a 255 caracteres (la columna lo exige).

**Resultado en la base de prueba:** 359 fichas activas y 359 anuales (antes 363; se desactivan 4). Las 512 fichas siguen en el catálogo.

**Archivos del lote 2:**
- `simular_lote2.sql`: termina en ROLLBACK.
- `aplicar_lote2.sql`: termina en COMMIT. No se ha ejecutado en producción.
- `revertir_lote2.sql`: restaura desde las tablas de respaldo completas.
- `cambios_lote2.csv`: 87 cambios de campo, antes y después.
- `descripciones_cortas_512.csv`: descripción corta anterior y nueva de las 512 fichas.

**Prueba:** PostgreSQL 16 local, base UTF-8, con las 512 fichas. Simulacro sin errores, aplicación, guardia de doble aplicación y reversión, que deja fichas, requisitos y documentos idénticos al estado anterior (solo sube el número de versión).

**Pendiente:** aplicar en producción. La clave SSH la escribe Benja, así que la aplicación la corre él desde su PC.

## Verificación en navegador (201 páginas, 225 fichas)

Se abrieron en el navegador de Benja las 201 páginas oficiales de las fichas activas que aún no estaban verificadas. Cubren 225 fichas. El resultado está en `verificacion_navegador_2026_12_12.csv`, una fila por URL.

| Grupo | Fichas | Qué significa |
|---|---|---|
| Página oficial 2026 o general vigente | 85 | La página muestra la beca, su calendario o sus requisitos. Base para los lotes 3 y 4 |
| Noticia de 2026 o sin fecha visible | 11 | Fuente oficial, pero no define el calendario por sí sola |
| PDF que el navegador no pudo leer | 46 | Sin verificar. Hay que abrir el PDF por otra vía |
| Fuente de 2025 o anterior | 38 | Desactualizada. No sirve para el calendario 2026 |
| Sin abrir, error o sin contenido útil | 45 | Incluye 404, 503, redirección a la portada, acceso denegado y el portal de Mineduc fuera de servicio |

Notas:
- Dos sitios negaron el acceso (dcr.uct.cl y muniaysen.gob.cl). No se reintentó.
- Quillota redirigió a su portada, y BCN no cargó el texto de la norma.
- Los datos de RSH, NEM y documentos de cada página se anotaron tal como aparecen en el extracto. Donde la página remite a un PDF o a un enlace, la anotación dice «no extraído».

## Lote 3 (27 fichas, solo fechas y periodos)

Corrige fecha de inicio, fecha de cierre o texto del periodo, pero solo cuando la página oficial lo dice de forma explícita. No toca nombres, descripciones, requisitos ni documentos. Script: `scripts/lote3.py`. Cada cambio, con su fuente, está en `cambios_lote3.csv`.

Ejemplos:
- Beca Municipal de Educación Superior de Rinconada: postulación presencial en DIDECO del 13 al 20 de mayo de 2026.
- Beca Andrés Bello (UChile): admisión 2027, postulación del 4 al 28 de enero de 2027.
- Beca Universidad de Chile (BUCH): admisión 2027, postulación del 21 de septiembre al 30 de octubre de 2026.
- Beca Municipal de Punitaqui: postulación del 2 de marzo al 29 de mayo de 2026.

**Fichas que no entran (10)**, porque el nombre o las fechas no coinciden con la página oficial:

| Ficha (id corto) | Motivo |
|---|---|
| Cerro Sombrero (6fc9b420) | La página citada es de la beca Primavera |
| Petorca (75e2f5b1) | El nombre dice «Mantención» y la página es de Educación Superior. Las fechas de la base (14 al 21 de octubre) sí coinciden con la página, pero la identidad queda dudosa |
| San Rosendo (23278ac1) | Nombre «Devolución de Matrícula»; la página dice «Beca de Apoyo en Gastos Estudiantiles» |
| Bulnes (8ad49966) | Nombre «Transporte»; la página dice «Beca de Estudios 2026» |
| Cañete (1d6ba3fc) | El nombre dice 2025 |
| UACh Laborancia (4c9c4533) | Las fechas de la base (3 al 21 de agosto) sí coinciden con la página de la beca de estímulo. No hay cambio de fechas; ver lote 4 |
| Sagrada Familia (9b4b7934) | Base del 10 al 31 de julio; el artículo dice 13 de julio |
| Cunco (66adbcf6) | Base del 6 al 30 de abril; la página se publicó el 30 de marzo |
| Imda (c7a19c94) | Base del 19 al 23 de octubre; la página no muestra fechas |
| UANDES NEM (dab03438) | Base del 11 de agosto al 11 de septiembre; la página no muestra fechas |

Decisión para Benja: si conoce la fuente correcta de alguna de estas diez, se agrega en una tanda nueva. Si no, quedan como están.

**Prueba (PostgreSQL 16 local, base con las 512 fichas):**
- Simulacro: termina en ROLLBACK y no cambia nada.
- Aplicación: cambian 27 fichas, cada una con una versión nueva.
- Guardia: una segunda aplicación se detiene con «ya fue aplicado».
- Reversión: deja fechas y periodos idénticos al estado previo.

**Orden con el lote 2:** los dos lotes tocan las mismas 27 filas, pero en columnas distintas (el lote 2 cambia nombre y descripción; el lote 3, fechas y periodo). Se pueden aplicar en cualquier orden. Si se revierten los dos, revertir primero el lote 3. Si se revierte el lote 2 con el lote 3 aplicado, se deshacen también las fechas del lote 3.

**Archivos del lote 3:** `aplicar_lote3.sql` (termina en COMMIT), `simular_lote3.sql` (termina en ROLLBACK), `revertir_lote3.sql`, `cambios_lote3.csv` y `scripts/lote3.py`. No se ha ejecutado en producción.

**Caveat de motor:** producción usa PostgreSQL 17 y las pruebas se hicieron en PostgreSQL 16. Antes de aplicar conviene repetir el simulacro en el mismo motor.

## Lote 4 (35 fichas: RSH, NEM y documentos)

Carga requisitos RSH y NEM, y listas de documentos, leídos de las páginas oficiales revisadas en el navegador. No toca nombres, fechas, estados ni descripciones, y no cambia la versión de las fichas. Script: `scripts/lote4.py`, con los datos en `scripts/lote4_datos.json`. Cada ficha, con su fuente y su nota, está en `cambios_lote4.csv`.

De las 83 fichas de esas páginas, 38 tenían algún dato cargable. Tres se excluyeron por identidad dudosa, y 35 entran:
- Petorca (75e2f5b1): la ficha se llama «Mantención» y la página es de educación superior.
- Ovalle (55a8c454): la página es de un concejo municipal, no de la beca de la ficha.
- Santo Tomás, Beca Familiar (ea8f47d1): la página es del descuento para hermanos.

Las otras 45 quedan sin cambios: la página no da RSH, NEM ni documentos, es una página general, o el contenido está detrás de un enlace que no se abrió.

**Reglas aplicadas:**
- RSH: el tramo superior que dice la página. «Hasta 60%» se guarda como 60.
- NEM: solo con un único umbral. Si la página da dos (uno para egresados de 4.º medio y otro para quienes ya cursan educación superior), queda vacío, igual que en el criterio de las becas BPR. El promedio universitario no es NEM.
- Documentos: la lista se reemplaza solo si la página la da completa. Si dice «etc.» o remite a un reglamento, no se carga. Los documentos «si corresponde» quedan como no obligatorios.
- PAES: no se cargó ninguno. La tabla de puntajes de UANDES PAES no se extrajo.

**Ejemplos:**
- Beca Municipal de Educación Superior de Cerro Navia: RSH 60 y lista de 9 documentos.
- Beca Municipal Estudiantil de Galvarino: RSH 60, con certificado de nacimiento, cartola del RSH y certificado anual de notas.
- Beca Municipal de Educación Superior de Futaleufú: RSH 70. La recepción de documentos cerró el 27 de marzo de 2026.

**Casos a revisar:**
- Beca Universidad de Chile (c8d21ab3): ya tenía RSH 90 y cinco documentos en la base. La página no da RSH, así que se conserva el 90, y su NEM de 6.0 coincide. Sus documentos no se reemplazan porque la página no da una lista.
- INACAP, Beca Deportista Destacado: los documentos vienen de un texto de 2025.
- UANDES NEM: el NEM depende de cada carrera, y la tabla no se extrajo. La página también menciona un promedio PAES 2026 de 660 puntos, que no se carga por ambigüedad.
- Algarrobo: dos fichas comparten la misma página y reciben la misma lista de documentos. Una parece duplicada.
- Longaví: el contenido está detrás de un enlace que no se abrió. Cunco: la página solo muestra el título. Sin datos en ambas.
- Varias convocatorias 2026 ya cerraron (Galvarino, Futaleufú, La Unión, Chonchi y Collipulli). Sus requisitos son de la convocatoria 2026 y habrá que actualizarlos en la siguiente.

**Corrección al lote 3:** Petorca y Laborancia no necesitan fechas nuevas, porque la base ya tiene las fechas que confirma la página oficial. Petorca sigue fuera por identidad. Laborancia (4c9c4533) tiene fechas del 3 al 21 de agosto de 2026, confirmadas por dae.uach.cl, pero su texto de periodo dice «Último proceso conocido». Si Benja lo quiere, se cambia por «Postulación del 3 al 21 de agosto de 2026» en una tanda pequeña.

**Prueba (PostgreSQL 16, base con las 512 fichas y el lote 2 aplicado):**
- Simulacro: termina en ROLLBACK, y la huella de requisitos, documentos y fichas no cambia.
- Aplicación: los requisitos pasan de 9 a 24, y los documentos de 15 a 161.
- Guardia: una segunda aplicación se detiene con «ya fue aplicado».
- Reversión: restaura exactamente el estado previo (la huella coincide).

**Orden:** los nombres de la guardia coinciden con la base con el lote 2 aplicado. Aplicar el lote 2 antes que el lote 4.

**Archivos del lote 4:** `aplicar_lote4.sql` (termina en COMMIT), `simular_lote4.sql` (termina en ROLLBACK), `revertir_lote4.sql`, `cambios_lote4.csv`, `scripts/lote4.py` y `scripts/lote4_datos.json`. No se ha ejecutado en producción. Aplica el mismo caveat de PostgreSQL 17 que el lote 3.

## Lote 5 (149 fichas inactivas y decisiones de Benja)

Revisa las 149 fichas inactivas (`estado_activa = false`) contra sus páginas oficiales, noticias y PDF, y aplica las decisiones de Benja del 12/12 a las 16:37 UTC. Script: `scripts/lote5.py` (versión 2). Cada URL, con su decisión y su nota, está en `verificacion_inactivas_lote5.csv`. Los cambios exactos están en `cambios_lote5.csv`.

**Cambios (4 fichas):**
- **Lampa, Beca de Arancel Municipal (8e7ebac6), inactiva:** cierre 28/07/2026 y periodo «Postulación hasta el 28 de julio de 2026.». Sigue inactiva porque el cierre ya pasó.
- **Laborancia UACh (4c9c4533), activa:** periodo «Postulación del 3 al 21 de agosto de 2026.». Reemplaza «Último proceso conocido… Suele abrirse cada año en fechas parecidas», porque esa última frase no viene de la fuente. Las fechas ya estaban bien.
- **Andacollo, Beca Ignacio Domeyko (711ab725), y Coquimbo, Beca de Mantención Municipal (27af4caf):** activas como convocatoria anual, por decisión de Benja («disponible todos los años»). Periodo según la página: Andacollo, desde el primer día hábil de abril hasta el último día hábil de mayo; Coquimbo, hasta el 28 de febrero. No tienen fechas de un año concreto porque las páginas no lo dan. La noticia de Coquimbo no trae año.

**Sin cambio por decisión de Benja:** Medicina UDD, admisión directa (0db85f64). La ficha es admisión directa para hijos de funcionarios y la página es la vía general de Medicina 2027.

**Resultado por URL y por ficha:**

| Decisión | URL | Fichas |
|---|---|---|
| Cambio aplicado | 3 | 4 |
| Ya coincide con la fuente | 6 | 8 |
| Sin cambio | 64 | 71 |
| Identidad dudosa (Torres del Paine y Catemu) | 2 | 2 |
| PDF sin cambio por nombre (documento de 2025 o anterior, o cuenta pública) | 50 | 54 |
| PDF pendiente de lectura (Ranquil) | 1 | 1 |
| PDF no legible en el navegador | 4 | 4 |
| No accesible (proxy, 404 o certificado) | 4 | 4 |
| Sin URL (Panquehue) | 0 | 1 |
| **Total** | | **149** |

Ya coincidían: Muniteodoro (2), Providencia (1), San Joaquín (2), Contulmo (1), y dos PDF leídos: Melipilla (0f07eea8, 16/03 al 17/04/2026) y Puerto Saavedra (4d8e556f, 30/04 al 15/05/2026). Sin cambio: páginas generales, noticias de años anteriores, o páginas sin fechas 2026 ni 2027. Guaitecas responde 404 y se registró como sin cambio.

**PDF: qué se leyó.** Benja dijo «lee los PDF si hace falta». Resultado de las lecturas:
- **Coinciden con la ficha:** Melipilla y Puerto Saavedra (calendario de la convocatoria 2026).
- **No convocan 2026 ni 2027:** Carahue (requisitos 2025), Chimbarongo (formulario sin fecha), Colina (decreto de 2024), Parral (acto de presupuesto 2014), Concón (decreto de 2015), Retiro (auditoría de 2022), Osorno (acta de enero de 2024) y María Elena (cuenta pública 2015).
- **Identidad dudosa, sin cambio:** Torres del Paine (el PDF es la beca para hijos de trabajadores comunales, con postulación del 21/02 al 22/04 y sin año) y Catemu (el PDF es el reglamento de una residencia, no la beca).
- **Solo portada:** cuenta pública de Combarbala (273 páginas) y compilado de redes sociales de UCSC (86 páginas, diciembre de 2024). No convocan.
- **Parcial, sin leer:** Ranquil. La guía 2025 de becas de Ñuble e Itata tiene la sección, pero el visor del navegador no dejó leer las fechas.
- **No accesibles:** Calle Larga (el proxy rechazó la navegación) y Las Cabras (el navegador rechaza su certificado TLS). No se desactivó ninguna verificación.
- **Descartados por el nombre sin abrirlos (50 enlaces, 54 fichas):** documentos con año 2025 o anterior en el archivo, y cuentas públicas. No acreditan convocatoria 2026 ni 2027.

**Prueba (PostgreSQL 16, base con las 512 fichas):**
- Simulacro: termina en ROLLBACK y no cambia nada.
- Aplicación: cambia las 4 fichas. Las activas pasan de 363 a 365.
- Guardia: una segunda aplicación se detiene con «El lote 5 ya fue aplicado».
- Reversión: restaura el estado anterior (vuelve a 363 activas).

**Archivos del lote 5:** `aplicar_lote5.sql` (termina en COMMIT), `simular_lote5.sql` (termina en ROLLBACK), `revertir_lote5.sql`, `cambios_lote5.csv`, `verificacion_inactivas_lote5.csv` y `scripts/lote5.py`. No se ha ejecutado en producción.

**Orden de aplicación en producción (lo corre la sesión del PC de Benja):** lote 2, después lote 3, lote 4, lote 5, lote 6, lote 7 y lote 7b. El lote 4 necesita que el lote 2 esté aplicado antes, y el lote 7b necesita que el lote 7 esté aplicado antes. Antes de cada lote, respaldo completo de la base.

**Lote 7 y lote 7b (Beca Ejército y desactivaciones).** Lote 7: desactiva Petorca (75e2f5b1) y Ovalle (55a8c454) con `estado_activa` y `convocatoria_anual` en false, sin borrarlas, y agrega el certificado de la Dirección de Bienestar a Beca Ejército UANDES (d12d90d3). Resultado esperado: 359 activas y 359 anuales. El lote 2 ya tenía un certificado casi igual para esa beca (`aplicar_lote2.sql`); la guardia del lote 7 solo revisaba el texto nuevo, así que creó un duplicado. Lote 7b: su guardia exige exactamente una fila del duplicado y una del original; borra solo la fila del duplicado y conserva la del lote 2. Probado en PostgreSQL 16 sobre una copia (lotes 2 a 7 y luego 7b): el simulacro no deja cambios, la aplicación borra una fila, la guardia impide repetirla y la reversión restaura el duplicado. Archivos: `aplicar_lote7b.sql`, `simular_lote7b.sql` y `revertir_lote7b.sql`. La reversión solo se ejecuta si Benja la pide.

**Estado (13/12, según la sesión del PC; no verificado desde el repo):** lote 7 aplicado con COMMIT. Lote 7b: simulacro sin cambios (ROLLBACK), luego aplicación con COMMIT, que borró 1 fila. Beca Ejército UANDES queda con 2 documentos obligatorios: el formulario de admision.uandes.cl y el certificado del lote 2.

**Decisiones pendientes resueltas el 13/12 con el criterio del proyecto** (sin fuente oficial propia no se publica como vigente; no se borra; duplicados solo con evidencia positiva):
- Petorca (75e2f5b1): identidad dudosa. Se desactiva en el lote 7 (estado_activa y convocatoria_anual en false). Se conserva la ficha.
- Ovalle (55a8c454): la página pertenece a otro concejo. Se desactiva en el lote 7.
- Beca Ejército UANDES: se agrega el certificado de la Dirección de Bienestar como documento obligatorio (lote 7). Fechas 4/12/2026 a 7/1/2027 confirmadas. Error del lote 7: el lote 2 ya tenía un certificado equivalente, así que el lote 7 dejó dos. El lote 7b elimina solo el duplicado.
- Beca Armada de Chile UANDES: fechas 4/12/2026 a 7/1/2027 y enlace confirmados; sin cambio, porque la página no lista documentos.
- BPR: el RSH ya está vacío, porque la beca tiene dos topes según la fecha de beneficio. Sin cambio.
- Teodoro: dos umbrales de NEM. Sigue sin cargar NEM. Sin cambio.
- Algarrobo: posible duplicado sin evidencia positiva individual. Sin cambio.
- Ranquil: queda inactiva, sin fuente leída. Sin cambio.
- Calle Larga y Las Cabras: sin fuente legible desde el navegador de Benja. Sin cambio hasta que él las revise desde su red.

## Verificación de estado (13/12)

Referencia: copia local en PostgreSQL 16 con la revisión previa a los lotes, a la que se aplicaron los lotes 2, 3, 4, 5, 6, 7 y 7b en ese orden, cada uno con código de salida 0. El archivo `verificar_estado.sql` es de solo lectura y calcula conteos y una huella (md5) de las 512 fichas públicas. Resultado de la copia:

`512 fichas | 359 activas | 359 anuales | 188 documentos | huella e9825d6d1e9a8a6cd2748057032c2e51`

Una ficha sin fila en `requisitos_perfil` cuenta como sin requisitos (booleanos en false). Con esa regla, la copia de referencia y producción deben dar la misma huella.

Si producción devuelve esa misma línea, su contenido coincide con lo que dicen los lotes del repo. Esta verificación queda pendiente hasta que la sesión del PC la ejecute.

**Estado de revisión de las 512 fichas públicas** (según los archivos del repo):
- 217 con revisión de datos contra fuente oficial: 68 activas (verificadas en los lotes 1, 3 y 4) y las 149 inactivas (lote 5). Entre las activas están las becas abiertas revisadas el 13/12: Beca Ejército UANDES, Beca Armada de Chile UANDES, Beca de Alimentación UANDES, Beca Deportiva UNAB y Beca Hijos de Funcionarios.
- 127 activas con solo enlace comprobado: 104 abren y muestran el nombre; 16 con nombre por revisar; 7 en que la página no nombra la beca.
- 168 activas sin revisar contra fuente oficial.

Lote 5: 11 de 12 PDF leídos; Ranquil queda sin leer por limitación del visor.

**Resultado de la comparación con producción (13/12, solo lectura, sesión del PC):**
- Coinciden los conteos (512 fichas, 359 activas, 359 anuales, 188 documentos) y las fechas, estados, enlaces, nombres y requisitos que tocan los lotes.
- La huella total no coincide con la copia de referencia, y no sirve como prueba: la copia local tiene `descripcion_larga` más corta que producción en la mayoría de las fichas. Producción conserva el texto que tenía antes del lote 2 (la tabla de respaldo de producción lo confirma), y ningún lote lo cambia. La copia de referencia no reproduce ese texto, así que la comparación válida es campo por campo contra lo que cada lote cambia.
- Las siete fichas con diferencias en documentos tienen los mismos conteos y la misma longitud total en ambos lados. La diferencia de md5 viene del orden de las filas (collation), no del contenido.
- Lote 7c (16 descripciones con CRLF): aplicado en producción con COMMIT; ninguna descripción conserva `\r`.
