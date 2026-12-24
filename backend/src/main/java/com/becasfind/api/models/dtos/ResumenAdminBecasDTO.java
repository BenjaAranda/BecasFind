package com.becasfind.api.models.dtos;

import java.util.List;
import java.util.Map;

/** Conteos de todas las becas para el panel de administración; cada uno calza con el filtro equivalente del listado. */
public record ResumenAdminBecasDTO(long total, long publicadas, long noPublicadas, long activas, long inactivas,
                                   /** Con plazo vigente que termina dentro de {@code diasCierrePronto} días. */
                                   long cierranPronto, int diasCierrePronto,
                                   Map<EstadoPostulacion, Long> porEstado,
                                   List<Conteo> porCategoria, List<Conteo> porTipo,
                                   /** Becas que se ofrecen en cada región: incluye las nacionales. */
                                   List<Conteo> porRegion,
                                   /** Las instituciones con más becas. */
                                   List<Conteo> porInstitucion,
                                   /** Plazos vigentes que terminan en cada uno de los próximos 12 meses. */
                                   List<Mes> cierresPorMes,
                                   Map<DatoFaltante, Long> datosFaltantes) {

    public record Conteo(Long id, String nombre, long total) {}

    /** {@code mes} con la forma «2026-12». */
    public record Mes(String mes, long total) {}
}
