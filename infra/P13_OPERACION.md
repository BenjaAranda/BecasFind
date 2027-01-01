# P13 · Operación y reversión

## Dominios vigentes

El sitio principal es <https://becasfind.benjaminaranda.dev>. <https://becasfind.vercel.app>
sigue activo, sin redirección, y muestra el mismo despliegue de Vercel. La API acepta
ambos orígenes en `CORS_ALLOWED_ORIGINS`; `FRONTEND_URL` usa el dominio principal, así
que los correos de recuperación enlazan ahí. El DNS está en Cloudflare: un CNAME
`becasfind` hacia Vercel, en modo «DNS only». El canonical y `og:url` de cada ruta
salen de `frontend/src/components/router/PageUrl.tsx`.

Para buscadores: `/sitemap.xml` (`frontend/api/sitemap.js`) lista el catálogo público y
`/becas/:id` (`frontend/api/ficha.js`) entrega la página con el título y la descripción de
la beca. Son funciones de Vercel que consultan la API y guardan la respuesta una hora: una
beca nueva aparece sola, sin publicar la web. Si la API falla, la ficha carga sin esos textos.

`connect-p12-preview.ps1 -Origin https://becasfind.benjaminaranda.dev` añade un origen y
recrea la API con respaldo; con `-SetFrontendUrl` cambia además el dominio de los correos.
Si la API no responde, restaura solo la configuración y el contenedor anteriores.

## Antecedentes del 3 de noviembre de 2026

El usuario autorizó P13 el 3 de noviembre de 2026 y aplazó el trabajo editorial.
La preview de esa fecha usaba el frontend `719646b` y la API de Oracle. La última evidencia
de datos registra la imagen `sha256:61ae574ac76814af140ab56955f1fb94b42fda1ab5e76a40c5a652ef47b2fe12`.
El inventario operativo debe confirmar cuál está ejecutándose antes de intervenir.

- [Preview de esa fecha](https://becasfind-pf8timp72-benjatlou13-1274.vercel.app/explorar)
- [Evidencia P12](P12_DESPLIEGUE.md)
- [Última restauración aislada registrada](../documentacion/auditoria_corpus/procesados/seguimiento_incertidumbres_31_2026_11_02/verificacion_constitucion_357.json)

## Comprobación operativa

Ejecutar desde PowerShell, en la raíz del repositorio, con la clave SSH existente.
El destino SSH y la URL de la API se leen de `BECASFIND_SSH` y `BECASFIND_API_URL`
(o de `-Destination` y `-ApiBase`); no se guardan en el repositorio.

```powershell
& .\infra\verify-p13-operations.ps1
```

El script verifica Docker, Nginx, firewall, renovación de TLS, el temporizador FUAS,
estado y política de reinicio de los contenedores, PostgreSQL, espacio, HTTPS y el
preflight CORS externo de ambos dominios. Inspecciona el índice del respaldo más reciente e inventaría contenedores
detenidos. La lectura del índice no sustituye la restauración aislada de 14 tablas
registrada en P12. Conservar el identificador del clúster y el nombre del respaldo
en el recibo de operación. El próximo cierre FUAS esperado es el 5 de noviembre de
2026 a las 14:00 de Santiago.

Si falla HTTPS, comprobar primero API, Nginx y firewall. Si falla PostgreSQL,
comprobar su contenedor y volumen antes de tocar la aplicación. Si falla solo CORS,
comparar los orígenes de «Dominios vigentes» con la configuración privada de la API.
Si falta un respaldo legible, detener cambios hasta recuperar una copia verificada.

## Reversión ante una regresión

**Frontend.** Mantener el enlace inmutable del último deployment que funcionaba
con el contrato de la API actual. Antes de cambiar un alias, abrir `/explorar`, probar
búsqueda y detalle y comprobar CORS para el origen escogido. Una preview histórica
puede tener una interfaz distinta o carecer de acceso al catálogo completo. Usar
el enlace verificado y conservar los enlaces de recuperación que sigan activos.

**API.** Identificar en el inventario un contenedor anterior detenido y contrastar
su imagen con el recibo del cambio que se quiere revertir. Confirmar que la imagen
es compatible con la base actual y la preview, y que el candidato conserva la red
privada, el puerto local, el origen permitido y FRONTEND_URL. Comparar valores de
entorno dentro de Oracle sin imprimir credenciales. Coordinar una ventana breve
sin otras operaciones sobre el contenedor. Registrar los identificadores de ambas
imágenes y el clúster antes del cambio.

En Ubuntu, sustituir `NOMBRE_VALIDADO` por el candidato elegido. Antes de continuar,
comprobar que está detenido y que `becasfind-api-revision` está libre. Ejecutar cada
paso por separado y detenerse ante el primer error.

```bash
candidate=NOMBRE_VALIDADO
sudo docker stop becasfind-api
sudo docker rename becasfind-api becasfind-api-revision
sudo docker rename "$candidate" becasfind-api
sudo docker start becasfind-api
```

Esperar el arranque y ejecutar la comprobación operativa desde Windows. Probar la
búsqueda y un detalle desde la preview. Si el candidato falla tras el intercambio
de nombres, detenerlo y devolverlo a su nombre original antes de iniciar de nuevo
`becasfind-api-revision` como `becasfind-api`. Si el fallo ocurrió a mitad del cambio,
inspeccionar primero los nombres y estados para recuperar el contenedor correcto.
Tras una reversión exitosa, conciliar el archivo de entorno privado con el contenedor
activo antes de recrearlo en una entrega posterior.

**Datos.** Una reversión de contenedor conserva el volumen PostgreSQL. Si el incidente
es de datos, identificar primero las escrituras posteriores y recuperar el respaldo
en una base aislada. Verificar esquema, recuentos y UUID antes de decidir cómo recuperar
las filas afectadas. Un respaldo anterior a una publicación puede omitir cambios
posteriores de catálogo, cuentas o favoritos. Una restauración sobre la base activa
requiere un procedimiento de recuperación específico para el incidente.

## Comprobación aprobada el 3 de noviembre de 2026

La ejecución desde PowerShell del usuario confirmó Docker, Nginx, firewall y Certbot
activos, contenedores API y BD en ejecución con `unless-stopped`, PostgreSQL listo,
HTTPS y preflight CORS correctos. El clúster conserva su identificador, registrado
en el recibo privado de operación. Disco raíz al 26 %, con 34 GiB disponibles según `df -h`.

El temporizador FUAS está habilitado y activo. La próxima ejecución reportada fue
el 5 de noviembre a las 17:00 UTC, 14:00 de Santiago.

El índice del respaldo `pre-catalogo-20261103T222016Z-8aa2ca8e.dump` fue legible.
El archivo tiene 306.700 bytes y permisos `600`. La restauración aislada de 14 tablas
se acredita con la evidencia previa enlazada en este documento.

Se inventariaron diez contenedores detenidos. El más reciente es
`becasfind-api-before-preview-20261103t142959100613z`, imagen `13fc6c957044`.
Antes de usarlo, aplicar las verificaciones de compatibilidad descritas arriba.

P13 completada en la preview con comprobación de operación y procedimiento de
reversión. La ejecución fue de solo lectura. P14 conserva su autorización por fase.
