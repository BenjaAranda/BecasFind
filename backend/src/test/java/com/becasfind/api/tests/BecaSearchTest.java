package com.becasfind.api.tests;

import org.junit.jupiter.api.*;
import org.springframework.http.*;
import org.springframework.test.annotation.DirtiesContext;
import java.util.*;
import static org.junit.jupiter.api.Assertions.*;

@DisplayName("CP-17 a CP-27: Buscador de Becas")
@DirtiesContext(classMode = DirtiesContext.ClassMode.AFTER_CLASS)
class BecaSearchTest extends BaseTest {

    private String userToken;
    private Long regionRM;

    @BeforeEach
    void setup() {
        userToken = studentToken();
        var regions = get("/api/regiones", null, Map.class).getBody();
        for (var r : (List<Map>)regions.get("data")) {
            if ("Metropolitana de Santiago".equals(r.get("nombre"))) regionRM = ((Number)r.get("idRegion")).longValue();
        }
    }

    @Test @DisplayName("CP-17: Listado general sin filtros")
    void searchAllActive() {
        var res = post("/api/becas/buscar", userToken, Map.of(), Map.class);
        assertEquals(200, res.getStatusCodeValue());
        var data = (Map)res.getBody().get("data");
        var content = (List)data.get("content");
        assertTrue(content.size() > 0);
        assertTrue((int)data.get("totalElements") > 0);
    }

    @Test @DisplayName("CP-18: Busqueda por texto libre")
    void searchByText() {
        var res = post("/api/becas/buscar", userToken, Map.of("query","Beca Nuevo"), Map.class);
        var data = (Map)res.getBody().get("data");
        assertNotNull(data.get("totalElements"));
    }

    @Test @DisplayName("CP-18b: Busqueda por texto ignora tildes y mayusculas")
    void searchByTextIgnoresAccents() {
        for (String query : List.of("deportiva duoc", "DEPORTÍVA DUÓC")) {
            var res = post("/api/becas/buscar", userToken, Map.of("query", query), Map.class);
            var content = (List<Map>) ((Map) res.getBody().get("data")).get("content");
            assertTrue(content.stream().anyMatch(b -> "Beca Deportiva DUOC".equals(b.get("nombre"))), query);
        }
    }

    @Test @DisplayName("CP-18c: Busqueda por texto tambien mira la institucion, en cualquier orden")
    void searchByTextMatchesInstitutionAndWordOrder() {
        Map<String, String> casos = Map.of(
                "duoc", "Beca Nuevo Milenio",
                "becas de Duoc UC", "Beca Excelencia",
                "excelencia duoc", "Beca Excelencia",
                "arancel pucv", "Beca PUCV Arancel",
                "deportistas", "Beca Deportiva DUOC");
        casos.forEach((query, esperada) -> assertTrue(nombres(query).contains(esperada), query + " -> " + esperada));
    }

    @Test @DisplayName("CP-18d: Una sigla corta no calza dentro de otras palabras")
    void shortWordsMatchOnlyAtWordStart() {
        assertTrue(nombres("uc").contains("Beca Deportiva DUOC"));
        assertFalse(nombres("lio").contains("Beca Nuevo Milenio"), "«lio» no es el inicio de ninguna palabra");
        assertTrue(nombres("excelencia junaeb").isEmpty(), "todas las palabras deben aparecer");
    }

    @Test @DisplayName("CP-18e: Con «Más relevantes», primero las becas que traen la busqueda en su nombre")
    void relevanceRanksNameMatchesFirst() {
        var res = post("/api/becas/buscar", userToken, Map.of("query", "duoc", "sort", "relevancia"), Map.class);
        var content = (List<Map>) ((Map) res.getBody().get("data")).get("content");
        assertEquals("Beca Deportiva DUOC", content.get(0).get("nombre"));
    }

    @Test @DisplayName("CP-18f: «Más relevantes» sin texto, con y sin region, responde")
    void relevanceWithoutTextWorks() {
        for (Map<String, Object> body : List.<Map<String, Object>>of(Map.of("sort", "relevancia"),
                Map.of("sort", "relevancia", "regionId", regionRM), Map.of("sort", "relevancia", "query", "  "))) {
            var res = post("/api/becas/catalogo/buscar", null, body, Map.class);
            assertEquals(200, res.getStatusCodeValue(), body.toString());
            assertFalse(((List) ((Map) res.getBody().get("data")).get("content")).isEmpty(), body.toString());
        }
    }

    private List<String> nombres(String query) {
        var res = post("/api/becas/buscar", userToken, Map.of("query", query), Map.class);
        assertEquals(200, res.getStatusCodeValue(), query);
        var content = (List<Map>) ((Map) res.getBody().get("data")).get("content");
        return content.stream().map(b -> (String) b.get("nombre")).toList();
    }

    @Test @DisplayName("CP-20b: NEM sin minimo publicado no descarta la beca")
    void searchByNemKeepsUnknownMinimum() {
        var res = post("/api/becas/buscar", userToken, Map.of("nem", 5.0), Map.class);
        var names = ((List<Map>) ((Map) res.getBody().get("data")).get("content")).stream().map(b -> b.get("nombre")).toList();
        assertTrue(names.contains("Beca Deportiva DUOC"), names.toString());
        assertFalse(names.contains("Beca Excelencia"), names.toString());
    }

    @Test @DisplayName("CP-19: Filtro RSH - limite superior")
    void searchByRsh() {
        var res = post("/api/becas/buscar", userToken, Map.of("rsh",60), Map.class);
        var data = (Map)res.getBody().get("data");
        assertTrue((int)data.get("totalElements") > 0);
    }

    @Test @DisplayName("CP-20: Filtro NEM - limite inferior")
    void searchByNem() {
        var res = post("/api/becas/buscar", userToken, Map.of("nem",5.0), Map.class);
        var data = (Map)res.getBody().get("data");
        assertTrue((int)data.get("totalElements") > 0);
    }

    @Test @DisplayName("CP-21: Filtro Region (coincidencia o nacional)")
    void searchByRegion() {
        var res = post("/api/becas/buscar", userToken, Map.of("regionId",regionRM), Map.class);
        var data = (Map)res.getBody().get("data");
        assertTrue((int)data.get("totalElements") > 0);
    }

    @Test @DisplayName("CP-22: Filtro Tipo de Beca")
    void searchByTipoBeca() {
        var res = post("/api/becas/buscar", userToken, Map.of("idTipoBeca",1L), Map.class);
        assertEquals(200, res.getStatusCodeValue());
    }

    @Test @DisplayName("CP-23: Filtro Institucion")
    void searchByInstitucion() {
        var res = post("/api/becas/buscar", userToken, Map.of("idInstitucion",1L), Map.class);
        assertEquals(200, res.getStatusCodeValue());
    }

    @Test @DisplayName("CP-24: Filtro Tipo Institucion")
    void searchByTipoInstitucion() {
        var res = post("/api/becas/buscar", userToken, Map.of("idTipoInstitucion",1L), Map.class);
        assertEquals(200, res.getStatusCodeValue());
    }

    @Test @DisplayName("CP-25: Multiples filtros combinados")
    void searchMultipleFilters() {
        var res = post("/api/becas/buscar", userToken, Map.of("rsh",80,"query","Beca"), Map.class);
        var data = (Map)res.getBody().get("data");
        assertNotNull(data.get("content"));
    }

    @Test @DisplayName("CP-26: Ordenamiento dinamico")
    void searchWithSort() {
        var asc = post("/api/becas/buscar", userToken, Map.of("sort","fechaAsc"), Map.class);
        var desc = post("/api/becas/buscar", userToken, Map.of("sort","montoDesc"), Map.class);
        assertEquals(200, asc.getStatusCodeValue());
        assertEquals(200, desc.getStatusCodeValue());
    }

    @Test @DisplayName("CP-27: Paginacion de resultados")
    void searchPagination() {
        var page0 = post("/api/becas/buscar", userToken, Map.of("page",0,"size",2), Map.class);
        var data0 = (Map)page0.getBody().get("data");
        assertEquals(0, data0.get("number"));
        assertEquals(2, ((List)data0.get("content")).size());
        var page1 = post("/api/becas/buscar", userToken, Map.of("page",1,"size",2), Map.class);
        assertEquals(200, page1.getStatusCodeValue());
    }

    @Test
    void invalidSearchValuesReturnBadRequestOverHttp() {
        for (Map<String, Object> invalid : List.<Map<String, Object>>of(
                Map.of("rsh", 101), Map.of("nem", 7.1), Map.of("regionId", 0),
                Map.of("size", 101), Map.of("query", "x".repeat(201)), Map.of("sort", "desconocido"))) {
            assertEquals(400, post("/api/becas/buscar", userToken, invalid, Map.class).getStatusCode().value());
        }
        assertEquals(400, get("/api/becas/recomendadas?size=101", userToken, Map.class).getStatusCode().value());
    }

    @Test
    void publicListingNeverContainsAnExpiredClosingDate() {
        var response = get("/api/becas?size=100", null, Map.class);
        assertEquals(200, response.getStatusCode().value());
        var data = (Map<?, ?>) response.getBody().get("data");
        var rows = (List<Map<String, Object>>) data.get("content");
        assertFalse(rows.isEmpty());
        var today = java.time.LocalDate.now(java.time.ZoneId.of("America/Santiago"));
        for (var row : rows) {
            assertFalse(java.time.LocalDate.parse((String) row.get("fechaCierrePostulacion")).isBefore(today));
        }
    }
}
