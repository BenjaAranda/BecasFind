# Contexto operativo de BecasFind

## Reconsulta del catálogo completo — 3 de noviembre de 2026

Producción conciliada por API sin sesión: 528 UUID, 11 abiertas, 133 cerradas, 282 con fechas por confirmar y 102 en revisión. Se reconsultaron las 102 por institución y modalidad. El acta de La Serena acredita que las fichas 33 y 297 representan la misma modalidad histórica SIPEE. La Universidad de Chile confirma el término en 2019 del convenio con Hualañé (362). Se conservan UUID y originales. El expediente y las dos colas están en `documentacion/auditoria_corpus/procesados/reconsulta_catalogo_2026_11_03/`. Las aclaraciones preparadas para 33, 297 y 362 no se aplicaron: la revisión del 4 de diciembre (`revision_catalogo_2026_12_04/`) descarta 297 y 362 del catálogo público y conserva 33.

## Aclaraciones públicas para 102 fichas — 3 de noviembre de 2026

Las 102 fichas en revisión muestran una aclaración individual en su detalle. La API pública confirmó cada texto por UUID y preservó las 528 fichas. Informe y recibo: documentacion/auditoria_corpus/procesados/seguimiento_incertidumbres_31_2026_11_02/PUBLICACION_ACLARACIONES_102.md y verificacion_aclaraciones_102.json. La cola de evidencia sigue en incertidumbres_102.csv.

## Constitución conciliada en catálogo — 3 de noviembre de 2026

La ficha 357 muestra el cierre oficial del 3 de mayo de 2026 y cobertura de 100.000 o 200.000 pesos según el lugar de estudios. Se conservan las 528 fichas y los UUID. Catálogo comprobado: 133 cerradas, 11 abiertas, 282 con fechas por confirmar y 102 en revisión.

Cola vigente: documentacion/auditoria_corpus/procesados/seguimiento_incertidumbres_31_2026_11_02/incertidumbres_102.csv. Evidencia, límites y aplicación: documentacion/auditoria_corpus/procesados/seguimiento_incertidumbres_31_2026_11_02/RECONSULTA_2026_11_03.md y verificacion_constitucion_357.json. Las cifras de los cortes siguientes son históricas.

## Seguimiento de 31 fichas aplicado — 2 de noviembre de 2026

**31 seguimientos individuales, siete fichas modificadas y cinco dictámenes precisados**: Paine (51/378) y UDD NEM (158) sin calendario publicado; UANDES Funcionario (331) y Armada (376) con anuncio de postulaciones cerradas. Los Muermos (127) incorpora reglamento histórico de 2022 sin extrapolarlo; Constitución (357) corrige su enlace municipal. Quedan **103 inconclusas**: 26 de esta tanda y 77 no reconsultadas aquí. Siete consultas limitadas: 218, 231, 240, 248, 312, 513, 515. No se declara concluida la investigación.

Catálogo público verificado: **528 fichas; 11 abiertas, 132 cerradas, 282 fechas por confirmar y 103 en revisión**. Cero activaciones/eliminaciones. 528 UUID y originales conservados; 521 filas ajenas y 13 tablas idénticas. Respaldo/restauración de 14 tablas aprobados. El intento inicial de renombrado de Paine se revirtió por restricción única; el bloque aplicado conserva nombres. Solo se actualizó el recurso backend de 103 UUID; clases/dependencias y temporizador FUAS sin cambios.

Fuente vigente: `documentacion/auditoria_corpus/procesados/seguimiento_incertidumbres_31_2026_11_02/INFORME.md`, `avance.json`, `inventario_466.json`, `incertidumbres_103.csv`, `revision_31.csv` y `consultas_limitadas_7.csv`.

- [x] Documentar 31 seguimientos y aplicar/verificar siete correcciones sustentadas.
- [ ] Resolver las 103 incertidumbres según el campo y límite individual; no sustituir evidencia faltante por probabilidad.
- [ ] Recuperar fuentes suficientes para las siete consultas limitadas actuales y reconsultar las otras 77 inconclusas.

No repetir los SQL aplicados de 54, 96 o siete ni ejecutar el intento revertido. Ante nueva evidencia, nuevo bloque con respaldo y guardas. P13/P14 y promoción a producción no iniciadas. Los encabezados siguientes son cortes históricos.

## Incertidumbres: tanda de 96 aplicada — 2 de noviembre de 2026

Aplicadas y verificadas **96 fichas adicionales**: nueve dictámenes precisados y 87 inconclusos; ocho consultas limitadas por acceso o recuperación parcial. Las 150 reabiertas tienen ahora notas de reconsulta (54 + 96): **42 dictámenes precisados y 108 inconclusos**. Esto no significa que todas las convocatorias actuales estén leídas o que todos los campos estén resueltos.

Catálogo verificado: **528 fichas; 11 abiertas, 132 cerradas, 277 fechas por confirmar y 108 en revisión**. Cero activaciones/eliminaciones en esta tanda. 528 UUID y originales conservados; 432 fichas y 13 tablas ajenas idénticas, respaldo/restauración de 14 tablas aprobado. Solo se publicó el recurso backend de 108 UUID; clases y dependencias idénticas. Temporizador FUAS de siete UUID sin cambios.

Fuente vigente: `documentacion/auditoria_corpus/procesados/reconsulta_incertidumbres_96_2026_11_02/INFORME.md`, `inventario_466.json`, `avance.json`, `incertidumbres_108.csv` y `consultas_limitadas_8.csv`. No repetir el SQL de 96 ni el de 54; no regenerar expedientes aplicados con borradores de `tmp/`. P13/P14 y promoción a producción no iniciadas.

- [x] Aplicar y verificar las 96 notas/correcciones, preservando UUID y originales.
- [x] Precisar cinco adjudicaciones 2026, Talcahuano sin cupos y calendario cerrado de Tucapel y prestaciones publicadas de Huasco/Monte Patria.
- [ ] Recuperar fuentes actuales suficientes para las ocho consultas limitadas (68, 202, 218, 240, 248, 312, 357, 463).
- [ ] Resolver los campos sustentables de las 108 inconclusas según su límite individual; conservar desconocidos y contradicciones cuando no haya prueba pública suficiente.

Los encabezados siguientes conservan cortes históricos y no sustituyen este estado.

## Incertidumbres: primer bloque de 54 aplicado — 2 de noviembre de 2026

Investigación reabierta sobre 150 fichas: **54 con nueva revisión individual; 33 dictámenes precisados y 21 inconclusos; 96 sin nueva revisión individual todavía**. Aplicadas y conciliadas las 54; tres activaciones (Nuevo Milenio II y dos fichas BEA Mineduc) con cierre automático FUAS del 05/11/2026 a las 14:00 de Santiago. Catálogo comprobado: **528 fichas; 11 abiertas, 131 cerradas, 269 fechas por confirmar y 117 en revisión**. Cero eliminaciones y 528 UUID preservados.

Fuente vigente: `documentacion/auditoria_corpus/procesados/resolucion_incertidumbres_150_2026_11_02/INFORME.md`, `inventario_466.json`, `avance.json`, `sin_reconsulta_96.csv` e `incertidumbres_117.csv`. Las cifras de las secciones anteriores son históricas. No repetir el SQL de 54 ni regenerar el expediente aplicado con los borradores de `tmp/`. Los 33 dictámenes precisados no significan 33 fichas sin incógnitas. P13/P14 no iniciadas.

- [x] Aplicar y comprobar el bloque de 54 con respaldo/restauración de 14 tablas y originales conservados.
- [ ] Reconsultar individualmente las 96 restantes y continuar con las contradicciones de las 21 inconclusas de este bloque.
- [ ] Completar la petición de resolver todas las incertidumbres sustentables; conservar explícitamente los datos que la fuente no publique.

Los apartados siguientes conservan los cortes anteriores y no sustituyen el estado de este encabezado.

## Vigencia: revisión de las 177 restantes aplicada — 1 de noviembre de 2026

**177 dictámenes individuales completados y publicados: 27 precisados y 150 inconclusos.** Cero fichas de esta tanda sin dictamen; las incógnitas de las 150 permanecen explícitas. Cohorte general: 466 dictámenes; 4 con cierre confirmado no vencido, 76 cerradas identificadas, 98 calendarios por modalidad, 138 sin calendario publicado y 150 inconclusas. No equivale a confirmar 466 convocatorias actuales ni a agotar toda fuente posible.

Fuente vigente: `documentacion/auditoria_corpus/procesados/cierre_vigencia_177_2026_11_01/INFORME.md`, `inventario_466.json`, `dictamenes_177.csv` e `inconclusas_150.csv`. Catálogo público comprobado: **528 fichas; 8 abiertas, 121 cerradas, 249 fechas por confirmar y 150 en revisión**. Cero activaciones/eliminaciones. Se conservaron todos los UUID y textos anteriores; 177 fichas distintas anotadas y una aclaración posterior de Río Verde, 178 operaciones. Los dos bloques tienen respaldo y restauración aislada comprobados; **no repetir los SQL**. Código y frontend conservados; recurso backend de 150 UUID actualizado en la misma preview. P13/P14 y promoción a producción no iniciadas.

- [x] Revisar la tanda de 177 y documentar por ficha hallazgo, límite y fuentes.
- [x] Aplicar y conciliar siete calendarios cerrados, ocho coberturas y las notas de los 177 dictámenes.
- [x] Comprobar los 177 detalles públicos, listado de 528, búsqueda, filtro de institución y conservación de originales.
- [x] Conciliar coincidencias 131/503 y 175/508 en `conciliacion_variantes.json`; conservar fichas, UUID y favoritos.
- [x] Cerrar el recorrido de esta tanda; las 150 incógnitas quedan como resultado inconcluso documentado, sin activación por probabilidad.

Los apartados siguientes son antecedentes históricos y no sustituyen los conteos anteriores. Reabrir una inconclusa únicamente con una fuente oficial específica nueva o un alcance autorizado nuevo.

## Seguimiento vigente — 1 de noviembre de 2026

Revisión individual de 62 universitarias/nacionales: diez dictámenes precisados y aplicados; 52 conservan resultado inconcluso. Quedan **177 inconclusas** de la cohorte de 466 (52 de este bloque y 125 municipales sin reconsulta en esta tanda). No se acreditaron nuevas solicitudes abiertas; cero activaciones o eliminaciones. Fuente vigente del seguimiento: `documentacion/auditoria_corpus/procesados/seguimiento_vigencia_62_2026_11_01/INFORME.md`, `inventario_466.json`, `avance.json` e `inconclusas_177.csv`. La instantánea del 30/10 es histórica y permanece intacta.

Aplicadas diez correcciones con respaldo/restauración y guardas: UTA alimentación, PAES UTA (incluye 1000 puntos y asignación automática), alcance 2026 de cuatro UAI, mérito UCSH, excelencia UAH, articulación INACAP y continuidad IPCHILE. 528 UUID conservados; 518 filas idénticas. Catálogo comprobado el 01/11: **8 abiertas, 114 cerradas, 229 fechas por confirmar y 177 en revisión**. El único cambio de fuente backend es el recurso de clasificación de 177 UUID. Frontend y preview conservados; no iniciar P13/P14 ni repetir el SQL aplicado.

- [x] Contrastar y documentar las 62; aplicar y conciliar diez correcciones.
- [x] Tarea histórica atendida en el expediente vigente de 177; permanecen 150 conclusiones inconclusas documentadas.
- [x] Coincidencias documentadas en la conciliación vigente; UUID y favoritos conservados.

Los apartados siguientes conservan los antecedentes y cortes anteriores.

Actualizado el 30 de octubre de 2026. Fuente de trabajo: `PLAN_MEJORAS.md`; detalles y evidencia: `infra/P12_DESPLIEGUE.md`. Este chat asume P12 por petición del usuario. No coordinar escrituras concurrentes ni repetir lo aplicado.

## Auditoría de vigencia: corte final

Auditoría de vigencia cerrada al corte documental del 30/10 con resultados inconclusos conservados: 466 dictámenes; 4 con cierre no vencido, 68 cierres de convocatorias identificadas (incluidas históricas), 88 calendarios por modalidad, 119 sin calendario publicado en el expediente y 187 inconclusas. No equivale a investigación exhaustiva de todas las fuentes ni a 466 confirmaciones actuales. Fuente vigente: documentacion/auditoria_corpus/procesados/auditoria_vigencia_corte_2026_10_29/INFORME_CIERRE.md, inventario.json y avance.json. Aplicados y conciliados 56 cambios (54 calendarios cerrados y dos activaciones: 255/327); no repetir los SQL. Todos los UUID conservados. Web verificada: 528 fichas; 8 abiertas, 112 cierres vencidos, 221 fechas por confirmar y 187 en revisión. BUCH cerró por su temporizador el 30/10 a las 12:00. Backend con recurso de 187 UUID actualizado; frontend 719646b conservado. No iniciar P13/P14.

## Estado actual

Tanda final de las 19 terminada el 29/10 por petición expresa: 19 dictámenes INCONCLUSA, cero confirmaciones nuevas y cero sin dictamen. En 17 afecta cobertura actual; en dos, identidad (Rauco y San Pedro de la Paz). Resultado individual publicado al inicio de cada detalle y verificado. Fuente vigente: documentacion/auditoria_corpus/procesados/correccion_campos_2026_10_28/RESULTADO_FINAL_19.md y dictamenes_finales_19.json. Los 19 se conservan en casos_inconclusos_actuales.csv; pendientes_documentales_actuales.csv y pendientes_tipo.csv quedan vacíos para esta tanda. No confundir cierre del dictamen con datos confirmados ni con cierre de la auditoría de 466. No repetir búsquedas ya agotadas salvo nueva fuente específica. No repetir SQL: 19 textos añadidos sin perder el contenido previo; categorías, UUID, fechas y activación conservados. Total 523 fichas distintas modificadas en las entregas anteriores; la numeración de lotes no son fases. No iniciar P13/P14.

- P04 cerrada: 568 candidatas; 526 esenciales; dos completas; 40 exclusiones editoriales; cero pendientes editoriales. Los 23 descartes del último cierre son por evidencia insuficiente, no por falsedad.
- P12 operativamente completada en preview: Oracle y Vercel conectados; HTTPS/CORS/reinicio comprobados; Gmail habilitado y recuperación real aprobada; recorridos públicos, ADMIN y STUDENT aprobados. Verificación final de GitHub en la entrega vigente.
- Corte previo a la auditoría: 528 becas y UUID; cinco activas, 57 cerradas y 466 sin vigencia acreditada. Es un antecedente histórico; el estado posterior a las correcciones está arriba. No hubo nuevos descartes ni eliminaciones.
- Activas después de los dos bloques: BUCH; Hijos de Funcionarios UChile; UANDES Económica; Nuevo Milenio I; Gratuidad; Deportiva UNAB; Alimentación UANDES. Temporizadores específicos BUCH 30/10/2026 12:00 y FUAS 05/11/2026 14:00, Santiago.
- Diferencias contra la carga inicial: seis fichas justificadas en la selección original más 314, 518 y 445 en esta auditoría. El CSV inicial y su manifiesto siguen inmutables; no regenerarlos encima ni reimportarlos.

## Entorno y continuidad

- Repositorio: `BenjaAranda/BecasFind`, rama `bugfix/security-and-recovery`; commits en español. No reescribir historial ni promover producción.
- Oracle existente: `$BECASFIND_SSH` (usuario@servidor, fuera de Git), directorio `/home/ubuntu/becasfind-p12`; clave privada `~/.ssh/becasfind`. Secretos solo en configuración privada; no imprimirlos ni pedirlos por chat.
- API: `$BECASFIND_API_URL` (URL pública de la API, fuera de Git) . Sitio en producción: https://becasfind.benjaminaranda.dev (principal) y https://becasfind.vercel.app; ver `infra/P13_OPERACION.md`. Preview del catálogo de noviembre: https://becasfind-pf8timp72-benjatlou13-1274.vercel.app . Frontend `719646b`; backend `37ae1a1`. La preview anterior `afeqpkmym` es histórica y no contiene el catálogo completo por defecto. CORS acepta ambos dominios de producción; FRONTEND_URL es el principal.
- Gmail SMTP usa la configuración privada de Oracle. Cuenta dedicada STUDENT del usuario validada; contraseña de acceso en `~/.local/state/becasfind/cuenta-propia-validacion.json`, exclusivamente en Oracle. No modificar credenciales ADMIN. Contenedor anterior detenido `becasfind-api-pre-gmail` conservado para reversión.
- Respaldos privados y restauraciones aisladas de 14 tablas comprobados antes de cambios. No tocar la base local, volúmenes ni originales.
- No usar Firecrawl ni contactar instituciones. Solo fuentes públicas oficiales. No crear recursos de pago ni comprar dominio.
- P13/P14 pendientes de autorización por fase; P12 no equivale a publicación final.

## Evidencia para retomar

En `documentacion/auditoria_corpus/procesados/despliegue_p12/`: `CIERRE_SELECCION_2026_10_27.md`, `seleccion_publicacion_2026_10_27.json`, `conciliacion_oracle_2026_10_27.json`, `pruebas_api_2026_10_27.json`, `prueba_recuperacion_2026_10_27.json`, `recorridos_web_2026_10_27.json` y `verificacion_tecnica_2026_10_27.json`. Los informes del 26/10 son cortes anteriores, no estados actuales.

Los detalles editoriales siguen en `cierre/casos.json`, los informes referenciados y `avance/resumen.json`. Tras cambios probatorios: `python infra/report-corpus-progress.py`, `python infra/audit-editorial-evidence.py`, `git diff --check`. No reinvestigar indiscriminadamente la cohorte cerrada ni inventar renovación anual. Los planes históricos están en `documentacion/historial/`.

Preservar archivos personales sin seguimiento: `BecasFind - ET.docx` y `spa.traineddata`. Los temporales de evidencia en `tmp/` están excluidos de Git; las credenciales temporales locales de esta aceptación se retiraron después del recorrido.

## Antecedentes históricos de los lotes (no son el estado vigente)

Revisión final de las 55 categorías: leer `correccion_campos_2026_10_28/REVISION_ULTIMAS_55.md` bajo procesados. Cunco (14) rectificada con fuente propia y fechas 06–30/04/2026; el expediente esencial anterior de Villa Alegre es un antecedente equivocado que no debe reimportarse. San Pedro de la Paz (490) tiene identidad sin resolver; su enlace de Melipilla fue retirado y se publicó advertencia. Los cuatro beneficios de 182/186/274/419 ya fueron recuperados. 32 tipos desconocidos persisten; no afirmar investigación completa.

Lote 11 aplicado: leer `CONTINUACION_32.md`. Tres tipos añadidos (mixto, articulación no monetaria, admisión sin beca), diez categorías completadas. Rauco (261) tenía enlace de Arauco: retirado y advertido; identidad aún sin confirmar. Cola actual 22. Conteo acumulado recalculado contra instantánea inicial: 503 fichas distintas y 501 categorías; corrige sobreconteo previo de una revisita. No repetir SQL.

Lote 12 de datos aplicado: 20 descripciones breves completadas y tipos académicos de Natales (193) y San Javier (270). En San Javier se distinguió el programa del Liceo Manuel Montt de la beca general de $45.000 mensuales; no trasladar ese importe. Quedan 19 categorías desconocidas. Evidencia en `INVESTIGACION_22.md`. No repetir SQL ni confundir numeración de lotes con fases.

Lote 13 de datos aplicado (no fase P13): Hualpén (37) clasificada como arancel por catastro UdeC 2024; no aplicar su porcentaje como vigente ni a 2022. Maipú (405/506): RSH90 y primer año/continuidad completados; NEM/PAES conservados desconocidos. Versiones ahora 2. Quedan 19 tipos; la cola incluye próximo documento específico por registro. Evidencia en `CONTINUACION_20.md`. No repetir SQL.

Actualización lote 14 de datos: clasificación descriptiva aplicada en las 19, sin confirmar ninguna cobertura ni resolver identidad. Nuevos tipos «Apoyo municipal · cobertura por confirmar» (17) e «Identidad del programa por confirmar» (2). La cola documental real conserva las 19 en `pendientes_documentales_actuales.csv`; cero etiquetas literales «No especificado» NO significa cero incertidumbres. Los títulos de Rauco y San Pedro de la Paz identifican antecedentes con identidad pendiente. Leer `CLASIFICACION_19_Y_LIMITES.md`; no volver a declarar que faltan filas sin revisar ni afirmar auditoría concluida. Total 523 fichas distintas; sin cambios de vigencia.
