package com.becasfind.api.models.dtos;

import org.junit.jupiter.api.DisplayName;
import org.junit.jupiter.api.Test;

import static org.junit.jupiter.api.Assertions.*;

@DisplayName("La descripción pública no muestra notas internas")
class DescripcionPublicaTest {

    @Test @DisplayName("Conserva las secciones para estudiantes y quita las demás")
    void quitaSeccionesInternas() {
        String texto = """
                ALCANCE VERIFICADO: reglas 2026
                BENEFICIO: $200.000 al año.
                REQUISITOS PRINCIPALES: Residir en la comuna;
                Ser alumno regular.
                ACLARACIÓN DOCUMENTAL · 03/11/2026
                El corpus no acredita convocatoria.
                LÍMITES: Una beca por familia.
                FUENTE OFICIAL: https://example.com (revisada el 24/12/2026).
                ANTECEDENTES CONSERVADOS: dictamen previo.
                BENEFICIO: versión anterior.""";
        assertEquals("""
                BENEFICIO: $200.000 al año.
                REQUISITOS PRINCIPALES: Residir en la comuna;
                Ser alumno regular.
                LÍMITES: Una beca por familia.""", DescripcionPublica.limpiar(texto));
    }

    @Test @DisplayName("Corta la trazabilidad editorial aunque traiga secciones conocidas")
    void cortaTrazabilidad() {
        assertEquals("BENEFICIO: Arancel.", DescripcionPublica.limpiar(
                "BENEFICIO: Arancel.\n\nTRAZABILIDAD EDITORIAL:\nLÍMITES: nota interna.\r\nDICTAMEN: revisar."));
    }

    @Test @DisplayName("Deja igual un texto sin rótulos")
    void textoLibre() {
        assertEquals("Apoyo para estudiar.\nIncluye FUAS 2027.", DescripcionPublica.limpiar("Apoyo para estudiar.\nIncluye FUAS 2027."));
        assertNull(DescripcionPublica.limpiar(null));
        assertEquals("", DescripcionPublica.limpiar("DICTAMEN: no activar."));
    }
}
