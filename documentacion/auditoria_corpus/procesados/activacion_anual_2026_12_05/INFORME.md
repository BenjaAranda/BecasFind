# Activación de becas abiertas y de convocatoria anual · 5 de diciembre de 2026

Pedido de Benja: revisar el catálogo completo (512 fichas públicas) y activar las que tienen postulación abierta y las que se convocan todos los años, con una aclaración de que solo se postulan en ciertos plazos del año.

## Resultado

| Decisión | Fichas |
| --- | --- |
| Abiertas hoy con fecha oficial (se suman a las 4 que ya estaban abiertas) | 8 |
| Activas como convocatoria anual | 355 |
| Sin cambio («Fechas por confirmar») | 149 |
| **Activas en total** | **363** |

Detalle y motivo por ficha en `decisiones_512.csv`.

## Abiertas hoy (fuentes oficiales leídas el 5/12/2026)

- Junaeb, proceso 2027 del 1/12/2026 al 29/01/2027 a las 12:00: Beca Indígena, Beca de Integración Territorial y renovación de la Beca Presidente de la República (junaeb.cl, fichas de cada beca y Portal Becas).
- UNAB, Beca Cursos Superiores 2027 del 1 al 15/12/2026 (unab.cl/servicioestudiante/beca-cursos-superiores): fichas Socioeconómica y Copago UNAB, que enlazan a esa página.
- U. de Chile, FOCES 2027 abierto hasta el 15/12/2026 (uchile.cl, noticia 246596): Beca de Atención Económica.
- UANDES Admisión 2027 del 4/12/2026 al 7/01/2027 (admision.uandes.cl): Beca Ejército y Beca Armada de Chile.
- Ya estaban abiertas y siguen: Hijos de Funcionarios U. de Chile, UANDES Económica, Alimentación UANDES y Deportiva UNAB.

## Criterio de convocatoria anual

- Estado (Mineduc y Junaeb): beneficios que se convocan por ley cada año (FUAS o Portal Becas Junaeb).
- Universidades, IP y CFT: beneficio presente en la oferta oficial vigente de la institución (lo que quedó tras la depuración del PR #13 y el contraste DEMRE 2027). Se excluyen 7: dos que no son becas (admisión directa Medicina UDD y articulación EMTP INACAP), un llamado de 2021 que excluye otros años (UAH Trabajo Social) y cuatro sin regla vigente publicada (dos ENAC, Mérito INACAP, Copago Santo Tomás).
- Municipales: convocatoria, bases, adjudicación, ordenanza o reglamento oficial de 2025 o 2026 (167 de 309). Las 142 restantes solo tienen antecedentes de 2024 o anteriores, notas sin año o identidad dudosa: quedan en «Fechas por confirmar».

## Cómo se ve en la app

Nuevo estado `CONVOCATORIA_ANUAL`, etiqueta «Disponible todos los años». Una beca activa marcada como anual ya no aparece cerrada cuando pasa su plazo: muestra el último proceso conocido y la aclaración guardada en `periodo_postulacion`. Cuando se cargan las fechas del proceso nuevo vuelve sola a «Postulación abierta» o «Próxima convocatoria». El filtro de solo abiertas sigue mostrando únicamente las que tienen plazo vigente.

## Aplicación

1. `infra/migrations/007_convocatoria_anual.sql` (columnas nuevas).
2. `aplicar_activacion.sql`: una transacción, guarda respaldo en `becas_respaldo_activacion_20261205` y se niega a correr dos veces o si no encuentra las 363 fichas.
3. `revertir_activacion.sql` deja todo como estaba.

Producción (Oracle) no se tocó: requiere autorización aparte.

En Oracle se aplica con `infra/deploy-convocatoria-anual.ps1 -Release <commit de main>`: espera Quality, compila la imagen, verifica el respaldo, aplica 006 (regiones municipales, idempotente), 007 y la activación, prueba el candidato en la red privada y recién entonces reemplaza la API.
