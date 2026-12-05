package com.becasfind.api.models.dtos;

import org.junit.jupiter.api.Test;

import java.time.LocalDate;

import static org.junit.jupiter.api.Assertions.assertEquals;

class EstadoPostulacionTest {

    private static final LocalDate HOY = LocalDate.of(2026, 12, 5);

    @Test
    void convocatoriaAnualFueraDePlazoNoSeMuestraCerrada() {
        assertEquals(EstadoPostulacion.CONVOCATORIA_ANUAL, EstadoPostulacion.calcular(true, true,
                LocalDate.of(2026, 3, 1), LocalDate.of(2026, 3, 31), HOY));
        assertEquals(EstadoPostulacion.CONVOCATORIA_ANUAL, EstadoPostulacion.calcular(true, true, null, null, HOY));
    }

    @Test
    void convocatoriaAnualConPlazoVigenteSigueAbiertaOProxima() {
        assertEquals(EstadoPostulacion.ABIERTA, EstadoPostulacion.calcular(true, true,
                LocalDate.of(2026, 12, 1), LocalDate.of(2027, 1, 29), HOY));
        assertEquals(EstadoPostulacion.PROXIMA, EstadoPostulacion.calcular(true, true,
                LocalDate.of(2027, 3, 1), LocalDate.of(2027, 3, 31), HOY));
    }

    @Test
    void sinMarcaAnualSeConservaLaReglaAnterior() {
        assertEquals(EstadoPostulacion.CERRADA, EstadoPostulacion.calcular(true, false,
                LocalDate.of(2026, 3, 1), LocalDate.of(2026, 3, 31), HOY));
        assertEquals(EstadoPostulacion.FECHAS_POR_CONFIRMAR, EstadoPostulacion.calcular(true, false, null, null, HOY));
        assertEquals(EstadoPostulacion.FECHAS_POR_CONFIRMAR, EstadoPostulacion.calcular(false, true, null, null, HOY));
        assertEquals(EstadoPostulacion.CERRADA, EstadoPostulacion.calcular(false, true,
                LocalDate.of(2026, 3, 1), LocalDate.of(2026, 3, 31), HOY));
    }
}
