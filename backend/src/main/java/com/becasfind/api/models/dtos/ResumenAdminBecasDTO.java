package com.becasfind.api.models.dtos;

import java.util.Map;

/** Conteos de todas las becas para el panel de administración. */
public record ResumenAdminBecasDTO(long total, long publicadas, long noPublicadas, long activas, long inactivas,
                                   /** Con plazo vigente que termina dentro de {@code diasCierrePronto} días. */
                                   long cierranPronto, int diasCierrePronto,
                                   Map<EstadoPostulacion, Long> porEstado) {}
