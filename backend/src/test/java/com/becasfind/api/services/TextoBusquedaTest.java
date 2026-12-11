package com.becasfind.api.services;

import org.junit.jupiter.api.Test;

import java.util.List;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertTrue;

class TextoBusquedaTest {

    private static List<String> primeras(String query) {
        return TextoBusqueda.terminos(query).stream().map(t -> t.get(0).texto()).toList();
    }

    @Test
    void ignoraPalabrasVaciasTildesYSignos() {
        assertEquals(List.of("universidad", "catolica"), primeras("Becas de la Universidad Católica"));
        assertEquals(List.of("bio"), primeras("Bío-Bío"));
    }

    @Test
    void unaBusquedaSoloDePalabrasVaciasSigueBuscando() {
        assertEquals(List.of("beca"), primeras("beca"));
    }

    @Test
    void reducePluralesSimples() {
        assertEquals("indigena", TextoBusqueda.singular("indigenas"));
        assertEquals("universidad", TextoBusqueda.singular("universidades"));
        assertEquals("deporte", TextoBusqueda.singular("deportes"));
        assertEquals("pais", TextoBusqueda.singular("pais"));
    }

    @Test
    void expandeSiglasDeInstituciones() {
        var uc = TextoBusqueda.terminos("UC").get(0);
        assertTrue(uc.get(0).inicioDePalabra());
        assertTrue(uc.stream().anyMatch(a -> a.texto().equals("catolica")));
        assertTrue(TextoBusqueda.terminos("usach").get(0).stream()
                .anyMatch(a -> a.texto().equals("universidad de santiago")));
    }
}
