package com.becasfind.api.models.dtos;

import java.time.LocalDate;
import java.time.ZoneId;

public enum EstadoPostulacion {
    ABIERTA, CERRADA, PROXIMA, CONVOCATORIA_ANUAL, FECHAS_POR_CONFIRMAR, EN_REVISION;

    public static EstadoPostulacion calcular(Boolean activa, LocalDate inicio, LocalDate cierre) {
        return calcular(activa, inicio, cierre, LocalDate.now(ZoneId.of("America/Santiago")));
    }

    public static EstadoPostulacion calcular(Boolean activa, LocalDate inicio, LocalDate cierre, LocalDate hoy) {
        return calcular(activa, false, inicio, cierre, hoy);
    }

    public static EstadoPostulacion calcular(Boolean activa, Boolean anual, LocalDate inicio, LocalDate cierre) {
        return calcular(activa, anual, inicio, cierre, LocalDate.now(ZoneId.of("America/Santiago")));
    }

    /**
     * Una convocatoria anual activa nunca se muestra cerrada: fuera de su plazo pasa a
     * CONVOCATORIA_ANUAL y vuelve a ABIERTA cuando se cargan las fechas del nuevo proceso.
     */
    public static EstadoPostulacion calcular(Boolean activa, Boolean anual, LocalDate inicio, LocalDate cierre, LocalDate hoy) {
        boolean recurrente = Boolean.TRUE.equals(activa) && Boolean.TRUE.equals(anual);
        if (cierre != null && cierre.isBefore(hoy)) return recurrente ? CONVOCATORIA_ANUAL : CERRADA;
        if (inicio != null && cierre != null && !cierre.isBefore(inicio) && inicio.isAfter(hoy)) return PROXIMA;
        if (Boolean.TRUE.equals(activa) && cierre != null && (inicio == null || !inicio.isAfter(hoy))) return ABIERTA;
        return recurrente ? CONVOCATORIA_ANUAL : FECHAS_POR_CONFIRMAR;
    }
}
