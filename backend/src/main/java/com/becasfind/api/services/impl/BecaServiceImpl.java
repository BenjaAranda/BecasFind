package com.becasfind.api.services.impl;

import com.becasfind.api.models.dtos.BecaDTO;
import com.becasfind.api.models.dtos.CoberturaDTO;
import com.becasfind.api.models.dtos.BecaDetailDTO;
import com.becasfind.api.models.dtos.BecaRequest;
import com.becasfind.api.models.dtos.BecaSearchRequest;
import com.becasfind.api.models.dtos.DatoFaltante;
import com.becasfind.api.models.dtos.EstadoPostulacion;
import com.becasfind.api.models.dtos.FiltroAdminBecas;
import com.becasfind.api.models.dtos.FiltrosBecaDTO;
import com.becasfind.api.models.dtos.ResumenAdminBecasDTO;
import com.becasfind.api.models.dtos.FiltrosBecaDTO.Opcion;
import com.becasfind.api.models.dtos.DocumentoRequeridoDTO;
import com.becasfind.api.models.dtos.InstitucionDTO;
import com.becasfind.api.models.dtos.RegionDTO;
import com.becasfind.api.models.dtos.RequisitoPerfilDTO;
import com.becasfind.api.models.dtos.TipoBecaDTO;
import com.becasfind.api.models.dtos.TipoInstitucionDTO;
import com.becasfind.api.models.entities.Beca;
import com.becasfind.api.models.entities.DocumentoRequerido;
import com.becasfind.api.models.entities.Institucion;
import com.becasfind.api.models.entities.RequisitoPerfil;
import com.becasfind.api.models.entities.Region;
import com.becasfind.api.models.entities.TipoBeca;
import com.becasfind.api.models.entities.TipoInstitucion;
import com.becasfind.api.models.entities.Usuario;
import com.becasfind.api.repositories.BecaRepository;
import com.becasfind.api.repositories.DocumentoRequeridoRepository;
import com.becasfind.api.repositories.InstitucionRepository;
import com.becasfind.api.repositories.PerfilEstudianteRepository;
import com.becasfind.api.repositories.RegionRepository;
import com.becasfind.api.repositories.TipoBecaRepository;
import com.becasfind.api.repositories.UsuarioRepository;
import com.becasfind.api.services.BecaService;
import com.becasfind.api.services.BecaSpecifications;
import com.becasfind.api.services.CatalogoPublico;
import com.becasfind.api.services.SedesInstituciones;
import com.becasfind.api.services.RelevanciaInstituciones;
import jakarta.persistence.EntityNotFoundException;
import jakarta.persistence.Tuple;
import jakarta.persistence.criteria.JoinType;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.PageRequest;
import org.springframework.data.domain.Pageable;
import org.springframework.data.domain.Sort;
import org.springframework.data.jpa.domain.Specification;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.time.LocalDate;
import java.time.ZoneId;
import java.util.Collections;
import java.util.Comparator;
import java.util.HashMap;
import java.util.List;
import java.util.Locale;
import java.util.Map;
import java.util.stream.Collectors;

@Service
public class BecaServiceImpl implements BecaService {

    private static final Logger log = LoggerFactory.getLogger(BecaServiceImpl.class);

    @jakarta.persistence.PersistenceContext
    private jakarta.persistence.EntityManager entityManager;

    private final BecaRepository becaRepository;
    private final InstitucionRepository institucionRepository;
    private final TipoBecaRepository tipoBecaRepository;
    private final RegionRepository regionRepository;
    private final UsuarioRepository usuarioRepository;
    private final DocumentoRequeridoRepository documentoRequeridoRepository;
    private final PerfilEstudianteRepository perfilEstudianteRepository;
    private final jakarta.validation.Validator validator;
    private final CatalogoPublico catalogoPublico;
    private final SedesInstituciones sedesInstituciones;

    public BecaServiceImpl(BecaRepository becaRepository,
                           InstitucionRepository institucionRepository,
                           TipoBecaRepository tipoBecaRepository,
                           RegionRepository regionRepository,
                           UsuarioRepository usuarioRepository,
                           DocumentoRequeridoRepository documentoRequeridoRepository,
                           PerfilEstudianteRepository perfilEstudianteRepository,
                           jakarta.validation.Validator validator, CatalogoPublico catalogoPublico,
                           SedesInstituciones sedesInstituciones) {
        this.sedesInstituciones = sedesInstituciones;
        this.becaRepository = becaRepository;
        this.institucionRepository = institucionRepository;
        this.tipoBecaRepository = tipoBecaRepository;
        this.regionRepository = regionRepository;
        this.usuarioRepository = usuarioRepository;
        this.documentoRequeridoRepository = documentoRequeridoRepository;
        this.perfilEstudianteRepository = perfilEstudianteRepository;
        this.validator = validator;
        this.catalogoPublico = catalogoPublico;
    }

    @Override
    @Transactional(readOnly = true)
    public Page<BecaDTO> buscarBecas(Integer rsh, Double nem, Long regionId,
                                     String query, Long idTipoBeca, Long idInstitucion,
                                     Long idTipoInstitucion, String sort, Pageable pageable) {
        return buscar(rsh, nem, regionId, query, idTipoBeca, idInstitucion, idTipoInstitucion, sort, pageable,
                visibility(true, false), true);
    }

    @Override
    @Transactional(readOnly = true)
    public Page<BecaDTO> buscarCatalogo(Integer rsh, Double nem, Long regionId,
                                     String query, Long idTipoBeca, Long idInstitucion,
                                     Long idTipoInstitucion, String sort, Pageable pageable) {
        return buscar(rsh, nem, regionId, query, idTipoBeca, idInstitucion, idTipoInstitucion, sort, pageable,
                visibility(false, false), true);
    }

    @Override
    @Transactional(readOnly = true)
    public Page<BecaDTO> buscarPublicas(BecaSearchRequest request, boolean abiertas, Pageable pageable) {
        return buscar(request.getRsh(), request.getNem(),
                request.getRegionId() == null ? null : request.getRegionId().longValue(), request.getQuery(),
                request.getIdTipoBeca(), request.getIdInstitucion(), request.getIdTipoInstitucion(),
                request.getSort(), pageable, visibility(abiertas, request.isSoloEstatales()),
                !Boolean.FALSE.equals(request.getIncluirNacionales()));
    }

    private Specification<Beca> visibility(boolean abiertas, boolean estatales) {
        Specification<Beca> visibility = BecaSpecifications.isVigente();
        if (abiertas) {
            // Una beca que aún no abre sigue en el catálogo completo como «Próxima convocatoria».
            visibility = visibility.and(BecaSpecifications.hasStarted(java.time.Clock.system(ZoneId.of("America/Santiago"))));
        } else {
            visibility = visibility.or((root, criteria, cb) -> root.get("publicId").in(catalogoPublico.getPublicIds()));
        }
        return estatales ? visibility.and(BecaSpecifications.isStateBenefit()) : visibility;
    }

    @Override
    @Transactional(readOnly = true)
    public FiltrosBecaDTO filtrosPublicos(boolean abiertas, boolean estatales) {
        var cb = entityManager.getCriteriaBuilder();
        var query = cb.createTupleQuery();
        var beca = query.from(Beca.class);
        var region = beca.join("regiones", JoinType.LEFT);
        var tipo = beca.join("tipoBeca");
        var institucion = beca.join("institucion");
        var categoria = institucion.join("tipoInstitucion");
        query.multiselect(region.get("idRegion"), region.get("nombre"), tipo.get("idTipoBeca"), tipo.get("nombre"),
                institucion.get("idInstitucion"), institucion.get("nombre"), categoria.get("idTipoInst"), categoria.get("nombre"))
                .distinct(true).where(visibility(abiertas, estatales).toPredicate(beca, query, cb));

        Map<Long, Opcion> regiones = new HashMap<>(), tipos = new HashMap<>(), instituciones = new HashMap<>(), categorias = new HashMap<>();
        Map<Long, Integer> prioridad = new HashMap<>();
        var rows = entityManager.createQuery(query).getResultList();
        for (Tuple row : rows) {
            addOption(regiones, row, 0);
            addOption(tipos, row, 2);
            addOption(categorias, row, 6);
            String category = row.get(7, String.class);
            if (!"Municipal".equalsIgnoreCase(category)) {
                addOption(instituciones, row, 4);
                prioridad.put(row.get(4, Long.class), switch (category) {
                    case "Universidad" -> 0;
                    case "Instituto Profesional" -> 1;
                    case "Centro de Formación Técnica", "Centro de Formacion Tecnica" -> 2;
                    default -> 3;
                });
            }
        }
        var names = java.text.Collator.getInstance(Locale.forLanguageTag("es-CL"));
        Comparator<Opcion> alphabetic = Comparator.comparing(Opcion::nombre, names).thenComparing(Opcion::id);
        // «Universidad Adolfo Ibanez» y «Universidad Adolfo Ibáñez» son la misma casa de estudios: se muestra
        // una sola opción, con el nombre acentuado, y la búsqueda incluye las becas de ambas.
        Map<String, Opcion> sinDuplicados = new java.util.LinkedHashMap<>();
        for (Opcion option : instituciones.values()) {
            sinDuplicados.merge(normalizeInstitutionName(option.nombre()), option,
                    (a, b) -> acentos(b.nombre()) > acentos(a.nombre()) ? b : a);
        }
        // Combinaciones que existen de verdad (región, tipo, institución, categoría): el explorador ofrece en cada
        // filtro solo las opciones que dan resultados con los demás filtros elegidos. Una municipalidad no se
        // elige como institución, así que va sin institución.
        Map<Long, Long> representante = new HashMap<>();
        for (Opcion option : instituciones.values()) {
            representante.put(option.id(), sinDuplicados.get(normalizeInstitutionName(option.nombre())).id());
        }
        var combinaciones = new java.util.LinkedHashSet<List<Long>>();
        // Una beca sin región propia de una casa de estudios con sedes conocidas cuenta en cada región con sede;
        // sin sedes conocidas queda con región null, que el explorador lee como «todas las regiones».
        List<com.becasfind.api.models.entities.Region> todas = regionRepository.findAll();
        for (Tuple row : rows) {
            Long inst = representante.get(row.get(4, Long.class));
            List<Long> regionesFila = new java.util.ArrayList<>();
            String nombreInst = row.get(5, String.class);
            if (row.get(0, Long.class) != null) regionesFila.add(row.get(0, Long.class));
            else if ("Municipal".equals(row.get(7, String.class))) continue; // una municipalidad nunca es nacional
            else if (sedesInstituciones.conocida(nombreInst)) {
                for (var sede : todas) if (sedesInstituciones.tieneSedeEn(nombreInst, sede.getNombre())) regionesFila.add(sede.getIdRegion());
            } else regionesFila.add(null);
            for (Long regionFila : regionesFila) {
                combinaciones.add(java.util.Arrays.asList(regionFila, row.get(2, Long.class), inst, row.get(6, Long.class)));
            }
        }
        return new FiltrosBecaDTO(regiones.values().stream().sorted(alphabetic).toList(),
                tipos.values().stream().sorted(alphabetic).toList(),
                sinDuplicados.values().stream().sorted(Comparator.<Opcion>comparingInt(option -> prioridad.get(option.id()))
                        .thenComparing(alphabetic)).toList(), categorias.values().stream().sorted(alphabetic).toList(),
                List.copyOf(combinaciones));
    }

    private static void addOption(Map<Long, Opcion> options, Tuple row, int index) {
        Long id = row.get(index, Long.class);
        if (id != null) options.putIfAbsent(id, new Opcion(id, row.get(index + 1, String.class)));
    }

    private Page<BecaDTO> buscar(Integer rsh, Double nem, Long regionId,
                                     String query, Long idTipoBeca, Long idInstitucion,
                                     Long idTipoInstitucion, String sort, Pageable pageable, Specification<Beca> visibility,
                                     boolean includeNational) {
        validateSearch(rsh, nem, regionId, query, idTipoBeca, idInstitucion, idTipoInstitucion, pageable);
        Specification<Beca> spec = Specification
                .where(visibility)
                // Una ficha sin límite de RSH o NEM publicado no se descarta: casi ninguna lo publica.
                .and(BecaSpecifications.rshAllowsOrUnknown(rsh))
                .and(BecaSpecifications.nemAllowsOrUnknown(nem))
                .and(regionConSedes(regionId, includeNational))
                .and(BecaSpecifications.hasTextQuery(query))
                .and(BecaSpecifications.hasTipoBeca(idTipoBeca))
                .and(institucionOEquivalentes(idInstitucion))
                .and(BecaSpecifications.hasTipoInstitucion(idTipoInstitucion));

        boolean monetary = "montoAsc".equals(sort) || "montoDesc".equals(sort);
        boolean relevance = "relevancia".equals(sort);
        Pageable sorted = PageRequest.of(pageable.getPageNumber(), pageable.getPageSize(),
                monetary || relevance ? Sort.unsorted() : parseSort(sort));
        if (monetary) spec = spec.and(BecaSpecifications.orderByCoverage("montoDesc".equals(sort)));
        if (relevance) spec = spec.and(BecaSpecifications.orderByRelevance(prioridadesInstituciones(),
                LocalDate.now(ZoneId.of("America/Santiago")), query));
        return becaRepository.findAll(spec, sorted).map(this::toBecaDTO);
    }

    private Map<Long, Integer> prioridadesInstituciones() {
        return institucionRepository.findAll().stream().collect(Collectors.toMap(Institucion::getIdInstitucion,
                i -> RelevanciaInstituciones.prioridad(i.getNombre(),
                        i.getTipoInstitucion() == null ? null : i.getTipoInstitucion().getNombre())));
    }

    private Sort parseSort(String sort) {
        Sort primary = switch (sort == null || sort.isBlank() ? "fechaAsc" : sort) {
            case "fechaAsc"  -> Sort.by("fechaCierrePostulacion").ascending();
            case "fechaDesc" -> Sort.by("fechaCierrePostulacion").descending();
            default          -> throw new IllegalArgumentException("Orden de búsqueda no válido");
        };
        return primary.and(Sort.by("idBeca").ascending());
    }

    @Override
    @Transactional(readOnly = true)
    public Page<BecaDTO> listarAdministracion(FiltroAdminBecas filtro, Pageable pageable) {
        validateSearch(null, null, filtro.regionId(), filtro.query(), filtro.idTipoBeca(), filtro.idInstitucion(),
                filtro.idTipoInstitucion(), pageable);
        if (filtro.cierraEnDias() != null && (filtro.cierraEnDias() < 0 || filtro.cierraEnDias() > 365)) {
            throw new IllegalArgumentException("El plazo de cierre debe estar entre 0 y 365 días");
        }
        LocalDate hoy = hoyEnChile();
        Specification<Beca> spec = Specification.where(BecaSpecifications.hasTextQuery(filtro.query()))
                .and(BecaSpecifications.hasEstado(filtro.estado(), catalogoPublico.getEnRevision(), hoy))
                .and(BecaSpecifications.closesWithin(filtro.cierraEnDias(), hoy))
                .and(regionConSedes(filtro.regionId(), true))
                .and(BecaSpecifications.hasTipoBeca(filtro.idTipoBeca()))
                .and(institucionOEquivalentes(filtro.idInstitucion()))
                .and(BecaSpecifications.hasTipoInstitucion(filtro.idTipoInstitucion()))
                .and(BecaSpecifications.missing(filtro.falta()));
        if (filtro.publicada() != null) {
            var publicas = visibility(false, false);
            spec = spec.and(filtro.publicada() ? publicas : noCumple(publicas));
        }
        if (filtro.informacion() != null) {
            // Si la ficha ya se completó y volvió al explorador, deja de contar como apartada.
            var apartadas = catalogoPublico.apartadas(filtro.informacion());
            spec = spec.and((root, query, cb) -> root.get("publicId").in(apartadas)).and(noCumple(visibility(false, false)));
        }
        if (filtro.activa() != null) {
            spec = spec.and((root, query, cb) -> cb.equal(root.get("estadoActiva"), filtro.activa()));
        }
        // El mismo orden «Más relevantes» del explorador; al filtrar por cierre, primero lo que vence antes.
        boolean porCierre = filtro.cierraEnDias() != null;
        if (!porCierre) spec = spec.and(BecaSpecifications.orderByRelevance(prioridadesInstituciones(), hoy, filtro.query()));
        Pageable sorted = PageRequest.of(pageable.getPageNumber(), pageable.getPageSize(),
                porCierre ? parseSort("fechaAsc") : Sort.unsorted());
        return becaRepository.findAll(spec, sorted).map(beca -> {
            BecaDTO dto = toBecaDTO(beca);
            dto.setPublicada(catalogoPublico.publicada(beca.getPublicId(), beca.getEstadoActiva(),
                    beca.getFechaCierrePostulacion(), hoy));
            var apartada = catalogoPublico.apartada(beca.getPublicId());
            if (apartada != null && !dto.getPublicada()) {
                dto.setInformacion(apartada.informacion());
                dto.setMotivoInformacion(apartada.motivo());
            }
            return dto;
        });
    }

    /** Complemento exacto: una fecha desconocida cuenta como «no cumple» y no se pierde, como pasaría con NOT en SQL. */
    private static Specification<Beca> noCumple(Specification<Beca> condicion) {
        return (root, query, cb) -> cb.equal(cb.<Integer>selectCase()
                .when(condicion.toPredicate(root, query, cb), 1).otherwise(0), 0);
    }

    private static LocalDate hoyEnChile() {
        return LocalDate.now(ZoneId.of("America/Santiago"));
    }

    private static final int DIAS_CIERRE_PRONTO = 30;
    private static final int MESES_CIERRE = 12;
    private static final int INSTITUCIONES_RESUMEN = 10;

    @Override
    @Transactional(readOnly = true)
    public ResumenAdminBecasDTO resumenAdministracion() {
        LocalDate hoy = hoyEnChile();
        long publicadas = 0, activas = 0, cierranPronto = 0;
        var porEstado = new java.util.EnumMap<EstadoPostulacion, Long>(EstadoPostulacion.class);
        for (var estado : EstadoPostulacion.values()) porEstado.put(estado, 0L);
        // Solo las columnas que se cuentan: son cientos de fichas y las descripciones pesan.
        var filas = entityManager.createQuery("select b.publicId, b.estadoActiva, b.convocatoriaAnual, "
                + "b.fechaInicioPostulacion, b.fechaCierrePostulacion, b.idBeca, t.idTipoBeca, t.nombre, "
                + "i.idInstitucion, i.nombre, c.idTipoInst, c.nombre from Beca b left join b.tipoBeca t "
                + "left join b.institucion i left join i.tipoInstitucion c", Tuple.class).getResultList();
        Map<Long, List<Long>> regionesPropias = new HashMap<>();
        for (Tuple fila : entityManager.createQuery("select b.idBeca, r.idRegion from Beca b join b.regiones r", Tuple.class).getResultList()) {
            regionesPropias.computeIfAbsent(fila.get(0, Long.class), id -> new java.util.ArrayList<>()).add(fila.get(1, Long.class));
        }
        var regiones = regionRepository.findAll();
        var porCategoria = new Conteos();
        var porTipo = new Conteos();
        var porRegion = new Conteos();
        var porInstitucion = new Conteos();
        // Sin becas también se muestra la región: un cero ahí es justo lo que conviene ver.
        for (var region : regiones) porRegion.sumar(region.getIdRegion(), region.getIdRegion(), region.getNombre(), 0);
        var cierres = new java.util.LinkedHashMap<java.time.YearMonth, Long>();
        for (int i = 0; i < MESES_CIERRE; i++) cierres.put(java.time.YearMonth.from(hoy).plusMonths(i), 0L);
        for (Tuple fila : filas) {
            var id = fila.get(0, java.util.UUID.class);
            Boolean activa = fila.get(1, Boolean.class);
            LocalDate cierre = fila.get(4, LocalDate.class);
            if (catalogoPublico.publicada(id, activa, cierre, hoy)) publicadas++;
            if (Boolean.TRUE.equals(activa)) activas++;
            if (CatalogoPublico.vigente(activa, cierre, hoy)) {
                if (!cierre.isAfter(hoy.plusDays(DIAS_CIERRE_PRONTO))) cierranPronto++;
                cierres.computeIfPresent(java.time.YearMonth.from(cierre), (mes, total) -> total + 1);
            }
            var estado = catalogoPublico.getEnRevision().contains(id) ? EstadoPostulacion.EN_REVISION
                    : EstadoPostulacion.calcular(activa, fila.get(2, Boolean.class), fila.get(3, LocalDate.class), cierre, hoy);
            porEstado.merge(estado, 1L, Long::sum);
            String institucion = fila.get(9, String.class), categoria = fila.get(11, String.class);
            porTipo.sumar(fila.get(6, Long.class), fila.get(6, Long.class), fila.get(7, String.class), 1);
            porCategoria.sumar(fila.get(10, Long.class), fila.get(10, Long.class), categoria, 1);
            // Los duplicados que solo difieren en tildes cuentan juntos, igual que en el filtro por institución.
            porInstitucion.sumar(normalizeInstitutionName(institucion), fila.get(8, Long.class), institucion, 1);
            var propias = regionesPropias.get(fila.get(5, Long.class));
            for (var region : regiones) {
                // La misma regla de regionConSedes: sin región propia vale donde hay sede, o en todo el país.
                boolean ofrecida = propias != null ? propias.contains(region.getIdRegion())
                        : !"Municipal".equals(categoria) && (!sedesInstituciones.conocida(institucion)
                                || sedesInstituciones.tieneSedeEn(institucion, region.getNombre()));
                if (ofrecida) porRegion.sumar(region.getIdRegion(), region.getIdRegion(), region.getNombre(), 1);
            }
        }
        var datosFaltantes = new java.util.EnumMap<DatoFaltante, Long>(DatoFaltante.class);
        for (var dato : DatoFaltante.values()) datosFaltantes.put(dato, becaRepository.count(BecaSpecifications.missing(dato)));
        return new ResumenAdminBecasDTO(filas.size(), publicadas, filas.size() - publicadas, activas,
                filas.size() - activas, cierranPronto, DIAS_CIERRE_PRONTO, porEstado, porCategoria.deMayorAMenor(),
                porTipo.deMayorAMenor(), porRegion.deMayorAMenor(),
                porInstitucion.deMayorAMenor().stream().limit(INSTITUCIONES_RESUMEN).toList(),
                cierres.entrySet().stream().map(mes -> new ResumenAdminBecasDTO.Mes(mes.getKey().toString(), mes.getValue())).toList(),
                datosFaltantes);
    }

    /** Suma becas por grupo; un grupo sin id (dato no cargado) no se cuenta. */
    private static final class Conteos {
        private final Map<Object, ResumenAdminBecasDTO.Conteo> grupos = new HashMap<>();

        void sumar(Object clave, Long id, String nombre, long cantidad) {
            if (id == null) return;
            grupos.merge(clave, new ResumenAdminBecasDTO.Conteo(id, nombre, cantidad), (a, b) -> {
                var visible = acentos(b.nombre()) > acentos(a.nombre()) ? b : a;
                return new ResumenAdminBecasDTO.Conteo(visible.id(), visible.nombre(), a.total() + b.total());
            });
        }

        List<ResumenAdminBecasDTO.Conteo> deMayorAMenor() {
            return grupos.values().stream().sorted(Comparator.comparingLong(ResumenAdminBecasDTO.Conteo::total).reversed()
                    .thenComparing(ResumenAdminBecasDTO.Conteo::nombre)).toList();
        }
    }

    private void validateSearch(Integer rsh, Double nem, Long regionId, String query,
                                Long idTipoBeca, Long idInstitucion, Long idTipoInstitucion, Pageable pageable) {
        validatePage(pageable);
        if (rsh != null && (rsh < 0 || rsh > 100)) throw new IllegalArgumentException("El RSH debe estar entre 0 y 100");
        if (nem != null && (!Double.isFinite(nem) || nem < 1 || nem > 7)) {
            throw new IllegalArgumentException("El NEM debe estar entre 1,0 y 7,0");
        }
        if (query != null && query.length() > 200) throw new IllegalArgumentException("La búsqueda admite hasta 200 caracteres");
        for (Long id : java.util.Arrays.asList(regionId, idTipoBeca, idInstitucion, idTipoInstitucion)) {
            if (id != null && id <= 0) throw new IllegalArgumentException("Los identificadores de filtros deben ser positivos");
        }
    }

    private void validatePage(Pageable pageable) {
        if (pageable == null || pageable.isUnpaged() || pageable.getPageSize() > 100) {
            throw new IllegalArgumentException("Solicita una página de entre 1 y 100 resultados");
        }
    }

    @Override
    @Transactional(readOnly = true)
    public Page<BecaDTO> recomendarBecas(String email, Pageable pageable) {
        validatePage(pageable);
        var perfilOpt = perfilEstudianteRepository
                .findByUsuarioIdUsuario(usuarioRepository.findByEmailAndActivoTrue(email)
                        .orElseThrow(() -> new EntityNotFoundException("Usuario no encontrado"))
                        .getIdUsuario());

        if (perfilOpt.isEmpty()) {
            return Page.empty(pageable);
        }

        var perfil = perfilOpt.get();
        Integer rsh = perfil.getRshPorcentaje();
        Double nem = perfil.getNemPromedio() != null ? perfil.getNemPromedio().doubleValue() : null;
        Long regionId = perfil.getRegion() != null ? perfil.getRegion().getIdRegion() : null;
        validateSearch(rsh, nem, regionId, null, null, null, null, pageable);
        // Todo el catálogo público salvo las cerradas. La mayoría de las fichas no publica
        // límites de RSH o NEM, así que un dato faltante no descarta la beca.
        var clock = java.time.Clock.system(java.time.ZoneId.of("America/Santiago"));
        var ownInstitutions = equivalentInstitutions(perfil.getInstitucion());
        Specification<Beca> spec = Specification.where(visibility(false, false))
                .and(BecaSpecifications.isNotClosed(clock))
                .and(BecaSpecifications.rshAllowsOrUnknown(rsh))
                .and(BecaSpecifications.nemAllowsOrUnknown(nem))
                .and(BecaSpecifications.hasRegion(regionId, true))
                .and(BecaSpecifications.excludesOtherEducationalInstitutions(ownInstitutions))
                .and(BecaSpecifications.orderByProfileFit(clock, ownInstitutions, regionId, rsh, nem));
        return becaRepository.findAll(spec, PageRequest.of(pageable.getPageNumber(), pageable.getPageSize()))
                .map(this::toBecaDTO);
    }

    /**
     * La institución del perfil y sus duplicados que solo difieren en tildes o mayúsculas
     * («Universidad del Bío-Bío» y «Universidad del Bio-Bio»), para no perder becas de la misma casa de estudios.
     */
    private java.util.Set<Long> equivalentInstitutions(Institucion institucion) {
        if (institucion == null) return java.util.Set.of();
        String key = normalizeInstitutionName(institucion.getNombre());
        var ids = new java.util.HashSet<Long>();
        ids.add(institucion.getIdInstitucion());
        for (Institucion candidate : institucionRepository.findAll()) {
            if (key.equals(normalizeInstitutionName(candidate.getNombre()))) ids.add(candidate.getIdInstitucion());
        }
        return ids;
    }

    private static long acentos(String name) {
        return name.chars().filter(c -> c > 127).count();
    }

    /**
     * Filtro por región: becas asignadas a la región y, si se incluyen las nacionales, las becas sin región propia
     * cuya institución tiene sede ahí o no tiene sedes registradas (Estado, JUNAEB, institutos con sedes en todo el país).
     * Una municipalidad sin región asignada no se trata como nacional.
     */
    private Specification<Beca> regionConSedes(Long regionId, boolean includeNational) {
        if (regionId == null) return null;
        if (!includeNational) return BecaSpecifications.hasRegion(regionId, false);
        String nombreRegion = regionRepository.findById(regionId).map(com.becasfind.api.models.entities.Region::getNombre).orElse("");
        // Instituciones cuyas becas sin región no van en esta región: municipalidades y casas de estudio sin sede ahí.
        var fuera = new java.util.ArrayList<Long>();
        for (Tuple inst : entityManager.createQuery("select i.idInstitucion, i.nombre, t.nombre from Institucion i join i.tipoInstitucion t", Tuple.class).getResultList()) {
            String nombre = inst.get(1, String.class);
            boolean municipal = "Municipal".equals(inst.get(2, String.class));
            if (municipal || (sedesInstituciones.conocida(nombre) && !sedesInstituciones.tieneSedeEn(nombre, nombreRegion))) fuera.add(inst.get(0, Long.class));
        }
        return (root, query, cb) -> {
            var regionJoin = root.joinSet("regiones", jakarta.persistence.criteria.JoinType.LEFT);
            var exacta = cb.equal(regionJoin.get("idRegion"), regionId);
            var sinRegion = cb.isNull(regionJoin.get("idRegion"));
            if (!fuera.isEmpty()) sinRegion = cb.and(sinRegion, cb.not(root.get("institucion").get("idInstitucion").in(fuera)));
            return cb.or(exacta, sinRegion);
        };
    }

    /** El filtro por institución incluye sus duplicados que solo difieren en tildes. */
    private Specification<Beca> institucionOEquivalentes(Long idInstitucion) {
        if (idInstitucion == null) return null;
        java.util.Set<Long> ids = institucionRepository.findById(idInstitucion).map(this::equivalentInstitutions)
                .orElse(java.util.Set.of(idInstitucion));
        return (root, query, cb) -> root.get("institucion").get("idInstitucion").in(ids);
    }

    private static String normalizeInstitutionName(String name) {
        return java.text.Normalizer.normalize(name == null ? "" : name, java.text.Normalizer.Form.NFD)
                .replaceAll("\\p{M}", "").toLowerCase(java.util.Locale.ROOT).replaceAll("\\s+", " ").strip();
    }

    @Override
    @Transactional(readOnly = true)
    public BecaDetailDTO findById(Long id) {
        Beca beca = becaRepository.findByIdWithDetails(id)
                .orElseThrow(() -> new EntityNotFoundException("Beca no encontrada con ID: " + id));
        return toBecaDetailDTO(beca);
    }

    @Override
    @Transactional(readOnly = true)
    public BecaDetailDTO findByPublicId(java.util.UUID id) {
        Beca beca = becaRepository.findByPublicId(id)
                .filter(item -> Boolean.TRUE.equals(item.getEstadoActiva())
                        && item.getFechaCierrePostulacion() != null)
                .orElseThrow(() -> new EntityNotFoundException("Beca no encontrada"));
        return toBecaDetailDTO(beca);
    }

    @Override
    @Transactional(readOnly = true)
    public BecaDetailDTO findCatalogoByPublicId(java.util.UUID id) {
        Beca beca = becaRepository.findByPublicId(id)
                .filter(item -> catalogoPublico.getPublicIds().contains(id)
                        || com.becasfind.api.models.dtos.EstadoPostulacion.calcular(item.getEstadoActiva(),
                        item.getFechaInicioPostulacion(), item.getFechaCierrePostulacion())
                        == com.becasfind.api.models.dtos.EstadoPostulacion.ABIERTA)
                .orElseThrow(() -> new EntityNotFoundException("Beca no encontrada"));
        return toBecaDetailDTO(beca);
    }

    @Override
    @Transactional
    public BecaDTO create(Long userId, BecaRequest request) {
        validateCoverage(request.getCobertura());
        Usuario usuarioCreador = usuarioRepository.findById(userId)
                .orElseThrow(() -> new EntityNotFoundException("Usuario no encontrado con ID: " + userId));

        Institucion institucion = institucionRepository.findById(request.getIdInstitucion())
                .orElseThrow(() -> new EntityNotFoundException("Institucion no encontrada"));

        TipoBeca tipoBeca = tipoBecaRepository.findById(request.getIdTipoBeca())
                .orElseThrow(() -> new EntityNotFoundException("Tipo de beca no encontrado"));

        Beca beca = new Beca();
        beca.setNombre(request.getNombre());
        beca.setDescripcionCorta(request.getDescripcionCorta());
        beca.setDescripcionLarga(request.getDescripcionLarga());
        beca.setMontoCobertura(request.getMontoCobertura());
        applyCoverage(beca, request.getCobertura());
        beca.setFechaInicioPostulacion(request.getFechaInicioPostulacion());
        beca.setFechaCierrePostulacion(request.getFechaCierrePostulacion());
        beca.setUrlOficial(request.getUrlOficial());
        beca.setEstadoActiva(request.getEstadoActiva() != null ? request.getEstadoActiva() : true);
        beca.setInstitucion(institucion);
        beca.setTipoBeca(tipoBeca);
        beca.setUsuarioCreador(usuarioCreador);

        if (request.getRegionesIds() != null && !request.getRegionesIds().isEmpty()) {
            List<Region> regiones = resolveRegiones(request.getRegionesIds());
            beca.setRegiones(new java.util.HashSet<>(regiones));
        }

        RequisitoPerfil requisito = new RequisitoPerfil();
        requisito.setBeca(beca);
        requisito.setRshMaximoPorcentaje(request.getRshMaximoPorcentaje());
        requisito.setNemMinimo(request.getNemMinimo());
        requisito.setPaesMinimo(request.getPaesMinimo());
        requisito.setEsParaPrimerAnio(request.getEsParaPrimerAnio() != null ? request.getEsParaPrimerAnio() : false);
        requisito.setEsParaCursoSuperior(request.getEsParaCursoSuperior() != null ? request.getEsParaCursoSuperior() : false);
        beca.setRequisitoPerfil(requisito);

        beca = becaRepository.saveAndFlush(beca);

        if (request.getDocumentosRequeridos() != null && !request.getDocumentosRequeridos().isEmpty()) {
            for (DocumentoRequeridoDTO docDto : request.getDocumentosRequeridos()) {
                DocumentoRequerido doc = new DocumentoRequerido();
                doc.setBeca(beca);
                doc.setNombreDocumento(docDto.getNombreDocumento());
                doc.setEsObligatorio(docDto.getEsObligatorio() != null ? docDto.getEsObligatorio() : true);
                documentoRequeridoRepository.save(doc);
            }
        }

        log.info("Beca creada: {} (ID: {}) por usuario {}", beca.getNombre(), beca.getIdBeca(), userId);
        return toBecaDTO(beca);
    }

    @Override
    @Transactional
    public BecaDTO update(Long id, BecaRequest request) {
        validateCoverage(request.getCobertura());
        Beca beca = becaRepository.findById(id)
                .orElseThrow(() -> new EntityNotFoundException("Beca no encontrada con ID: " + id));

        if (request.getVersion() != null && !request.getVersion().equals(beca.getVersion())) {
            throw new org.springframework.orm.ObjectOptimisticLockingFailureException(Beca.class, id);
        }

        // Child-only edits must also invalidate stale administrative forms.
        entityManager.lock(beca, jakarta.persistence.LockModeType.PESSIMISTIC_FORCE_INCREMENT);

        Institucion institucion = institucionRepository.findById(request.getIdInstitucion())
                .orElseThrow(() -> new EntityNotFoundException("Institucion no encontrada"));

        TipoBeca tipoBeca = tipoBecaRepository.findById(request.getIdTipoBeca())
                .orElseThrow(() -> new EntityNotFoundException("Tipo de beca no encontrado"));

        beca.setNombre(request.getNombre());
        beca.setDescripcionCorta(request.getDescripcionCorta());
        beca.setDescripcionLarga(request.getDescripcionLarga());
        beca.setMontoCobertura(request.getMontoCobertura());
        applyCoverage(beca, request.getCobertura());
        beca.setFechaInicioPostulacion(request.getFechaInicioPostulacion());
        beca.setFechaCierrePostulacion(request.getFechaCierrePostulacion());
        beca.setUrlOficial(request.getUrlOficial());
        beca.setEstadoActiva(request.getEstadoActiva() != null ? request.getEstadoActiva() : beca.getEstadoActiva());
        beca.setInstitucion(institucion);
        beca.setTipoBeca(tipoBeca);

        if (request.getRegionesIds() != null) {
            List<Region> regiones = resolveRegiones(request.getRegionesIds());
            beca.setRegiones(new java.util.HashSet<>(regiones));
        }

        if (beca.getRequisitoPerfil() == null) {
            RequisitoPerfil requisito = new RequisitoPerfil();
            requisito.setBeca(beca);
            beca.setRequisitoPerfil(requisito);
        }
        if (beca.getRequisitoPerfil() != null) {
            RequisitoPerfil requisito = beca.getRequisitoPerfil();
            requisito.setRshMaximoPorcentaje(request.getRshMaximoPorcentaje());
            requisito.setNemMinimo(request.getNemMinimo());
            requisito.setPaesMinimo(request.getPaesMinimo());
            if (request.getEsParaPrimerAnio() != null) {
                requisito.setEsParaPrimerAnio(request.getEsParaPrimerAnio());
            }
            if (request.getEsParaCursoSuperior() != null) {
                requisito.setEsParaCursoSuperior(request.getEsParaCursoSuperior());
            }
        }

        beca = becaRepository.saveAndFlush(beca);

        if (request.getDocumentosRequeridos() != null) {
            documentoRequeridoRepository.deleteByBecaIdBeca(beca.getIdBeca());
            for (DocumentoRequeridoDTO docDto : request.getDocumentosRequeridos()) {
                DocumentoRequerido doc = new DocumentoRequerido();
                doc.setBeca(beca);
                doc.setNombreDocumento(docDto.getNombreDocumento());
                doc.setEsObligatorio(docDto.getEsObligatorio() != null ? docDto.getEsObligatorio() : true);
                documentoRequeridoRepository.save(doc);
            }
        }

        log.info("Beca actualizada: {} (ID: {})", beca.getNombre(), beca.getIdBeca());
        return toBecaDTO(beca);
    }

    @Override
    @Transactional
    public void delete(Long id) {
        Beca beca = becaRepository.findById(id)
                .orElseThrow(() -> new EntityNotFoundException("Beca no encontrada con ID: " + id));
        becaRepository.delete(beca);
        log.info("Beca eliminada: {} (ID: {})", beca.getNombre(), id);
    }

    private void applyCoverage(Beca beca, CoberturaDTO coverage) {
        if (coverage == null) return;
        beca.setCoberturaTipo(coverage.getTipo());
        beca.setCoberturaImporte(coverage.getImporte());
        beca.setCoberturaMoneda(coverage.getMoneda());
        beca.setCoberturaPeriodicidad(coverage.getPeriodicidad());
        beca.setCoberturaPorcentaje(coverage.getPorcentaje());
    }

    private void validateCoverage(CoberturaDTO coverage) {
        if (coverage != null && !validator.validate(coverage).isEmpty()) {
            throw new IllegalArgumentException("La cobertura estructurada no es válida");
        }
    }

    private CoberturaDTO toCoverage(Beca beca) {
        CoberturaDTO coverage = new CoberturaDTO();
        coverage.setTipo(beca.getCoberturaTipo());
        coverage.setImporte(beca.getCoberturaImporte());
        coverage.setMoneda(beca.getCoberturaMoneda());
        coverage.setPeriodicidad(beca.getCoberturaPeriodicidad());
        coverage.setPorcentaje(beca.getCoberturaPorcentaje());
        return coverage;
    }

    private List<Region> resolveRegiones(List<Long> ids) {
        List<Region> regiones = regionRepository.findAllById(ids);
        if (regiones.size() != new java.util.HashSet<>(ids).size()) {
            throw new EntityNotFoundException("Una o más regiones no existen");
        }
        return regiones;
    }

    private BecaDTO toBecaDTO(Beca beca) {
        return BecaDTO.builder()
                .idBeca(beca.getIdBeca())
                .version(beca.getVersion())
                .publicId(beca.getPublicId())
                .nombre(beca.getNombre())
                .estadoActiva(beca.getEstadoActiva())
                .estadoPostulacion(catalogoPublico.estado(beca))
                .convocatoriaAnual(beca.getConvocatoriaAnual())
                .periodoPostulacion(beca.getPeriodoPostulacion())
                .descripcionCorta(beca.getDescripcionCorta())
                .montoCobertura(beca.getMontoCobertura())
                .cobertura(toCoverage(beca))
                .fechaInicioPostulacion(beca.getFechaInicioPostulacion())
                .fechaCierrePostulacion(beca.getFechaCierrePostulacion())
                .urlOficial(beca.getUrlOficial())
                .nombreInstitucion(beca.getInstitucion() != null ? beca.getInstitucion().getNombre() : null)
                .nombreTipoBeca(beca.getTipoBeca() != null ? beca.getTipoBeca().getNombre() : null)
                .nombreRegion(beca.getRegiones() != null && !beca.getRegiones().isEmpty()
                        ? beca.getRegiones().stream().map(Region::getNombre).sorted().collect(Collectors.joining(", "))
                        : "Nacional")
                .build();
    }

    private BecaDetailDTO toBecaDetailDTO(Beca beca) {
        List<RegionDTO> regionesDTO = beca.getRegiones() != null
                ? beca.getRegiones().stream()
                        .map(r -> RegionDTO.builder()
                                .idRegion(r.getIdRegion())
                                .nombre(r.getNombre())
                                .abreviatura(r.getAbreviatura())
                                .build())
                        .collect(Collectors.toList())
                : Collections.emptyList();

        InstitucionDTO institucionDTO = null;
        if (beca.getInstitucion() != null) {
            Institucion inst = beca.getInstitucion();
            TipoInstitucionDTO tipoDTO = null;
            if (inst.getTipoInstitucion() != null) {
                tipoDTO = TipoInstitucionDTO.builder()
                        .idTipoInst(inst.getTipoInstitucion().getIdTipoInst())
                        .nombre(inst.getTipoInstitucion().getNombre())
                        .build();
            }
            institucionDTO = InstitucionDTO.builder()
                    .idInstitucion(inst.getIdInstitucion())
                    .rut(inst.getRut())
                    .nombre(inst.getNombre())
                    .sitioWeb(inst.getSitioWeb())
                    .contactoEmail(inst.getContactoEmail())
                    .tipoInstitucion(tipoDTO)
                    .build();
        }

        TipoBecaDTO tipoBecaDTO = null;
        if (beca.getTipoBeca() != null) {
            tipoBecaDTO = TipoBecaDTO.builder()
                    .idTipoBeca(beca.getTipoBeca().getIdTipoBeca())
                    .nombre(beca.getTipoBeca().getNombre())
                    .build();
        }

        RequisitoPerfilDTO requisitoDTO = null;
        if (beca.getRequisitoPerfil() != null) {
            RequisitoPerfil rp = beca.getRequisitoPerfil();
            requisitoDTO = RequisitoPerfilDTO.builder()
                    .idRequisito(rp.getIdRequisito())
                    .rshMaximoPorcentaje(rp.getRshMaximoPorcentaje())
                    .nemMinimo(rp.getNemMinimo())
                    .paesMinimo(rp.getPaesMinimo())
                    .esParaPrimerAnio(rp.getEsParaPrimerAnio())
                    .esParaCursoSuperior(rp.getEsParaCursoSuperior())
                    .build();
        }

        List<DocumentoRequeridoDTO> documentosDTO = beca.getDocumentosRequeridos() != null
                ? beca.getDocumentosRequeridos().stream()
                        .map(d -> DocumentoRequeridoDTO.builder()
                                .idDocumento(d.getIdDocumento())
                                .nombreDocumento(d.getNombreDocumento())
                                .esObligatorio(d.getEsObligatorio())
                                .build())
                        .collect(Collectors.toList())
                : Collections.emptyList();

        return BecaDetailDTO.builder()
                .idBeca(beca.getIdBeca())
                .version(beca.getVersion())
                .publicId(beca.getPublicId())
                .nombre(beca.getNombre())
                .descripcionCorta(beca.getDescripcionCorta())
                .descripcionLarga(beca.getDescripcionLarga())
                .montoCobertura(beca.getMontoCobertura())
                .cobertura(toCoverage(beca))
                .fechaInicioPostulacion(beca.getFechaInicioPostulacion())
                .fechaCierrePostulacion(beca.getFechaCierrePostulacion())
                .urlOficial(beca.getUrlOficial())
                .estadoActiva(beca.getEstadoActiva())
                .estadoPostulacion(catalogoPublico.estado(beca))
                .convocatoriaAnual(beca.getConvocatoriaAnual())
                .periodoPostulacion(beca.getPeriodoPostulacion())
                .institucion(institucionDTO)
                .tipoBeca(tipoBecaDTO)
                .regiones(regionesDTO)
                .requisitoPerfil(requisitoDTO)
                .documentosRequeridos(documentosDTO)
                .build();
    }
}
