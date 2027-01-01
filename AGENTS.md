# AGENTS.md — BecasFind · Contrato Arquitectónico Inquebrantable

> **Propósito**: Este documento es la fuente de verdad ejecutable para toda sesión de
> OpenCode/IA que trabaje en este repositorio. Ningún agente puede desviarse de lo
> aquí escrito sin autorización explícita del usuario.

---

## Decisiones autorizadas el 30 de septiembre de 2026

- Restaurar azul y blanco con estética institucional, tipografía sans-serif y controles sobrios. Mantener accesibilidad y navegación pública. Integrar Gmail SMTP gratuito para recuperación mediante spring-boot-starter-mail (versión administrada por Spring Boot); secretos externos. Ejecutar estas correcciones secuencialmente; no iniciar despliegue.

- Acceso gratuito y sin sesión al buscador/detalle. Sesión solo para perfil/favoritos/recomendaciones guardadas y administración. No contratar planes ni comprar dominios sin autorización.

- P06–P11 pueden ejecutarse secuencialmente por la petición «termina todas las tareas hasta antes del inicio del despliegue». P12–P14 no están autorizadas en esta entrega.
- P01–P05 pueden ejecutarse secuencialmente en esta entrega por petición explícita del usuario.
- Las becas usan UUID públicos en búsqueda, detalle y favoritos. Los IDs numéricos se reservan para administración y catálogos de selección.
- La política «Cero Vacíos» queda reemplazada: no inferir requisitos, documentos ni fechas. Conservar desconocidos; excluir de la búsqueda vigente las becas sin cierre confirmado. No convertir fechas históricas en confirmadas por su apariencia.

Actualización del 1 de octubre de 2026 por la petición de incorporar `03_procesados`: conservar originales y añadir candidatos como archivo administrativo inactivo. CSV admite `estado_activa=false` y `solo_crear=true`; este último omite existentes sin sobrescribirlos. Una URL desconocida puede quedar vacía únicamente en un registro explícitamente inactivo; cualquier URL presente debe cumplir la política de enlace específico. La incorporación histórica no certifica datos ni autoriza publicarlos sin revisión oficial.

Actualización autorizada el 2 de octubre de 2026: el usuario pide confirmar lo esencial y reducir el coste de revisión. P04 admite `CONFIRMADA_ESENCIAL` cuando se verifican identidad, fuente oficial específica, beneficio y requisitos principales. No exige reconstruir documentos, calendario anual ni leer reglamentos completos cuando la ficha oficial basta para ese alcance. Guardar desconocidos y límites explícitos; las contradicciones que afectan identidad, cobertura o elegibilidad impiden confirmar ese campo. Este estado cierra la revisión esencial, no equivale a la confirmación exhaustiva anterior ni autoriza activar una beca sin cierre confirmado. Conservar las dos confirmaciones completas y distinguir ambos conteos; no inventar información ni certificar por HTTP.

Actualización autorizada por la corrección del usuario del 6 de octubre de 2026: dejar sin efecto el cierre editorial masivo del commit 91e8c48. Reiniciar la revisión de las 568 candidatas aprovechando sus datos, enlaces oficiales e informes existentes. Trabajar en lotes de 50 o más para comprobar identidad, fuente específica, beneficio y requisitos principales; corregir únicamente datos contradichos por la fuente. Calendario y documentos desconocidos no bloquean la confirmación esencial. No descartar por enlace inaccesible, búsqueda sin resultados, antigüedad o falta de datos; conservar aclaraciones pendientes sin forzar el cierre del lote. Las decisiones anteriores son antecedentes que comprobar, no sustituyen la fuente. Resolver variantes distinguiendo programas, modalidades y años. Duplicidad o fuera de alcance requieren evidencia positiva individual; no eliminan originales. Confirmación esencial y vigencia publicable son controles separados. Esta decisión sustituye la regla anterior que exigía no dejar pendientes dentro del lote. No iniciar despliegue.

Actualización autorizada el 13 de octubre de 2026: continuar las 132 candidatas pendientes hasta cerrar su revisión. Cuando una fuente oficial específica confirme la identidad y la existencia del programa, registrar y corregir los campos que publica. Investigar los datos restantes en fuentes oficiales; si el expediente oficial consultado no publica un campo, dejarlo como «No especificado» y cerrar la confirmación esencial de la beca, delimitando año y alcance. La ausencia en una búsqueda no demuestra que el dato no exista ni que la beca sea falsa. Descartar duplicados solo con evidencia positiva de que dos candidatas son la misma modalidad/convocatoria; descartar becas falsas solo con evidencia oficial positiva que contradiga su existencia. Preservar siempre los originales y sus trazas. Mantener separada la confirmación histórica de la vigencia y publicación actual.

Actualización autorizada el 24 de octubre de 2026: cerrar en esta revisión todas las candidatas pendientes. Si la evidencia pública oficial identifica el programa, beneficio y requisitos principales, confirmar lo esencial y dejar como «No especificado» los campos no publicados. Si tras revisar el expediente y las fuentes públicas oficiales disponibles falta evidencia sustancial para identificar y sustentar la beca, excluirla editorialmente del catálogo confirmable por insuficiencia de evidencia. Este descarte no afirma que el programa sea falso o nunca haya existido. Preservar los registros originales, informes y enlaces; no activar ni publicar como vigente una beca excluida o sin cierre confirmado. Esta regla sustituye para esta cohorte la instrucción previa de mantener abiertas las candidatas no verificadas.

## 1. Estructura del Monorepo

Actualización autorizada el 24 de octubre de 2026: el usuario autoriza comenzar el despliegue y ejecutar P12 con las becas confirmadas esenciales y completas. Esta autorización sustituye el límite previo de no iniciar despliegue para P12; P13/P14 conservan su secuencia y autorización por fase. No autoriza compras ni planes de pago. La confirmación editorial no sustituye la comprobación de vigencia y cierre oficial antes de publicar una beca. El proveedor previsto sigue sujeto a disponibilidad y acceso del usuario; no crear recursos mientras se aclara su elección de alojamiento.

```
BecasFind/
├── backend/                 # Spring Boot 3.x · Maven · Java 17+
│   ├── pom.xml
│   ├── src/main/java/com/becasfind/api/
│   │   ├── config/          # Security, CORS, Swagger/OpenAPI
│   │   │   └── bootstrap/   # DatabaseSeeder (CommandLineRunner)
│   │   ├── controllers/     # @RestController · reciben/retornan DTOs
│   │   ├── services/        # Interfaces + Impl · lógica de negocio
│   │   ├── repositories/    # Spring Data JPA
│   │   ├── models/
│   │   │   ├── entities/    # Clases @Entity JPA
│   │   │   └── dtos/        # Request y Response DTOs
│   │   ├── exceptions/      # @RestControllerAdvice global
│   │   └── utils/           # JwtUtil, helpers
│   └── src/main/resources/
│       └── application.yml
├── frontend/                # React 19+ · Vite · Tailwind CSS
│   ├── package.json
│   └── src/
│       ├── assets/
│       ├── components/
│       │   ├── admin/       # Formularios CRUD admin (BecaForm, UsuarioForm)
│       │   ├── common/      # Botones, modales, loaders, BecaCard, SearchFilters
│       │   ├── layout/      # Navbar, Sidebar, Footer, AdminLayout
│       │   └── router/      # ProtectedRoute, AdminRoute
│       ├── pages/           # Vistas principales
│       │   └── admin/       # AdminBecasPage, AdminUsuariosPage
│       ├── context/         # AuthContext
│       ├── services/        # api.ts, becaService.ts, adminService.ts
│       ├── routes/          # Configuración de rutas
│       └── types/           # Interfaces TypeScript
└── infra/                   # DDL scripts, systemd, Nginx configs
```

---

## 2. Stack Tecnológico Exacto (NO improvisar)

| Capa | Tecnología | Versión |
|------|-----------|---------|
| Backend | Spring Boot (Maven) | 3.4.5 |
| Lenguaje Back | Java | 17+ |
| Frontend | React + Vite | 19.2.5 |
| CSS | Tailwind CSS + @tailwindcss/vite | 4.3.0 |
| Librerías Front | React Router DOM v7, Axios, lucide-react, jwt-decode | — |
| Base de Datos | PostgreSQL | 17 |
| Servidor | Oracle Cloud Always Free (opción acordada) | — |
| Proxy Web | Nginx | — |
| Despliegue | Vercel (frontend) + Oracle y Dockerfile (backend) | — |

Actualización autorizada el 29 de septiembre de 2026: conservar PostgreSQL y preparar Vercel + Oracle. Desarrollo local: activar explícitamente el perfil `dev`. Producción: perfil `prod`, secretos externos, esquema instalado previamente, `ddl-auto: validate` y sin carga automática de datos. Las verificaciones de encoding deben usar `encode(convert_to(nombre, 'UTF8'), 'hex')` en PostgreSQL; los ejemplos históricos MySQL con `HEX`, `UNHEX` y `RLIKE` no deben ejecutarse en este motor.

---

## 3. Comandos de Desarrollo

```bash
# Backend — desde raíz del monorepo
cd backend; mvn spring-boot:run

# Frontend — desde raíz del monorepo
cd frontend; npm run dev

# Backend empaquetado para producción
cd backend; mvn clean package -DskipTests

# Frontend compilado para producción
cd frontend; npm run build

# Tests (cuando existan)
cd backend; mvn test
cd frontend; npm run lint
```

---

## 4. Protocolo de Fases (WORKFLOW OBLIGATORIO)

**CRÍTICO**: El agente NUNCA debe generar más de una fase a la vez. Debe detenerse
tras completar una fase y esperar el comando explícito del usuario para la siguiente.

| Fase | Contenido | Comando esperado |
|------|----------|-----------------|
| 1 | DDL de BD, `application.yml`, `pom.xml` | "Ejecuta FASE 1" |
| 2 | Clases `@Entity` y DTOs Request/Response | "Ejecuta FASE 2" |
| 3 | Interfaces `JpaRepository` + `@ControllerAdvice` | "Ejecuta FASE 3" |
| 4 | Spring Security 6, JWT Utils, Auth Services | "Ejecuta FASE 4" |
| 5 | Servicios Core (`BecaService`) + reglas de negocio | "Ejecuta FASE 5" |
| 6 | Controladores REST completos | "Ejecuta FASE 6" |
| 7 | React Setup, AuthContext, Axios Interceptors | "Ejecuta FASE 7" |
| 8 | React Layouts, Navbar, Vistas de Autenticación | "Ejecuta FASE 8" |
| 9 | React Buscador Principal, Tarjetas, Filtros | "Ejecuta FASE 9" |
| 10 | React Panel Admin (CRUD Becas y Usuarios) | "Ejecuta FASE 10" |
| 11 | Landing Page, Registro público, Recuperación de clave | "Ejecuta FASE 11" |
| 12 | Perfil Estudiante, Auto-Match, Favoritos (M:N) | "Ejecuta FASE 12" |
| 13 | Full-Text Search, Filtros avanzados, Ordenamiento, Debounce UX | "Ejecuta FASE 13" |
| 14 | Importación CSV con Upsert, Scraping externo, Batch insert | "Ejecuta FASE 14" |

### Directrices Globales V2.0 (OBLIGATORIO)

Estas reglas aplican a todas las fases de la V2.0 y deben ser respetadas sin excepción.

| # | Directriz | Fase | Descripción |
|---|----------|------|-------------|
| DTO-VALIDATION | 11 | Todo DTO de registro/recuperación debe usar `@Email`, `@Size(min=8)`, `@NotBlank` para prevenir inyecciones |
| FK-CASCADE | 12 | Toda FK en tablas M:N debe incluir `ON DELETE CASCADE` (`becas_favoritas`, `becas_regiones`) |
| UX-DEBOUNCE | 13 | Inputs de búsqueda en React deben implementar debounce de 300-500ms. Nunca disparar petición HTTP por cada keystroke |
| BATCH-SIZE | 14 | `spring.jpa.properties.hibernate.jdbc.batch_size: 50` en `application.yml` para procesar importaciones CSV en lotes |
| UTF8-ENCODING | TODAS | Todo archivo (CSV, SQL, HTML, YAML, Java) debe escribirse en **UTF-8 sin BOM**. Usar `StandardCharsets.UTF_8` en Java. Usar `[System.Text.UTF8Encoding]::new($true)` (con BOM) o `[System.Text.UTF8Encoding]::new($false)` (sin BOM) en PowerShell. Verificar con `HEX(nombre)` en MySQL que `á=C3A1`, `é=C3A9`, `í=C3AD`, `ó=C3B3`, `ú=C3BA`, `ñ=C3B1`, `Ñ=C391` |
| SPANISH-ACCENTS | TODAS | Todo texto en español DEBE incluir tildes y caracteres especiales correctos: `educación` NO `educacion`, `matrícula` NO `matricula`, `Ñuble` NO `Nuble`, `Viña` NO `Vina`. Nunca escribir texto en español sin acentos por miedo al encoding |
| POST-IMPORT-HEX | 14 | Después de cada importación CSV masiva, ejecutar `SELECT id_beca, HEX(nombre) FROM becas WHERE HEX(nombre) RLIKE 'C383C2' OR HEX(nombre) RLIKE 'C383E2'` para detectar doble-codificación UTF-8 (mojibake). Si hay resultados, reparar con `UPDATE becas SET nombre = REPLACE(nombre, UNHEX('C383C2A1'), UNHEX('C3A1'))` para cada vocal afectada |

### Stack V2.0 Adicional

| Capa | Tecnología | Propósito |
|------|-----------|-----------|
| CSV Parsing | OpenCSV 5.9 | Importación masiva de becas vía CSV |
| Scraping Externo | Python 3.11 + Scrapy + BeautifulSoup4 | Extracción de becas de portales chilenos (script externo, no en el monorepo) |

---

## 5. Anti-Patrones Prohibidos

| ❌ PROHIBIDO | ✅ OBLIGATORIO |
|-------------|---------------|
| Generar código parcial o placeholders (`// implement logic here`, `// ... resto`) | Archivos completos y funcionales |
| Usar `@Data` de Lombok en entidades JPA | Getters/setters explícitos o `@Getter @Setter` individuales |
| Retornar entidades JPA desde controladores | Retornar siempre DTOs |
| Ejecutar más de una fase a la vez | Detenerse y esperar comando explícito del usuario |
| Exponer IDs internos de BD en respuestas públicas | Usar DTOs con campos controlados |
| Hardcodear credenciales o secrets | Usar `application.yml` con variables de entorno |
| Usar `FetchType.EAGER` en asociaciones | `FetchType.LAZY` |
| Improvisar librerías no listadas en este documento | Usar solo lo definido en el Stack Tecnológico |
| Enviar petición HTTP por cada keystroke en input de búsqueda | Implementar debounce (300-500ms) con `setTimeout`/`clearTimeout` |
| Omitir `ON DELETE CASCADE` en FKs de tablas M:N | Incluir siempre `ON DELETE CASCADE` (`becas_favoritas`, `becas_regiones`) |
| Escribir texto en español sin tildes (ej: `educacion`, `matricula`) | Usar siempre tildes correctas: `educación`, `matrícula` |
| Escribir CSVs con codificación Windows-1252 o Latin-1 | Escribir CSVs siempre en UTF-8 sin BOM. Si se usa PowerShell, escribir bytes directamente con `[System.Text.UTF8Encoding]::new($false)` y `[System.IO.File]::WriteAllBytes()` |
| Asumir que el texto con `Ã¡`, `Ã©`, `Ã³` es correcto | Son patrones de doble-codificación (mojibake). Reparar inmediatamente con `UNHEX()` en MySQL |
| Escribir nombres de instituciones/regiones sin verificar encoding | Verificar con `SELECT HEX(nombre) FROM instituciones WHERE nombre LIKE '%Valpara%'` que `í` sea `C3AD` y no `C383C2AD` |

---

## 6. Convenciones de Código Backend

- **DTOs obligatorios**: Toda comunicación Controller↔Cliente debe usar DTOs.
  Mapeo manual o vía MapStruct. NUNCA exponer `@Entity` directamente.
- **ApiResponse<T>**: Todo endpoint debe envolver su respuesta en:
  ```json
  {
    "timestamp": "2026-05-06T...",
    "status": 200,
    "message": "Operación exitosa",
    "data": { ... }
  }
  ```
- **Manejo de errores**: `@RestControllerAdvice` interceptando:
  - `MethodArgumentNotValidException` → 400
  - `BadCredentialsException` → 401 (login fallido)
  - `InternalAuthenticationServiceException` → 401 (usuario no encontrado)
  - `EntityNotFoundException` → 404
  - `AccessDeniedException` → 403
  - `Exception` → 500 (genérico)
- **Soft deletes**: Usar `@SQLDelete` y `@Where` donde aplique.
- **JPA**: `FetchType.LAZY` en TODAS las asociaciones.
- **Spring Security**: `SecurityFilterChain` configurado sin XML, stateless,
  CSRF deshabilitado, CORS via `CorsConfigurationSource`.

---

## 7. Convenciones de Código Frontend

- **Feature-based structure**: Agrupar por dominio, no por tipo de archivo.
- **Tailwind CSS**: Estilos utilitarios directo en className. NO usar frameworks CSS ajenos (Bootstrap, MUI).
- **Axios interceptors**: Inyectar JWT automáticamente en cada request.
- **AuthContext**: Manejar estado de autenticación global.
- **Rutas protegidas**: Componente `<ProtectedRoute>` que verifica rol.
- **lucide-react**: Librería de íconos oficial.

---

## 8. Esquema de Base de Datos (Entidades)

| Entidad | Tabla | Notas |
|---------|-------|-------|
| Region | `regiones` | id_region (PK), nombre, abreviatura |
| Comuna | `comunas` | id_comuna (PK), id_region (FK) |
| Rol | `roles` | id_rol (PK), nombre_rol |
| Usuario | `usuarios` | email único, BCrypt hash, soft delete |
| TipoInstitucion | `tipos_institucion` | id_tipo_inst (PK), nombre |
| Institucion | `instituciones` | id_tipo_inst (FK), rut, contacto |
| TipoBeca | `tipos_beca` | id_tipo_beca (PK), nombre |
| Beca | `becas` | Entidad central, múltiples FKs |
| BecaRegion | `becas_regiones` | Relación M:N |
| RequisitoPerfil | `requisitos_perfil` | 1:1 con Beca |
| DocumentoRequerido | `documentos_requeridos` | N:1 con Beca |
| PasswordResetToken | `password_reset_tokens` | UUID token, 15 min exp |
| PerfilEstudiante | `perfiles_estudiante` | 1:1 con Usuario, RSH, NEM, FK región, FK institución, carrera |
| BecaFavorita | `becas_favoritas` | M:N Usuario↔Beca, clave compuesta (id_usuario, id_beca), ON DELETE CASCADE |

---

## 9. Reglas de Negocio del Motor de Búsqueda (CRÍTICO)

El método `BecaService.buscarBecas(...)` recibe parámetros opcionales y construye
una query dinámica con las siguientes reglas matemáticas exactas:

### BR-VIGENCIA (Filtro de Estado)
```
b.estado_activa = true AND b.fecha_cierre_postulacion >= CURRENT_DATE
```
Solo se muestran becas activas cuya fecha de cierre no haya expirado.
«Postulaciones abiertas» exige además que la postulación ya haya comenzado:
`b.fecha_inicio_postulacion IS NULL OR b.fecha_inicio_postulacion <= CURRENT_DATE` (día en Chile).

### BR-RSH (Registro Social de Hogares — LÍMITE SUPERIOR)
```
Si parámetro rsh = X → mostrar becas donde rp.rsh_maximo_porcentaje >= X
```
**Ejemplo**: Estudiante con RSH 60% ve becas que acepten 60%, 80% o 100%.
**NO ve** becas con RSH máximo 40%.

### BR-NEM (Notas de Enseñanza Media — LÍMITE INFERIOR)
```
Si parámetro nem = Y → mostrar becas donde rp.nem_minimo <= Y
```
**Ejemplo**: Estudiante con NEM 5.5 ve becas con mínimo 5.5, 5.0, 4.0.
**NO ve** becas con NEM mínimo 6.0.

### BR-REGION (Coincidencia exacta o Nacional)
```
Si parámetro regionId = Z → mostrar becas que tengan Z en BecaRegion
                              OR que NO tengan ninguna región asociada (becas nacionales)
```

### BR-TEXT (Búsqueda por Texto Libre)
```
Si parámetro query = "texto" → WHERE LOWER(b.nombre) LIKE '%texto%' OR LOWER(b.descripcionCorta) LIKE '%texto%'
```
Soporte inicial con LIKE. Si el volumen supera 10k becas, migrar a índice FULLTEXT con MATCH/AGAINST.

Actualización autorizada el 10 de diciembre de 2026 por «arregla y aplica los cambios» tras la revisión de producción: BR-TEXT ignora tildes, diéresis y ñ en ambos lados («indígena» encuentra «Beca Indigena»). En el buscador, BR-RSH y BR-NEM excluyen solo las becas cuyo límite publicado no se cumple; una beca sin límite publicado sigue apareciendo y la interfaz lo avisa (con NEM 5,5 antes quedaba 1 de 512 fichas). El filtro de institución incluye sus duplicados que solo difieren en tildes y el selector muestra una sola opción. No se modificaron datos de la base.

### BR-ORDENAMIENTO (Sorting Dinámico)
```
El frontend envía sort ∈ {fechaAsc, fechaDesc, montoAsc, montoDesc}
El backend traduce a Sort.by() y lo incluye en PageRequest
Default: fechaCierrePostulacion ASC (más próximas a vencer primero)
```

Actualización autorizada el 30 de septiembre de 2026 para completar FASES 1/2/5 en esta petición: conservar `montoCobertura` como texto original y añadir `cobertura` estructurada. Tipos: MONETARIA, PORCENTUAL, NO_MONETARIA, DESCONOCIDA. Importe NUMERIC(18,2), moneda ISO 4217 y periodicidad UNICA/MENSUAL/SEMESTRAL/ANUAL/DESCONOCIDA cuando sean conocidos; porcentaje NUMERIC(5,2) entre 0 y 100. No inferir importes ni convertir porcentajes a dinero. Los órdenes monetarios agrupan primero por moneda y periodicidad; comparan importe numérico dentro del grupo, dejan importes desconocidos al final y desempatan por ID. No implican equivalencia entre grupos. Respuestas JSON representan decimales como cadenas para conservar precisión. La precisión NEM no cambia. Esta autorización de varias fases se limita a esta petición; el protocolo general sigue vigente.

### BR-RECOMENDACION (Auto-Match por Perfil)
```
GET /api/becas/recomendadas → carga PerfilEstudiante del usuario autenticado
→ extrae rsh, nem, idRegion → ejecuta buscarBecas(rsh, nem, idRegion)
```

### BR-FAVORITOS (Guardado de Becas)
```
M:N Usuario↔Beca vía tabla becas_favoritas. CRUD vía endpoints autenticados.
Botón toggle en frontend: POST para guardar, DELETE para eliminar.
GET /api/favoritos/{idBeca}/check para estado visual del ícono.
```

### Paginación
Retornar `Page<BecaDTO>` estandarizado de Spring Data.

---

## 10. Git Workflow

### Convención de Ramas
- `main` → Producción
- `develop` → Integración
- `feature/<nombre>` → Nuevas funcionalidades
- `bugfix/<nombre>` → Corrección de bugs

### Conventional Commits (OBLIGATORIO)
```
feat: add JWT authentication filter
fix: resolve CORS issue on login endpoint
docs: update API Swagger annotations
refactor: extract search query builder
test: add unit tests for BecaService
chore: update Maven dependencies
```

**Formato**: `<type>: <descripción en español, imperativo, minúscula>`

Actualización autorizada el 2 de octubre de 2026: escribir los mensajes de los nuevos commits en español. Conservar los prefijos Conventional Commits (`feat`, `fix`, `docs`, etc.).

---

## 11. Manejo de Errores y Logging

- **Backend**: Usar SLF4J. Nunca loguear passwords o tokens.
- **Validación**: `@Valid` en controladores + `@NotBlank`, `@Email`, `@NotNull` en DTOs.
- **BCrypt**: Todas las contraseñas hasheadas con `BCryptPasswordEncoder`.
- **JWT**: Expiración 24h, firmado con clave secreta en `application.yml`.

---

## 12. Verificación de Calidad

Antes de dar por completada CUALQUIER fase, el agente debe:
1. Verificar que todos los archivos generados compilen.
2. Ejecutar `mvn compile` (backend) sin errores.
3. Confirmar que no hay imports no utilizados.
4. Asegurar que no se usaron tecnologías no listadas en el Stack.

---

## 13. Pipeline de Extracción e Importación de Becas (V2.0)

### 13.1 Reglas de Extracción y Enriquecimiento

- **Doble Descripción**: Cada beca debe mapear dos columnas:
  - `descripcion` (corta): Resumen directo de máximo 2 líneas (qué financia y a quién va dirigida).
  - `descripcion_larga`: Texto exhaustivo con renovaciones, exclusiones, documentos requeridos típicos y proceso interno.
- **Cero Vacíos**: Conservar RSH, NEM, PAES, documentos y fechas desconocidos cuando no exista evidencia oficial. No usar fechas de cierre por defecto; una beca sin cierre confirmado queda fuera de los resultados vigentes.
- **CSV sin comas en texto**: Los campos `descripcion` y `descripcion_larga` NO deben contener comas (`,`). Usar punto (`.`) o punto y coma (`;`) como separadores internos. Los campos que requieran comas deben ir entrecomillados (`"`).
- **Política de URLs Profundas (Deep Linking)**: Queda estrictamente prohibido usar dominios raíz (ej. `www.universidad.cl/`). Toda beca debe apuntar a la subpágina pública específica donde se detallan sus requisitos (portal de Admisión, DAE, o Asuntos Estudiantiles). Si el sistema web dificulta encontrarla, usar `site:universidad.cl "becas"` en Google.
- **Documentación Requerida Obligatoria**: Toda beca debe incluir en su `descripcion_larga` una sección `DOCUMENTOS REQUERIDOS:` con cada ítem precedido por `[OBLIGATORIO]` o `[OPCIONAL]`. El frontend parsea automáticamente estos marcadores y los muestra en una sección visual separada con indicadores de color (rojo = obligatorio, ámbar = opcional).

### 13.2 Formato CSV

```
nombre,institucion,tipo_beca,monto,fecha_inicio,fecha_cierre,rsh_maximo,nem_minimo,regiones,descripcion,descripcion_larga,url
```

### 13.3 Automatización del Pipeline Local

1. **Ruta de carga**: Guardar CSV en `ScrapperBecasFind/data_lake_becas/02_pendientes/`
2. **Autenticación**: `POST /api/auth/login` con `admin@becasfind.cl` / `admin123` → extraer JWT del campo `data.token`
   - Solo entorno local con perfil `dev`: `DatabaseSeeder` crea esa cuenta únicamente en `dev`. En la preview o producción se usa la cuenta ADMIN propia; nunca escribir sus credenciales en el repositorio.
3. **Importación**: `POST /api/becas/importar-csv` con header `Authorization: Bearer <JWT>` y `multipart/form-data` con campo `file`
4. **Verificación**: Si `errores: 0`, mover CSV a `03_procesados/`
5. **Usar `curl.exe`** (no PowerShell) para importar — evita problemas de encoding

### 13.4 Comando de Importación (Windows)

```powershell
$token = (Invoke-RestMethod -Uri "http://localhost:8080/api/auth/login" -Method POST -ContentType "application/json" -Body '{"email":"admin@becasfind.cl","password":"admin123"}').data.token
curl.exe -X POST "http://localhost:8080/api/becas/importar-csv" -H "Authorization: Bearer $token" -F "file=@ruta\archivo.csv"
```

### 13.5 Data Lake

```
ScrapperBecasFind/data_lake_becas/
├── 01_plantillas/       ← Templates CSV
├── 02_pendientes/       ← CSVs por importar
├── 03_procesados/       ← CSVs importados exitosamente
└── 04_errores/          ← CSVs con fallos
```

### 13.6 Protocolo Estricto de Encoding UTF-8 (OBLIGATORIO — NO NEGOCIABLE)

> **Motivo**: Una importación con encoding incorrecto corrompe caracteres españoles
> (tildes, ñ, Ñ) en toda la BD, requiriendo horas de reparación con `UNHEX()`.

#### 13.6.1 Escritura de CSVs

**En Windows (PowerShell) — usar WriteAllBytes con UTF-8 sin BOM:**

```powershell
$utf8NoBom = [System.Text.UTF8Encoding]::new($false)
$bytes = $utf8NoBom.GetBytes($contenidoCsv)
[System.IO.File]::WriteAllBytes("ruta\archivo.csv", $bytes)
```

**NUNCA usar:**
- `Set-Content` o `Out-File` (escriben en UTF-16 o código de página del sistema)
- PowerShell here-strings (`@"..."@`) con caracteres acentuados directamente en la terminal
- `curl.exe` con `-F "file=@archivo.csv"` si el CSV tiene caracteres no-ASCII

**En su lugar, usar `[System.Net.HttpWebRequest]` con bytes crudos:**

```powershell
$bytes = [System.IO.File]::ReadAllBytes("ruta\archivo.csv")
$bodyBytes = [System.Text.Encoding]::UTF8.GetBytes("--$boundary`r`nContent-Disposition...") + $bytes
$req.GetRequestStream().Write($bodyBytes, 0, $bodyBytes.Length)
```

#### 13.6.2 Verificación Post-Importación

Después de CADA importación de becas, ejecutar en MySQL:

```sql
-- Detectar mojibake (texto con doble codificación UTF-8)
SELECT id_beca, nombre, HEX(nombre)
FROM becas
WHERE HEX(nombre) RLIKE 'C383C2'       -- áéíóú minúsculas corruptas
   OR HEX(nombre) RLIKE 'C383E2'       -- Ñ corrupta por vía Windows-1252
   OR HEX(nombre) RLIKE 'C382C2';      -- ÁÉÍÓÚ mayúsculas corruptas

-- Verificar institución recién creada con caracteres especiales
SELECT id_institucion, nombre, HEX(nombre)
FROM instituciones
WHERE nombre LIKE '%Valpara%' OR nombre LIKE '%Vi%a%' OR nombre LIKE '%Íb%'
ORDER BY id_institucion DESC LIMIT 5;
```

**Si hay resultados** → reparar inmediatamente (ver 13.6.3). Nunca dejar mojibake en BD.

#### 13.6.3 Reparación de Mojibake

Para cada par (corrupto → correcto), usar `REPLACE` con `UNHEX`:

| Patrón corrupto | HEX corrupto | HEX correcto | Carácter |
|---|---|---|---|
| `Ã¡` | `C383C2A1` | `C3A1` | `á` |
| `Ã©` | `C383C2A9` | `C3A9` | `é` |
| `Ã­` | `C383C2AD` | `C3AD` | `í` |
| `Ã³` | `C383C2B3` | `C3B3` | `ó` |
| `Ãº` | `C383C2BA` | `C3BA` | `ú` |
| `Ã±` | `C383C2B1` | `C3B1` | `ñ` |
| `Ã'` (smart quote) | `C383E28098` | `C391` | `Ñ` |
| `Ã` | `C383C281` | `C381` | `Á` |
| `Ã` | `C383C289` | `C389` | `É` |
| `Ã` | `C383C28D` | `C38D` | `Í` |
| `Ã` | `C383C293` | `C393` | `Ó` |
| `Ã` | `C383C29A` | `C39A` | `Ú` |

```sql
UPDATE becas SET nombre = REPLACE(nombre, UNHEX('C383C2A1'), UNHEX('C3A1'));
-- repetir para cada patrón y para descripcion_corta, descripcion_larga
```

#### 13.6.4 Configuraciones de Encoding Obligatorias

Estas configuraciones DEBEN estar presentes. Si se detecta que faltan, agregarlas inmediatamente:

| Archivo | Configuración | Propósito |
|---------|--------------|-----------|
| `application.yml:1-6` | `server.servlet.encoding.charset: UTF-8` + `force: true` | Forzar UTF-8 en requests/responses HTTP |
| `pom.xml:<properties>` | `<project.build.sourceEncoding>UTF-8</project.build.sourceEncoding>` | Compilación Maven en UTF-8 |
| `index.html:2-4` | `<html lang="es">` + `<meta charset="UTF-8">` | Frontend en español con UTF-8 |
| `application.yml:10` | JDBC URL con `characterEncoding=UTF-8` | Conexión MySQL en UTF-8 |
| `BecaImportServiceImpl:81` | `detectCharset(bytes)` auto-detecta UTF-8 vs Windows-1252 | Fallback automático en importación |

#### 13.6.5 Checklist Pre-Commit para Texto en Español

Antes de dar por finalizada cualquier tarea que involucre texto en español, verificar:

- [ ] `educación` no `educacion`
- [ ] `matrícula` no `matricula`
- [ ] `institución` no `institucion`
- [ ] `Ñuble` no `Nuble`
- [ ] `enseñanza` no `ensenanza`
- [ ] `Viña del Mar` no `Vina del Mar`
- [ ] `Valparaíso` no `Valparaiso`
- [ ] `Biobío` no `Bio-Bio` ni `Biobio`
- [ ] `Araucanía` no `Araucania`
- [ ] `República` no `Republica`
- [ ] `Católica` no `Catolica`
- [ ] `Andrés` no `Andres`
- [ ] Todas las terminaciones `-ción` con tilde (`evaluación`, `postulación`, `renovación`...)
- [ ] `más` (adverbio de cantidad) con tilde, `mas` (conjunción = pero) sin tilde

---

**Fin del Contrato Arquitectónico. Toda sesión de IA debe comenzar leyendo este archivo.**

## Contexto operativo para retomar

Actualización autorizada el 29 de octubre de 2026 por «continua hasta terminar de confirmar o concluye que son inconclusas»: cerrar la tanda final de 19 con dictámenes individuales INCONCLUSA cuando la evidencia revisada no permita acreditar el campo investigado. Conservar los registros, las incógnitas y los fundamentos; no excluir ni activar por este resultado. Cero casos sin dictamen no significa cero datos desconocidos. Esta resolución no cierra la auditoría general de 466 ni inicia P13/P14.

Actualización autorizada el 28 de octubre de 2026: mostrar por defecto el catálogo público de las 528 fichas editorialmente confirmadas, incluidas las que no tienen calendario acreditado. Separar visibilidad de estado_activa y conservar BR-VIGENCIA para el filtro de postulaciones abiertas y recomendaciones. Mostrar «Fechas por confirmar» cuando falta calendario e «Información en revisión» cuando la auditoría sigue inconclusa. No descartar por ausencia de fechas ni inventarlas; preservar UUID y originales. Esta autorización no inicia P13/P14 ni certifica vigencia por probabilidad.

Después de este contrato, leer `tasks/contexto.md` y `PLAN_MEJORAS.md`. Los conteos editoriales vigentes se reconstruyen desde `documentacion/auditoria_corpus/procesados/avance/resumen.json` y `pendientes_esenciales_actuales.csv`; los planes archivados contienen cifras históricas. Consultar solo los informes pertinentes a las candidatas en curso.
