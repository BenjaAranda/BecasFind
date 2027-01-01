package com.becasfind.api.tests;

import com.becasfind.api.services.CatalogoPublico;
import org.junit.jupiter.api.Test;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.jdbc.core.JdbcTemplate;
import java.util.Map;
import java.util.List;
import static org.junit.jupiter.api.Assertions.*;

class PublicCatalogTest extends BaseTest {
    @Autowired JdbcTemplate jdbc;
    @Autowired CatalogoPublico catalogo;

    @Test void regionExactaYOpcionesPorVistaMantienenSeparadosMunicipiosYBeneficiosEstatales() {
        var original = jdbc.queryForObject("select public_id from becas where id_beca=5", java.util.UUID.class);
        var approved = catalogo.getPublicIds().iterator().next();
        var category = jdbc.queryForObject("select id_tipo_inst from instituciones where id_institucion=1", Long.class);
        var municipal = jdbc.queryForObject("select id_tipo_inst from tipos_institucion where nombre='Municipal'", Long.class);
        try {
            jdbc.update("update becas set public_id=? where id_beca=5", approved);
            jdbc.update("update instituciones set id_tipo_inst=? where id_institucion=1", municipal);
            var regional = post("/api/becas/catalogo/buscar", null,
                    Map.of("regionId", 1, "incluirNacionales", false, "size", 100), Map.class);
            assertEquals(200, regional.getStatusCode().value());
            assertTrue(regional.getBody().toString().contains(publicScholarshipId(1)));
            assertFalse(regional.getBody().toString().contains(approved.toString()));
            var national = post("/api/becas/catalogo/buscar", null, Map.of("regionId", 1, "size", 100), Map.class);
            assertTrue(national.getBody().toString().contains(approved.toString()));

            var optionsResponse = get("/api/becas/catalogo/filtros", null, Map.class);
            assertEquals(200, optionsResponse.getStatusCode().value());
            var options = (Map<?, ?>) optionsResponse.getBody().get("data");
            assertTrue(options.get("categorias").toString().contains("Municipal"));
            assertFalse(options.get("instituciones").toString().contains("DUOC UC"));
            assertFalse(options.get("categorias").toString().contains("Empresa Privada"));
            // Cada combinación es [región, tipo, institución, categoría]; las instituciones que trae son elegibles.
            var combos = (List<?>) options.get("combinaciones");
            assertFalse(combos.isEmpty());
            var institutionIds = ((List<?>) options.get("instituciones")).stream().map(o -> ((Map<?, ?>) o).get("id")).toList();
            assertTrue(combos.stream().allMatch(c -> ((List<?>) c).size() == 4
                    && (((List<?>) c).get(2) == null || institutionIds.contains(((List<?>) c).get(2)))));

            var state = post("/api/becas/catalogo/buscar", null, Map.of("soloEstatales", true, "size", 100), Map.class);
            assertEquals(200, state.getStatusCode().value());
            var content = (List<?>) ((Map<?, ?>) state.getBody().get("data")).get("content");
            assertFalse(content.isEmpty());
            assertTrue(content.stream().allMatch(row -> "JUNAEB".equals(((Map<?, ?>) row).get("nombreInstitucion"))));
        } finally {
            jdbc.update("update instituciones set id_tipo_inst=? where id_institucion=1", category);
            jdbc.update("update becas set public_id=? where id_beca=5", original);
        }
    }

    @Test void becasSinRegionAparecenDondeLaInstitucionTieneSedeYLasNacionalesEnTodas() {
        var nombre = jdbc.queryForObject("select nombre from instituciones where id_institucion=2", String.class);
        var valparaiso = jdbc.queryForObject("select id_region from regiones where nombre='Valparaiso'", Long.class);
        var santiago = jdbc.queryForObject("select id_region from regiones where abreviatura='RM'", Long.class);
        var original = jdbc.queryForObject("select public_id from becas where id_beca=5", java.util.UUID.class);
        var approved = catalogo.getPublicIds().iterator().next().toString();
        try {
            jdbc.update("update becas set public_id=? where id_beca=5", java.util.UUID.fromString(approved));
            // La beca PUCV queda sin región propia: cuenta solo donde la universidad tiene sede (Valparaíso).
            jdbc.update("update instituciones set nombre='Pontificia Universidad Católica de Valparaíso' where id_institucion=2");
            jdbc.update("delete from becas_regiones where id_beca=3");
            var enValparaiso = post("/api/becas/catalogo/buscar", null, Map.of("regionId", valparaiso, "size", 100), Map.class);
            var enSantiago = post("/api/becas/catalogo/buscar", null, Map.of("regionId", santiago, "size", 100), Map.class);
            assertTrue(enValparaiso.getBody().toString().contains(publicScholarshipId(3)));
            assertFalse(enSantiago.getBody().toString().contains(publicScholarshipId(3)));
            // JUNAEB no tiene sedes registradas: sus becas sin región son nacionales y salen en ambas.
            assertTrue(enValparaiso.getBody().toString().contains(approved));
            assertTrue(enSantiago.getBody().toString().contains(approved));

            var options = (Map<?, ?>) get("/api/becas/catalogo/filtros", null, Map.class).getBody().get("data");
            var combos = ((List<?>) options.get("combinaciones")).stream().map(c -> (List<?>) c).toList();
            var pucv = combos.stream().filter(c -> Long.valueOf(2).equals(toLong(c.get(2)))).toList();
            assertFalse(pucv.isEmpty());
            assertTrue(pucv.stream().allMatch(c -> valparaiso.equals(toLong(c.get(0)))));
            var junaeb = jdbc.queryForObject("select id_institucion from instituciones where nombre='JUNAEB'", Long.class);
            assertTrue(combos.stream().anyMatch(c -> junaeb.equals(toLong(c.get(2))) && c.get(0) == null));
        } finally {
            jdbc.update("insert into becas_regiones (id_beca, id_region) values (3, ?)", valparaiso);
            jdbc.update("update instituciones set nombre=? where id_institucion=2", nombre);
            jdbc.update("update becas set public_id=? where id_beca=5", original);
        }
    }

    private static Long toLong(Object value) {
        return value == null ? null : ((Number) value).longValue();
    }

    @Test void unaBecaQueAunNoAbreQuedaFueraDeAbiertasPeroSigueEnElCatalogo() {
        var original = jdbc.queryForMap("select estado_activa,fecha_inicio_postulacion,fecha_cierre_postulacion from becas where id_beca=1");
        var today = java.time.LocalDate.now(java.time.ZoneId.of("America/Santiago"));
        var id = publicScholarshipId(1);
        try {
            jdbc.update("update becas set estado_activa=true,fecha_inicio_postulacion=?,fecha_cierre_postulacion=? where id_beca=1",
                    java.sql.Date.valueOf(today.plusDays(1)), java.sql.Date.valueOf(today.plusDays(30)));
            assertFalse(ids("/api/becas/buscar").contains(id));
            assertTrue(ids("/api/becas/catalogo/buscar").contains(id));
            // El día en que abre ya cuenta como abierta, igual que una beca sin fecha de inicio publicada.
            jdbc.update("update becas set fecha_inicio_postulacion=? where id_beca=1", java.sql.Date.valueOf(today));
            assertTrue(ids("/api/becas/buscar").contains(id));
            jdbc.update("update becas set fecha_inicio_postulacion=null where id_beca=1");
            assertTrue(ids("/api/becas/buscar").contains(id));
        } finally {
            jdbc.update("update becas set estado_activa=?,fecha_inicio_postulacion=?,fecha_cierre_postulacion=? where id_beca=1",
                    original.get("estado_activa"), original.get("fecha_inicio_postulacion"), original.get("fecha_cierre_postulacion"));
        }
    }

    private List<String> ids(String path) {
        var response = post(path, null, Map.of("size", 100), Map.class);
        assertEquals(200, response.getStatusCode().value());
        var content = (List<?>) ((Map<?, ?>) response.getBody().get("data")).get("content");
        return content.stream().map(row -> (String) ((Map<?, ?>) row).get("idBeca")).toList();
    }

    @Test void approvedUnknownDatesRemainVisibleWithoutOpeningApplications() {
        var original = jdbc.queryForMap("select public_id,estado_activa,fecha_inicio_postulacion,fecha_cierre_postulacion from becas where id_beca=1");
        var approved = catalogo.getPublicIds().iterator().next();
        try {
            jdbc.update("update becas set estado_activa=false,fecha_cierre_postulacion=null where id_beca=1");
            assertEquals(404, get("/api/becas/catalogo/" + original.get("public_id"), null, Map.class).getStatusCode().value());
            jdbc.update("update becas set public_id=?,estado_activa=false,fecha_inicio_postulacion=null,fecha_cierre_postulacion=null where id_beca=1", approved);
            var detail = get("/api/becas/catalogo/" + approved, null, Map.class);
            assertEquals(200, detail.getStatusCode().value());
            var data = (Map<?, ?>) detail.getBody().get("data");
            assertEquals(approved.toString(), data.get("idBeca"));
            assertEquals(false, data.get("estadoActiva"));
            assertTrue(java.util.Set.of("FECHAS_POR_CONFIRMAR", "EN_REVISION").contains(data.get("estadoPostulacion")));
            assertNull(data.get("fechaCierrePostulacion"));
            var institution = jdbc.queryForMap("select i.id_institucion,i.rut from instituciones i join becas b on b.id_institucion=i.id_institucion where b.id_beca=1");
            try {
                jdbc.update("update instituciones set rut='IMP-CATALOGO-TEST' where id_institucion=?", institution.get("id_institucion"));
                var institutions = get("/api/instituciones", null, Map.class);
                assertEquals(200, institutions.getStatusCode().value());
                var options = (java.util.List<?>) institutions.getBody().get("data");
                assertTrue(options.stream().anyMatch(option -> ((Map<?, ?>) option).get("idInstitucion").toString().equals(institution.get("id_institucion").toString())));
                assertFalse(institutions.getBody().toString().contains("IMP-CATALOGO-TEST"));
            } finally {
                jdbc.update("update instituciones set rut=? where id_institucion=?", institution.get("rut"), institution.get("id_institucion"));
            }
            var response = post("/api/becas/catalogo/buscar", null, Map.of("page", 0, "size", 100), Map.class);
            assertEquals(200, response.getStatusCode().value());
            assertTrue(response.getBody().toString().contains(approved.toString()));
            assertEquals(404, get("/api/becas/" + approved, null, Map.class).getStatusCode().value());
            assertEquals(404, get("/api/becas/catalogo/00000000-0000-0000-0000-000000000001", null, Map.class).getStatusCode().value());
        } finally {
            jdbc.update("update becas set public_id=?,estado_activa=?,fecha_inicio_postulacion=?,fecha_cierre_postulacion=? where id_beca=1", original.get("public_id"), original.get("estado_activa"), original.get("fecha_inicio_postulacion"), original.get("fecha_cierre_postulacion"));
        }
    }
}
