package com.becasfind.api.services;

import com.becasfind.api.models.entities.Beca;
import org.springframework.data.jpa.domain.Specification;

import jakarta.persistence.criteria.JoinType;
import jakarta.persistence.criteria.SetJoin;
import java.math.BigDecimal;
import java.time.Clock;
import java.time.LocalDate;
import java.time.ZoneId;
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
     * BR-TEXT: Búsqueda por texto libre en nombre o descripción corta.
     */
    public static Specification<Beca> hasTextQuery(String queryText) {
        if (queryText == null || queryText.isBlank()) return null;
        String literal = queryText.strip().toLowerCase(Locale.ROOT)
                .replace("!", "!!").replace("%", "!%").replace("_", "!_");
        String pattern = "%" + literal + "%";

        return (root, cq, cb) -> cb.or(
                cb.like(cb.lower(root.get("nombre")), pattern, '!'),
                cb.like(cb.lower(root.get("descripcionCorta")), pattern, '!')
        );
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

    /**
     * Ordena por estado de postulación: abiertas, próximas, anuales y luego fechas por confirmar;
     * dentro de cada grupo, por cierre más cercano.
     */
    public static Specification<Beca> orderByApplicationStatus(Clock clock) {
        LocalDate today = LocalDate.now(clock);
        return (root, query, cb) -> {
            if (query.getResultType() != Long.class && query.getResultType() != long.class) {
                var start = root.<LocalDate>get("fechaInicioPostulacion");
                var close = root.<LocalDate>get("fechaCierrePostulacion");
                var active = cb.isTrue(root.get("estadoActiva"));
                var notExpired = cb.and(cb.isNotNull(close), cb.greaterThanOrEqualTo(close, today));
                var open = cb.and(active, notExpired, cb.or(cb.isNull(start), cb.lessThanOrEqualTo(start, today)));
                var upcoming = cb.and(notExpired, cb.isNotNull(start), cb.greaterThan(start, today),
                        cb.greaterThanOrEqualTo(close, start));
                var recurring = cb.and(active, cb.isTrue(root.get("convocatoriaAnual")));
                var rank = cb.<Integer>selectCase().when(open, 0).when(upcoming, 1).when(recurring, 2).otherwise(3);
                var upcomingClose = cb.<LocalDate>selectCase().when(notExpired, close).otherwise(cb.nullLiteral(LocalDate.class));
                query.orderBy(cb.asc(rank), cb.asc(upcomingClose), cb.asc(root.get("nombre")), cb.asc(root.get("idBeca")));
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

                query.orderBy(cb.asc(rank), cb.asc(municipalStatus), cb.asc(institution.get("nombre")),
                        cb.asc(benefitRank), cb.asc(status), cb.asc(root.get("nombre")), cb.asc(root.get("idBeca")));
            }
            return cb.conjunction();
        };
    }
}
