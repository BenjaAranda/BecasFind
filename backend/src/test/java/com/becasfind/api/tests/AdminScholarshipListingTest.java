package com.becasfind.api.tests;

import org.junit.jupiter.api.Test;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.jdbc.core.JdbcTemplate;

import java.util.List;
import java.util.Map;

import static org.junit.jupiter.api.Assertions.*;

class AdminScholarshipListingTest extends BaseTest {
    @Autowired JdbcTemplate jdbc;

    @Test
    void onlyAdminCanAccessTheCompleteListing() {
        assertEquals(401, get("/api/becas/administracion", null, Map.class).getStatusCode().value());
        assertEquals(403, get("/api/becas/administracion", studentToken(), Map.class).getStatusCode().value());
        assertEquals(200, get("/api/becas/administracion", adminToken(), Map.class).getStatusCode().value());
    }

    @Test
    void adminCanSearchInactiveExpiredScholarshipWhilePublicSearchExcludesIt() {
        var previous = jdbc.queryForMap("SELECT estado_activa, fecha_cierre_postulacion FROM becas WHERE id_beca = 1");
        try {
            jdbc.update("UPDATE becas SET estado_activa = false, fecha_cierre_postulacion = DATE '2020-01-01' WHERE id_beca = 1");
            var admin = get("/api/becas/administracion?query=Nuevo&size=100", adminToken(), Map.class);
            assertEquals(200, admin.getStatusCode().value());
            var data = (Map<?, ?>) admin.getBody().get("data");
            var content = (List<Map<String, Object>>) data.get("content");
            assertTrue(content.stream().anyMatch(row -> ((Number) row.get("idBeca")).longValue() == 1));
            assertEquals(false, content.stream().filter(row -> ((Number) row.get("idBeca")).longValue() == 1).findFirst().orElseThrow().get("estadoActiva"));
            var publicResult = get("/api/becas?size=100", null, Map.class);
            var publicData = (Map<?, ?>) publicResult.getBody().get("data");
            var publicRows = (List<Map<String, Object>>) publicData.get("content");
            assertFalse(publicRows.stream().anyMatch(row -> publicScholarshipId(1).equals(row.get("idBeca"))));
        } finally {
            jdbc.update("UPDATE becas SET estado_activa = ?, fecha_cierre_postulacion = ? WHERE id_beca = 1",
                    previous.get("estado_activa"), previous.get("fecha_cierre_postulacion"));
        }
    }

    @Test
    void administrativePaginationAndMalformedInputsAreValidated() {
        String token = adminToken();
        var first = get("/api/becas/administracion?size=2&page=0", token, Map.class);
        var second = get("/api/becas/administracion?size=2&page=1", token, Map.class);
        var firstRows = (List<Map<String, Object>>) ((Map<?, ?>) first.getBody().get("data")).get("content");
        var secondRows = (List<Map<String, Object>>) ((Map<?, ?>) second.getBody().get("data")).get("content");
        assertEquals(2, firstRows.size());
        assertEquals(2, secondRows.size());
        assertTrue(firstRows.stream().noneMatch(a -> secondRows.stream().anyMatch(b -> a.get("idBeca").equals(b.get("idBeca")))));
        for (String params : List.of("size=101", "page=-1", "size=0", "size=no-numérico", "query=" + "x".repeat(201))) {
            assertEquals(400, get("/api/becas/administracion?" + params, token, Map.class).getStatusCode().value());
        }
        assertEquals(400, get("/api/becas?size=incorrecto", null, Map.class).getStatusCode().value());
        var malformed = post("/api/becas/buscar", token, "{", Map.class);
        assertEquals(400, malformed.getStatusCode().value());
        assertEquals(400, malformed.getBody().get("status"));
    }

    private List<Map<String, Object>> listing(String params) {
        var response = get("/api/becas/administracion?size=100&" + params, adminToken(), Map.class);
        assertEquals(200, response.getStatusCode().value(), params);
        return (List<Map<String, Object>>) ((Map<?, ?>) response.getBody().get("data")).get("content");
    }

    private Map<String, Object> summary() {
        return (Map<String, Object>) get("/api/becas/administracion/resumen", adminToken(), Map.class).getBody().get("data");
    }

    @Test
    void onlyAdminCanReadTheSummary() {
        assertEquals(401, get("/api/becas/administracion/resumen", null, Map.class).getStatusCode().value());
        assertEquals(403, get("/api/becas/administracion/resumen", studentToken(), Map.class).getStatusCode().value());
    }

    /** El filtro por estado se calcula en SQL y la etiqueta en Java: ambos deben coincidir en cada combinación. */
    @Test
    void statusFilterSummaryAndRowsAgreeForEveryStatus() {
        var today = java.time.LocalDate.now(java.time.ZoneId.of("America/Santiago"));
        var previous = jdbc.queryForList("SELECT id_beca, estado_activa, convocatoria_anual, fecha_inicio_postulacion, fecha_cierre_postulacion FROM becas WHERE id_beca <= 7");
        // activa, anual, inicio, cierre (días desde hoy; null = desconocida), estado esperado, publicada
        Object[][] cases = {
                {true, false, -5, 0, "ABIERTA", true}, {true, false, null, 90, "ABIERTA", true},
                {true, true, -9, -1, "CONVOCATORIA_ANUAL", false}, {false, true, -9, -1, "CERRADA", false},
                {true, false, 5, 20, "PROXIMA", true}, {true, true, null, null, "CONVOCATORIA_ANUAL", false},
                {false, false, null, 20, "FECHAS_POR_CONFIRMAR", false}};
        try {
            for (int i = 0; i < cases.length; i++) {
                var c = cases[i];
                jdbc.update("UPDATE becas SET estado_activa=?, convocatoria_anual=?, fecha_inicio_postulacion=?, fecha_cierre_postulacion=? WHERE id_beca=?",
                        c[0], c[1], c[2] == null ? null : java.sql.Date.valueOf(today.plusDays((Integer) c[2])),
                        c[3] == null ? null : java.sql.Date.valueOf(today.plusDays((Integer) c[3])), i + 1);
            }
            var all = listing("");
            for (int i = 0; i < cases.length; i++) {
                long id = i + 1;
                var row = all.stream().filter(r -> ((Number) r.get("idBeca")).longValue() == id).findFirst().orElseThrow();
                assertEquals(cases[i][4], row.get("estadoPostulacion"), "beca " + id);
                assertEquals(cases[i][5], row.get("publicada"), "beca " + id);
            }
            var summary = summary();
            assertEquals(all.size(), summary.get("total"));
            int sum = 0;
            for (var entry : ((Map<String, Integer>) summary.get("porEstado")).entrySet()) {
                var rows = listing("estado=" + entry.getKey());
                assertTrue(rows.stream().allMatch(r -> entry.getKey().equals(r.get("estadoPostulacion"))), entry.getKey());
                assertEquals(entry.getValue(), rows.size(), entry.getKey());
                sum += rows.size();
            }
            assertEquals(all.size(), sum);

            var published = listing("publicada=true");
            var hidden = listing("publicada=false");
            assertTrue(published.stream().allMatch(r -> Boolean.TRUE.equals(r.get("publicada"))));
            assertTrue(hidden.stream().allMatch(r -> Boolean.FALSE.equals(r.get("publicada"))));
            assertEquals(all.size(), published.size() + hidden.size());
            assertEquals(summary.get("publicadas"), published.size());
            assertEquals(summary.get("noPublicadas"), hidden.size());
            assertEquals(summary.get("activas"), listing("activa=true").size());
            assertEquals(summary.get("inactivas"), listing("activa=false").size());
            assertEquals(summary.get("cierranPronto"), listing("cierraEnDias=" + summary.get("diasCierrePronto")).size());

            // La marca «publicada» es la verdad del explorador: mismos UUID que el catálogo público.
            var catalogo = post("/api/becas/catalogo/buscar", null, Map.of("size", 100), Map.class);
            var publicRows = (List<Map<String, Object>>) ((Map<?, ?>) catalogo.getBody().get("data")).get("content");
            assertEquals(publicRows.stream().map(r -> r.get("idBeca")).collect(java.util.stream.Collectors.toSet()),
                    published.stream().map(r -> r.get("publicId")).collect(java.util.stream.Collectors.toSet()));
            assertTrue(publicRows.stream().noneMatch(r -> r.containsKey("publicada")));
        } finally {
            for (var row : previous) jdbc.update("UPDATE becas SET estado_activa=?, convocatoria_anual=?, fecha_inicio_postulacion=?, fecha_cierre_postulacion=? WHERE id_beca=?",
                    row.get("estado_activa"), row.get("convocatoria_anual"), row.get("fecha_inicio_postulacion"), row.get("fecha_cierre_postulacion"), row.get("id_beca"));
        }
    }

    /** Sin elegir nada, el panel ordena como «Más relevantes» del explorador; con plazo de cierre, por fecha. */
    @Test
    void listingFollowsTheExplorerRelevanceOrder() {
        for (String query : List.of("", "beca")) {
            var catalogo = post("/api/becas/catalogo/buscar", null, Map.of("size", 100, "sort", "relevancia", "query", query), Map.class);
            var publicRows = (List<Map<String, Object>>) ((Map<?, ?>) catalogo.getBody().get("data")).get("content");
            assertTrue(publicRows.size() > 1);
            assertEquals(publicRows.stream().map(r -> r.get("idBeca")).toList(),
                    listing("publicada=true&query=" + query).stream().map(r -> r.get("publicId")).toList());
        }
        var closing = listing("cierraEnDias=365").stream().map(r -> (String) r.get("fechaCierrePostulacion")).toList();
        assertEquals(closing.stream().sorted().toList(), closing);
    }

    /** Cada barra del Dashboard abre el listado filtrado: su número debe ser el mismo que muestra la lista. */
    @Test
    void dashboardCountsMatchTheListing() {
        var previous = jdbc.queryForList("SELECT id_beca, monto_cobertura, url_oficial, fecha_cierre_postulacion, estado_activa FROM becas WHERE id_beca <= 3");
        var today = java.time.LocalDate.now(java.time.ZoneId.of("America/Santiago"));
        try {
            jdbc.update("UPDATE becas SET monto_cobertura='  ', url_oficial=NULL, fecha_cierre_postulacion=NULL WHERE id_beca=1");
            jdbc.update("UPDATE becas SET estado_activa=true, fecha_cierre_postulacion=? WHERE id_beca=2", java.sql.Date.valueOf(today));
            jdbc.update("UPDATE becas SET estado_activa=false, fecha_cierre_postulacion=? WHERE id_beca=3", java.sql.Date.valueOf(today));
            var summary = summary();
            for (var group : Map.of("porCategoria", "idTipoInstitucion", "porTipo", "idTipoBeca", "porRegion", "regionId", "porInstitucion", "idInstitucion").entrySet()) {
                var counts = (List<Map<String, Object>>) summary.get(group.getKey());
                assertFalse(counts.isEmpty(), group.getKey());
                for (var count : counts) {
                    assertEquals(count.get("total"), listing(group.getValue() + "=" + count.get("id")).size(), group.getKey() + " " + count.get("nombre"));
                }
                var totals = counts.stream().map(c -> (Integer) c.get("total")).toList();
                assertEquals(totals.stream().sorted(java.util.Comparator.reverseOrder()).toList(), totals);
            }
            var missing = (Map<String, Integer>) summary.get("datosFaltantes");
            assertEquals(java.util.Set.of("CIERRE", "MONTO", "ENLACE", "DESCRIPCION"), missing.keySet());
            for (var entry : missing.entrySet()) assertEquals(entry.getValue(), listing("falta=" + entry.getKey()).size(), entry.getKey());
            for (String field : List.of("MONTO", "ENLACE", "CIERRE")) {
                assertTrue(listing("falta=" + field).stream().anyMatch(r -> ((Number) r.get("idBeca")).longValue() == 1), field);
            }

            var months = (List<Map<String, Object>>) summary.get("cierresPorMes");
            assertEquals(12, months.size());
            assertEquals(java.time.YearMonth.from(today).toString(), months.get(0).get("mes"));
            // Solo cuentan plazos vigentes: la ficha 2 sí, la 3 está inactiva.
            assertEquals((int) jdbc.queryForObject("SELECT count(*) FROM becas WHERE estado_activa AND fecha_cierre_postulacion >= ? AND fecha_cierre_postulacion < ?",
                    Integer.class, java.sql.Date.valueOf(today), java.sql.Date.valueOf(today.withDayOfMonth(1).plusMonths(1))), months.get(0).get("total"));
        } finally {
            for (var row : previous) jdbc.update("UPDATE becas SET monto_cobertura=?, url_oficial=?, fecha_cierre_postulacion=?, estado_activa=? WHERE id_beca=?",
                    row.get("monto_cobertura"), row.get("url_oficial"), row.get("fecha_cierre_postulacion"), row.get("estado_activa"), row.get("id_beca"));
        }
    }

    /** Una ficha apartada se clasifica solo en el panel, y al completarse vuelve al explorador sin la etiqueta. */
    @Test
    void setAsideScholarshipIsClassifiedOnlyForAdmins() throws Exception {
        var catalogo = new com.becasfind.api.services.CatalogoPublico();
        var porCompletar = catalogo.apartadas(com.becasfind.api.models.dtos.InformacionFicha.POR_COMPLETAR);
        var insuficientes = catalogo.apartadas(com.becasfind.api.models.dtos.InformacionFicha.INSUFICIENTE);
        assertFalse(insuficientes.isEmpty());
        var id = porCompletar.iterator().next();
        var previous = jdbc.queryForMap("SELECT public_id, estado_activa, fecha_cierre_postulacion FROM becas WHERE id_beca = 4");
        try {
            jdbc.update("UPDATE becas SET public_id=?, estado_activa=false, fecha_cierre_postulacion=NULL WHERE id_beca=4", id);
            var rows = listing("informacion=POR_COMPLETAR");
            assertEquals(1, rows.size());
            assertEquals("POR_COMPLETAR", rows.get(0).get("informacion"));
            assertEquals(catalogo.apartada(id).motivo(), rows.get(0).get("motivoInformacion"));
            assertEquals(false, rows.get(0).get("publicada"));
            assertTrue(listing("informacion=INSUFICIENTE").isEmpty());
            assertEquals(404, get("/api/becas/" + id, null, Map.class).getStatusCode().value());

            jdbc.update("UPDATE becas SET estado_activa=true, fecha_cierre_postulacion=? WHERE id_beca=4",
                    java.sql.Date.valueOf(java.time.LocalDate.now().plusDays(30)));
            assertTrue(listing("informacion=POR_COMPLETAR").isEmpty());
            var publica = get("/api/becas/" + id, null, Map.class);
            assertEquals(200, publica.getStatusCode().value());
            assertFalse(publica.getBody().toString().contains(catalogo.apartada(id).motivo()));
        } finally {
            jdbc.update("UPDATE becas SET public_id=?, estado_activa=?, fecha_cierre_postulacion=? WHERE id_beca=4",
                    previous.get("public_id"), previous.get("estado_activa"), previous.get("fecha_cierre_postulacion"));
        }
    }

    @Test
    void filtersCombineAndRejectInvalidValues() {
        assertTrue(listing("idInstitucion=1&idTipoBeca=1").stream().allMatch(r -> "DUOC UC".equals(r.get("nombreInstitucion"))
                && "Beca de Arancel".equals(r.get("nombreTipoBeca"))));
        assertFalse(listing("idInstitucion=1&idTipoBeca=1").isEmpty());
        assertFalse(listing("idTipoInstitucion=5&query=junaeb").isEmpty());
        assertFalse(listing("regionId=2").isEmpty());
        for (String params : List.of("estado=OTRO", "publicada=quizas", "falta=OTRO", "informacion=OTRO", "cierraEnDias=-1", "cierraEnDias=366", "idTipoBeca=0")) {
            assertEquals(400, get("/api/becas/administracion?" + params, adminToken(), Map.class).getStatusCode().value(), params);
        }
    }
}
