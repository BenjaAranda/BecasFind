package com.becasfind.api.services;

import com.becasfind.api.models.dtos.DatoFaltante;
import com.becasfind.api.models.dtos.EstadoPostulacion;
import com.becasfind.api.models.entities.Beca;
import org.springframework.data.jpa.domain.Specification;

import jakarta.persistence.criteria.CriteriaBuilder;
import jakarta.persistence.criteria.Expression;
import jakarta.persistence.criteria.JoinType;
import jakarta.persistence.criteria.Predicate;
import jakarta.persistence.criteria.Root;
import jakarta.persistence.criteria.SetJoin;
import java.math.BigDecimal;
import java.time.Clock;
import java.time.LocalDate;
import java.time.ZoneId;
import java.util.ArrayList;
import java.util.List;
import java.util.Locale;

public final class BecaSpecifications {

    private BecaSpecifications() {
    }

    /**
     * BR-VIGENCIA: activa y cierre inclusivo según el día de negocio en Chile.
     */
    public static Specification<Beca> isVigente() {
        return isVigente(Clock.system(ZoneId.of("America/Santiago")));
    }

    public static Specification<Beca> isVigente(Clock clock) {
        LocalDate today = LocalDate.now(clock);
        return (root, query, cb) -> cb.and(cb.isTrue(root.get("estadoActiva")),
                cb.greaterThanOrEqualTo(root.get("fechaCierrePostulacion"), today));
    }

    /** La postulación ya comenzó, según el día en Chile, o no tiene fecha de inicio publicada. */
    public static Specification<Beca> hasStarted(Clock clock) {
        LocalDate today = LocalDate.now(clock);
        return (root, query, cb) -> cb.or(cb.isNull(root.get("fechaInicioPostulacion")),
                cb.lessThanOrEqualTo(root.get("fechaInicioPostulacion"), today));
    }

    /**
     * BR-RSH (LIMITE SUPERIOR): rp.rsh_maximo_porcentaje >= parametroRsh.
     * Estudiante con RSH 60% ve becas de 60%+, no ve becas de 40%.
     */
    public static Specification<Beca> hasRshMax(Integer rsh) {
        if (rsh == null) return null;

        return (root, query, cb) -> {
            var requisitoJoin = root.join("requisitoPerfil", JoinType.LEFT);
            return cb.greaterThanOrEqualTo(requisitoJoin.get("rshMaximoPorcentaje"), rsh);
        };
    }

    /**
     * BR-NEM (LIMITE INFERIOR): rp.nem_minimo <= parametroNem.
     * Estudiante con NEM 5.5 ve becas de 5.5-, no ve becas de 6.0+.
     */
    public static Specification<Beca> hasNemMin(Double nem) {
        if (nem == null) return null;

        return (root, query, cb) -> {
            var requisitoJoin = root.join("requisitoPerfil", JoinType.LEFT);
            return cb.lessThanOrEqualTo(requisitoJoin.get("nemMinimo"), BigDecimal.valueOf(nem));
        };
    }

    /**
     * BR-REGION: Becas con regionId en BecaRegion O becas sin regiones (nacionales).
     */
    public static Specification<Beca> hasRegionOrNational(Long regionId) {
        return hasRegion(regionId, true);
    }

    public static Specification<Beca> hasRegion(Long regionId, boolean includeNational) {
        if (regionId == null) return null;

        return (root, query, cb) -> {
            SetJoin<Beca, ?> regionJoin = root.joinSet("regiones", JoinType.LEFT);
            var exact = cb.equal(regionJoin.get("idRegion"), regionId);
            return includeNational ? cb.or(exact, cb.isNull(regionJoin.get("idRegion"))) : exact;
        };
    }

    public static Specification<Beca> isStateBenefit() {
        return (root, query, cb) -> {
            var institution = root.get("institucion");
            return cb.or(cb.equal(institution.get("tipoInstitucion").get("nombre"), "Organismo Gubernamental"),
                    cb.like(cb.lower(institution.get("nombre")), "junaeb / %"));
        };
    }

    /**
     * BR-TEXT: cada palabra útil de la búsqueda debe aparecer en el nombre, la descripción corta, la institución
     * o el tipo de beca, en cualquier orden y sin importar tildes ni mayúsculas («universidad catolica»,
     * «becas pucv», «deportiva duoc uc»).
     */
    public static Specification<Beca> hasTextQuery(String queryText) {
        if (queryText == null || queryText.isBlank()) return null;
        var terminos = TextoBusqueda.terminos(queryText);
        if (terminos.isEmpty()) return null;

        return (root, cq, cb) -> {
            List<Expression<String>> campos = List.of(normalizado(cb, root.get("nombre")),
                    normalizado(cb, root.get("descripcionCorta")),
                    normalizado(cb, root.get("institucion").get("nombre")),
                    normalizado(cb, root.get("tipoBeca").get("nombre")));
            List<Predicate> todos = new ArrayList<>();
            for (var alternativas : terminos) {
                List<Predicate> alguno = new ArrayList<>();
                for (var campo : campos) for (var alternativa : alternativas) alguno.add(contiene(cb, campo, alternativa));
                todos.add(cb.or(alguno.toArray(Predicate[]::new)));
            }
            return cb.and(todos.toArray(Predicate[]::new));
        };
    }

    /**
     * 0 si el nombre de la beca trae todas las palabras buscadas, 1 si alguna está solo en otro campo; null sin
     * texto. Nunca un literal: PostgreSQL lee «ORDER BY 0» como número de columna y falla.
     */
    static Expression<Integer> coincidenciaEnNombre(Root<Beca> root, CriteriaBuilder cb, String queryText) {
        var terminos = queryText == null || queryText.isBlank() ? List.<List<TextoBusqueda.Alternativa>>of()
                : TextoBusqueda.terminos(queryText);
        if (terminos.isEmpty()) return null;
        var nombre = normalizado(cb, root.get("nombre"));
        List<Predicate> todos = new ArrayList<>();
        for (var alternativas : terminos) {
            todos.add(cb.or(alternativas.stream().map(a -> contiene(cb, nombre, a)).toArray(Predicate[]::new)));
        }
        return cb.<Integer>selectCase().when(cb.and(todos.toArray(Predicate[]::new)), 0).otherwise(1);
    }

    private static Predicate contiene(CriteriaBuilder cb, Expression<String> campo, TextoBusqueda.Alternativa alternativa) {
        String literal = TextoBusqueda.escaparLike(alternativa.texto());
        if (!alternativa.inicioDePalabra()) return cb.like(campo, "%" + literal + "%", '!');
        return cb.or(cb.like(campo, literal + "%", '!'), cb.like(campo, "% " + literal + "%", '!'));
    }

    private static Expression<String> normalizado(CriteriaBuilder cb, Expression<String> text) {
        return cb.function("translate", String.class, cb.lower(text),
                cb.literal(TextoBusqueda.CON_TILDE), cb.literal(TextoBusqueda.SIN_TILDE));
    }

    /**
     * Filtro por Tipo de Beca.
     */
    public static Specification<Beca> hasTipoBeca(Long idTipoBeca) {
        if (idTipoBeca == null) return null;
        return (root, cq, cb) -> cb.equal(root.get("tipoBeca").get("idTipoBeca"), idTipoBeca);
    }

    /**
     * Filtro por Institución.
     */
    public static Specification<Beca> hasInstitucion(Long idInstitucion) {
        if (idInstitucion == null) return null;
        return (root, cq, cb) -> cb.equal(root.get("institucion").get("idInstitucion"), idInstitucion);
    }

    /**
     * Filtro por Tipo de Institución (Universidad, IP, CFT, Municipalidad, etc.)
     */
    public static Specification<Beca> hasTipoInstitucion(Long idTipoInstitucion) {
        if (idTipoInstitucion == null) return null;
        return (root, cq, cb) -> cb.equal(
            root.get("institucion").get("tipoInstitucion").get("idTipoInst"), idTipoInstitucion);
    }

    /**
     * Recomendación por RSH: una beca sin límite de RSH publicado no se descarta,
     * porque la falta del dato no significa que la persona quede fuera.
     */
    public static Specification<Beca> rshAllowsOrUnknown(Integer rsh) {
        if (rsh == null) return null;
        return (root, query, cb) -> {
            var limit = root.join("requisitoPerfil", JoinType.LEFT).<Integer>get("rshMaximoPorcentaje");
            return cb.or(cb.isNull(limit), cb.greaterThanOrEqualTo(limit, rsh));
        };
    }

    /** Recomendación por NEM: una beca sin NEM mínimo publicado no se descarta. */
    public static Specification<Beca> nemAllowsOrUnknown(Double nem) {
        if (nem == null) return null;
        return (root, query, cb) -> {
            var minimum = root.join("requisitoPerfil", JoinType.LEFT).<BigDecimal>get("nemMinimo");
            return cb.or(cb.isNull(minimum), cb.lessThanOrEqualTo(minimum, BigDecimal.valueOf(nem)));
        };
    }

    /**
     * Excluye las becas cerradas: cierre pasado y no es una convocatoria anual activa
     * (la misma regla de {@code EstadoPostulacion.calcular}).
     */
    public static Specification<Beca> isNotClosed(Clock clock) {
        LocalDate today = LocalDate.now(clock);
        return (root, query, cb) -> {
            var close = root.<LocalDate>get("fechaCierrePostulacion");
            var recurring = cb.and(cb.isTrue(root.get("estadoActiva")), cb.isTrue(root.get("convocatoriaAnual")));
            return cb.not(cb.and(cb.isNotNull(close), cb.lessThan(close, today), cb.not(recurring)));
        };
    }

    /** Estado de postulación calculado en la base con la misma regla de {@code EstadoPostulacion.calcular}. */
    public static Specification<Beca> hasEstado(EstadoPostulacion estado, java.util.Set<java.util.UUID> enRevision, LocalDate today) {
        if (estado == null) return null;
        return (root, query, cb) -> {
            var start = root.<LocalDate>get("fechaInicioPostulacion");
            var close = root.<LocalDate>get("fechaCierrePostulacion");
            var active = cb.isTrue(root.get("estadoActiva"));
            var recurring = cb.and(active, cb.isTrue(root.get("convocatoriaAnual")));
            var expired = cb.and(cb.isNotNull(close), cb.lessThan(close, today));
            var upcoming = cb.and(cb.isNotNull(start), cb.isNotNull(close), cb.greaterThanOrEqualTo(close, start),
                    cb.greaterThan(start, today));
            var open = cb.and(active, cb.isNotNull(close), cb.or(cb.isNull(start), cb.lessThanOrEqualTo(start, today)));
            // El orden de los casos importa: cada uno supone que los anteriores no se cumplieron.
            var actual = cb.<Integer>selectCase()
                    .when(root.get("publicId").in(enRevision), EstadoPostulacion.EN_REVISION.ordinal())
                    .when(cb.and(expired, recurring), EstadoPostulacion.CONVOCATORIA_ANUAL.ordinal())
                    .when(expired, EstadoPostulacion.CERRADA.ordinal())
                    .when(upcoming, EstadoPostulacion.PROXIMA.ordinal())
                    .when(open, EstadoPostulacion.ABIERTA.ordinal())
                    .when(recurring, EstadoPostulacion.CONVOCATORIA_ANUAL.ordinal())
                    .otherwise(EstadoPostulacion.FECHAS_POR_CONFIRMAR.ordinal());
            return cb.equal(actual, estado.ordinal());
        };
    }

    /** Becas con plazo vigente que termina a más tardar en {@code days} días. */
    public static Specification<Beca> closesWithin(Integer days, LocalDate today) {
        if (days == null) return null;
        return (root, query, cb) -> cb.and(cb.isTrue(root.get("estadoActiva")),
                cb.between(root.get("fechaCierrePostulacion"), today, today.plusDays(days)));
    }

    /** Fichas a las que les falta un dato: sin valor o con el texto en blanco. */
    public static Specification<Beca> missing(DatoFaltante dato) {
        if (dato == null) return null;
        if (dato == DatoFaltante.CIERRE) return (root, query, cb) -> cb.isNull(root.get("fechaCierrePostulacion"));
        String campo = switch (dato) {
            case MONTO -> "montoCobertura";
            case ENLACE -> "urlOficial";
            default -> "descripcionCorta";
        };
        return (root, query, cb) -> cb.or(cb.isNull(root.get(campo)), cb.equal(cb.trim(root.<String>get(campo)), ""));
    }

    /** Tipos de institución cuyas becas propias son solo para sus estudiantes. */
    public static final java.util.List<String> TIPOS_EDUCACION_SUPERIOR =
            java.util.List.of("Universidad", "Instituto Profesional", "Centro de Formación Técnica");

    private static jakarta.persistence.criteria.Predicate isEducationalInstitution(
            jakarta.persistence.criteria.Root<Beca> root) {
        return root.get("institucion").get("tipoInstitucion").get("nombre").in(TIPOS_EDUCACION_SUPERIOR);
    }

    /**
     * Las becas internas de una universidad, IP o CFT solo sirven a sus estudiantes: si el perfil
     * indica dónde estudia la persona, se descartan las de otras casas de estudio.
     */
    public static Specification<Beca> excludesOtherEducationalInstitutions(java.util.Collection<Long> ownInstitutionIds) {
        if (ownInstitutionIds == null || ownInstitutionIds.isEmpty()) return null;
        return (root, query, cb) -> cb.or(cb.not(isEducationalInstitution(root)),
                root.get("institucion").get("idInstitucion").in(ownInstitutionIds));
    }

    /**
     * Orden de las recomendaciones, de mejor a peor calce con el perfil:
     * 1) becas de la institución donde estudia; 2) beneficios del Estado, que aplican a todo el país;
     * 3) becas de su región; 4) otras nacionales; 5) becas internas de otras casas de estudio
     * (solo aparecen si el perfil no tiene institución). Dentro de cada grupo van primero las que
     * publican un límite de RSH o NEM que el perfil cumple, luego por estado de postulación
     * (abiertas, próximas, anuales, por confirmar) y cierre más cercano.
     */
    public static Specification<Beca> orderByProfileFit(Clock clock, java.util.Collection<Long> ownInstitutionIds,
                                                        Long regionId, Integer rsh, Double nem) {
        LocalDate today = LocalDate.now(clock);
        return (root, query, cb) -> {
            if (query.getResultType() != Long.class && query.getResultType() != long.class) {
                var institutionId = root.get("institucion").get("idInstitucion");
                var own = ownInstitutionIds == null || ownInstitutionIds.isEmpty()
                        ? cb.disjunction() : institutionId.in(ownInstitutionIds);
                var regional = cb.disjunction();
                if (regionId != null) {
                    var sub = query.subquery(Long.class);
                    var inner = sub.from(Beca.class);
                    var region = inner.join("regiones");
                    sub.select(inner.get("idBeca")).where(cb.equal(inner, root), cb.equal(region.get("idRegion"), regionId));
                    regional = cb.exists(sub);
                }
                var fitRank = cb.<Integer>selectCase().when(own, 0).when(isStateBenefit().toPredicate(root, query, cb), 1)
                        .when(regional, 2).when(isEducationalInstitution(root), 4).otherwise(3);

                var requirement = root.join("requisitoPerfil", JoinType.LEFT);
                var knownFit = cb.disjunction();
                if (rsh != null) knownFit = cb.or(knownFit, cb.isNotNull(requirement.get("rshMaximoPorcentaje")));
                if (nem != null) knownFit = cb.or(knownFit, cb.isNotNull(requirement.get("nemMinimo")));
                var knownRank = cb.<Integer>selectCase().when(knownFit, 0).otherwise(1);

                var start = root.<LocalDate>get("fechaInicioPostulacion");
                var close = root.<LocalDate>get("fechaCierrePostulacion");
                var active = cb.isTrue(root.get("estadoActiva"));
                var notExpired = cb.and(cb.isNotNull(close), cb.greaterThanOrEqualTo(close, today));
                var open = cb.and(active, notExpired, cb.or(cb.isNull(start), cb.lessThanOrEqualTo(start, today)));
                var upcoming = cb.and(notExpired, cb.isNotNull(start), cb.greaterThan(start, today),
                        cb.greaterThanOrEqualTo(close, start));
                var recurring = cb.and(active, cb.isTrue(root.get("convocatoriaAnual")));
                var statusRank = cb.<Integer>selectCase().when(open, 0).when(upcoming, 1).when(recurring, 2).otherwise(3);
                var upcomingClose = cb.<LocalDate>selectCase().when(notExpired, close).otherwise(cb.nullLiteral(LocalDate.class));
                query.orderBy(cb.asc(fitRank), cb.asc(knownRank), cb.asc(statusRank), cb.asc(upcomingClose),
                        cb.asc(root.get("nombre")), cb.asc(root.get("idBeca")));
            }
            return cb.conjunction();
        };
    }

    /** Monetary values compare only inside currency/period groups; unknown amounts remain last. */
    public static Specification<Beca> orderByCoverage(boolean descending) {
        return (root, query, cb) -> {
            if (query.getResultType() != Long.class && query.getResultType() != long.class) {
                var amount = root.<BigDecimal>get("coberturaImporte");
                var known = cb.and(cb.equal(root.get("coberturaTipo"), "MONETARIA"), cb.isNotNull(amount));
                var unknownRank = cb.<Integer>selectCase().when(known, 0).otherwise(1);
                var currency = cb.<String>selectCase().when(known, root.<String>get("coberturaMoneda")).otherwise("");
                var period = cb.<String>selectCase().when(known, cb.coalesce(root.<String>get("coberturaPeriodicidad"), "DESCONOCIDA")).otherwise("");
                query.orderBy(cb.asc(unknownRank), cb.asc(currency), cb.asc(period),
                        descending ? cb.desc(amount) : cb.asc(amount), cb.asc(root.get("idBeca")));
            }
            return cb.conjunction();
        };
    }

    /** Beneficios estatales de mayor alcance, en orden; el resto queda después dentro de su institución. */
    private static final java.util.List<String> BENEFICIOS_CLAVE = java.util.List.of(
            "%gratuidad%", "%bicentenario%", "%juan g_mez millas%", "%nuevo milenio%",
            "%alimentaci_n para la educaci_n superior%", "%mantenci_n%educaci_n superior%",
            "%presidente de la rep_blica%", "%ind_gena%", "%integraci_n territorial%", "%residencia familiar%");

    /**
     * Orden «Más relevantes»: prioridad de la institución (ver {@link RelevanciaInstituciones}; el Estado al final),
     * beneficios estatales clave, y luego el estado de la postulación (abiertas, próximas, anuales,
     * por confirmar, cerradas). En municipalidades el estado pesa antes que el nombre, para que las
     * convocatorias vigentes no queden enterradas en el orden alfabético de comunas.
     *
     * @param prioridades prioridad por id de institución; las que no aparecen cuentan como municipales.
     */
    public static Specification<Beca> orderByRelevance(java.util.Map<Long, Integer> prioridades, LocalDate today) {
        return orderByRelevance(prioridades, today, null);
    }

    /** Con texto buscado, primero las becas que lo traen en su nombre y después el resto del orden habitual. */
    public static Specification<Beca> orderByRelevance(java.util.Map<Long, Integer> prioridades, LocalDate today,
                                                       String queryText) {
        return (root, query, cb) -> {
            if (query.getResultType() != Long.class && query.getResultType() != long.class) {
                var institution = root.get("institucion");
                var institutionId = institution.<Long>get("idInstitucion");
                var groups = new java.util.TreeMap<Integer, java.util.List<Long>>();
                prioridades.forEach((id, rank) -> {
                    if (rank != RelevanciaInstituciones.MUNICIPAL) groups.computeIfAbsent(rank, k -> new java.util.ArrayList<>()).add(id);
                });
                var institutionRank = cb.<Integer>selectCase();
                groups.forEach((rank, ids) -> institutionRank.when(institutionId.in(ids), rank));
                var rank = groups.isEmpty() ? cb.literal(RelevanciaInstituciones.MUNICIPAL)
                        : institutionRank.otherwise(RelevanciaInstituciones.MUNICIPAL);

                var start = root.<LocalDate>get("fechaInicioPostulacion");
                var close = root.<LocalDate>get("fechaCierrePostulacion");
                var active = cb.isTrue(root.get("estadoActiva"));
                var annual = cb.and(active, cb.isTrue(root.get("convocatoriaAnual")));
                var status = cb.<Integer>selectCase()
                        .when(cb.and(active, cb.greaterThanOrEqualTo(close, today),
                                cb.or(cb.isNull(start), cb.lessThanOrEqualTo(start, today))), 0)
                        .when(cb.and(cb.greaterThan(start, today), cb.greaterThanOrEqualTo(close, start)), 1)
                        .when(annual, 2)
                        .when(cb.lessThan(close, today), 4)
                        .otherwise(3);
                var municipalStatus = cb.<Integer>selectCase()
                        .when(cb.equal(rank, RelevanciaInstituciones.MUNICIPAL), status).otherwise(0);

                var name = cb.lower(root.get("nombre"));
                var benefit = cb.<Integer>selectCase();
                for (int i = 0; i < BENEFICIOS_CLAVE.size(); i++) benefit.when(cb.like(name, BENEFICIOS_CLAVE.get(i)), i);
                var benefitRank = cb.selectCase()
                        .when(cb.equal(rank, RelevanciaInstituciones.ESTADO), benefit.otherwise(BENEFICIOS_CLAVE.size()))
                        .otherwise(0);

                var orden = new ArrayList<jakarta.persistence.criteria.Order>();
                var enNombre = coincidenciaEnNombre(root, cb, queryText);
                if (enNombre != null) orden.add(cb.asc(enNombre));
                orden.addAll(List.of(cb.asc(rank), cb.asc(municipalStatus), cb.asc(institution.get("nombre")),
                        cb.asc(benefitRank), cb.asc(status), cb.asc(root.get("nombre")), cb.asc(root.get("idBeca"))));
                query.orderBy(orden);
            }
            return cb.conjunction();
        };
    }
}
