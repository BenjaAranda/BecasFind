# Revisión de becas · 12 de diciembre de 2026

Revisión del catálogo público de producción (512 fichas) pedida en el hilo «Revisar y actualizar todas las becas».

**Estado:** nada se ha aplicado a producción. El lote propuesto (13 fichas) está probado en una base local, pero espera la confirmación escrita de Benja.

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
