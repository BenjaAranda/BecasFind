# Revisión del catálogo completo · 4 de diciembre de 2026

Punto de partida: catálogo público de 528 UUID y cola de 102 fichas en revisión al corte del 3/11/2026. No hubo acceso a la API ni a Oracle desde esta revisión, por lo que los campos se leyeron de la última foto local (`tmp/catalogo-seguimiento62-despues.json`, 1/11) y de los expedientes del repositorio. No se ejecutó SQL ni despliegue.

## Decisión sobre las 102 en revisión

Autorizada por Benja el 4/12/2026 en dos pasos: primero, las fichas con beneficio identificado y solo calendario o monto desconocido pasan a «Fechas por confirmar»; después, las restantes se definen una a una: pasan o se descartan del catálogo público.

| Resultado | Fichas |
| --- | --- |
| Pasan a «Fechas por confirmar» (conservan su nota del 3/11) | 86 |
| Se descartan del catálogo público | 16 |
| Quedan en revisión | 0 |

Descartadas: identidad sin confirmar (Rauco 261, San Pedro de la Paz 490); duplicado (La Serena 297, se conserva la 33); convenio terminado (Hualañé 362); y once fichas universitarias o de IP cuya modalidad no aparece en la lista oficial vigente de la institución (UPLA 92, 175, 214, 508; UCT 130; PUC 217; UNAP 263, sustituida por la Beca Mérito Académico UNAP que ya tiene ficha; PUCV 231; UCentral 222; UBO 390; IP Chile 333; UCSH 177). Descartar significa retirar el UUID de la lista pública: la fila, su UUID y sus originales se conservan en Oracle y se puede revertir.

Detalle y motivo por ficha en `decisiones_102.csv`. `catalogo-publico-uuid.txt` queda en 512 y `catalogo-en-revision-uuid.txt` vacío; el cambio se ve en producción al desplegar el backend.

## Fuente nueva: DEMRE «Servicios y Beneficios Universitarios», Admisión 2027

Publicada el 19/11/2026 ([PDF](https://demre.cl/publicaciones/pdf/2027-26-11-19-servicios-y-beneficios-universitarios.pdf), SHA-256 `5dac8f2048d99d0937c0d42f1260b9e790dfa996a7537a6571b809ddad2803e1`). Reemplaza la edición 2026 usada en las auditorías anteriores.

- Confirma para 2027: Beca Universidad Finis Terrae 20% por puntaje ponderado (347) y Excelencia UCSC 50% (520). Ambas pasan a fechas por confirmar.
- UPLA, UCT, PUC, PUCV, UNAP, UCSH, UCentral y UBO publican listas de beneficios 2027 que no incluyen la modalidad de la ficha: esas fichas se descartan.
- `contraste_demre_2027_universidades.csv` cruza las 169 fichas universitarias con su sección: 146 tienen al menos la mitad de sus términos y 22 no tienen rastro. La ausencia no prueba eliminación; esas 22 son la siguiente cola de verificación.
- `notas_propuestas.json` contiene las aclaraciones a añadir en Oracle para las dos fichas con evidencia DEMRE 2027 que siguen publicadas (347 y 520), con el mismo formato de prefijo de las entregas anteriores. No se aplicaron.

## Fichas abiertas y calendario estatal

- FUAS 2027 cerró el 5/11 (13:59 según Ingresa; un medio informa el 6/11). Resultados socioeconómicos el 17/12/2026 y segundo periodo en la primera quincena de febrero de 2027, según prensa; falta el anuncio oficial con fechas para cargarlo.
- Hijos de Funcionarios UChile: 13/01–31/12/2026, confirmado en su convocatoria. La U. de Chile abrió además el FOCES para beneficios internos 2027 hasta el 15/12.
- UANDES Económica y Alimentación: 19/10/2026–28/01/2027, confirmado en sus páginas.
- Deportiva UNAB (abierta hasta 31/01/2027): el enlace oficial es una noticia del 8/9/2026 que no publica fechas. Hace falta una fuente con el calendario.
- `portal.beneficiosestudiantiles.cl` estaba fuera de servicio el 4/12; afecta los enlaces de Nuevo Milenio, Gratuidad y Bicentenario si persiste.

## Calidad de datos de las 528 (`auditoria_campos_528.csv`)

- 526 fichas sin cobertura estructurada (solo texto en `montoCobertura`).
- 495 con la descripción corta genérica «Ficha confirmada para el alcance indicado…».
- 313 municipales con región «Nacional»: lo corrige la migración de regiones municipales del filtro regional, pendiente de aplicar en Oracle.
- 10 sin enlace oficial (UMAG ×3, Molina ×2, Panquehue, Los Vilos, Padre Hurtado, Rauco, San Pedro de la Paz) y 4 con enlace a web.archive.org (Timaukel, Toltén, ENAC ×2).
- Molina tiene dos fichas de beca municipal superior: revisar si son duplicadas.
- Los cuatro beneficios FUAS siguen con `estado_activa = true` y cierre vencido; la etiqueta pública ya los muestra cerrados.

## Límites

Las 233 fichas municipales y las de «Fechas por confirmar» no se reinvestigaron una por una: sus convocatorias 2027 suelen publicarse entre enero y abril. Conviene repetir la búsqueda municipal a fines de enero de 2027.
