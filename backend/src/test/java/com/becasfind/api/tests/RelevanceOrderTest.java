package com.becasfind.api.tests;

import com.becasfind.api.models.dtos.BecaRequest;
import com.becasfind.api.services.BecaService;
import com.becasfind.api.services.RelevanciaInstituciones;
import org.junit.jupiter.api.Test;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.data.domain.PageRequest;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.test.annotation.DirtiesContext;
import org.springframework.transaction.annotation.Transactional;
import java.time.LocalDate;
import java.util.List;
import static org.junit.jupiter.api.Assertions.*;

@DirtiesContext(classMode = DirtiesContext.ClassMode.AFTER_CLASS)
class RelevanceOrderTest extends BaseTest {
    @Autowired BecaService becas;
    @Autowired JdbcTemplate jdbc;

    @Test void institucionesSePriorizanPorAlcanceYAcreditacion() {
        assertEquals(RelevanciaInstituciones.ESTADO, RelevanciaInstituciones.prioridad("JUNAEB", "Organismo Gubernamental"));
        assertEquals(RelevanciaInstituciones.ESTADO, RelevanciaInstituciones.prioridad("Ministerio de Educación", null));
        assertEquals(RelevanciaInstituciones.ESTADO, RelevanciaInstituciones.prioridad("JUNAEB / Municipalidad de Arica", "Municipal"));
        int uchile = RelevanciaInstituciones.prioridad("Universidad de Chile", "Universidad");
        int puc = RelevanciaInstituciones.prioridad("Pontificia Universidad Católica de Chile", "Universidad");
        int utfsm = RelevanciaInstituciones.prioridad("Universidad Técnica Federico Santa Maria", "Universidad");
        int unab = RelevanciaInstituciones.prioridad("Universidad Nacional Andrés Bello", "Universidad");
        int udla = RelevanciaInstituciones.prioridad("Universidad de Las Americas", "Universidad");
        int ucsc = RelevanciaInstituciones.prioridad("Universidad Católica de la Santisima Concepción", "Universidad");
        int udec = RelevanciaInstituciones.prioridad("Universidad de Concepción", "Universidad");
        assertTrue(uchile < puc && puc < utfsm && utfsm < unab && unab < udla);
        assertTrue(udec < utfsm && udec != ucsc);
        assertEquals(utfsm, RelevanciaInstituciones.prioridad("UTFSM", "Universidad"));
        assertEquals(udla, RelevanciaInstituciones.prioridad("Universidad de Las Américas", "Universidad"));
        assertNotEquals(uchile, RelevanciaInstituciones.prioridad("Universidad Autónoma de Chile", "Universidad"));
        assertTrue(udla < RelevanciaInstituciones.UNIVERSIDAD_SIN_RANKING);
        int duoc = RelevanciaInstituciones.prioridad("DUOC UC", "Universidad");
        int enac = RelevanciaInstituciones.prioridad("CFT ENAC", "Centro de Formación Técnica");
        assertTrue(RelevanciaInstituciones.UNIVERSIDAD_SIN_RANKING < duoc && duoc < enac
                && enac < RelevanciaInstituciones.MUNICIPAL
                && RelevanciaInstituciones.MUNICIPAL < RelevanciaInstituciones.ESTADO);
        assertNotEquals(RelevanciaInstituciones.prioridad("Universidad Santo Tomás", null),
                RelevanciaInstituciones.prioridad("Santo Tomás", "Instituto Profesional"));
        assertEquals(RelevanciaInstituciones.MUNICIPAL, RelevanciaInstituciones.prioridad("Municipalidad de Timaukel", "Municipal"));
    }

    private long institucion(String nombre, String tipo) {
        long tipoId = jdbc.queryForObject("select id_tipo_inst from tipos_institucion where nombre=?", Long.class, tipo);
        jdbc.update("insert into instituciones (id_tipo_inst, rut, nombre) values (?, ?, ?)", tipoId,
                "REL-" + Math.abs(nombre.hashCode()), nombre);
        return jdbc.queryForObject("select id_institucion from instituciones where nombre=?", Long.class, nombre);
    }

    private long beca(long institucion, String nombre, LocalDate inicio, LocalDate cierre) {
        var r = new BecaRequest();
        r.setNombre("Relevancia-" + nombre);
        r.setIdInstitucion(institucion);
        r.setIdTipoBeca(1L);
        r.setEstadoActiva(true);
        r.setFechaInicioPostulacion(inicio);
        r.setFechaCierrePostulacion(cierre);
        return becas.create(1L, r).getIdBeca();
    }

    @Test @Transactional
    void ordenRelevanciaPoneUniversidadesMunicipiosYEstadoEnEseOrden() {
        LocalDate far = LocalDate.of(2030, 12, 31), future = LocalDate.of(2030, 1, 1);
        long mineduc = institucion("Ministerio de Educación Relevancia", "Organismo Gubernamental");
        long uchile = institucion("Universidad de Chile", "Universidad");
        long ulagos = institucion("Universidad de Los Lagos", "Universidad");
        long muniA = institucion("Municipalidad de Arauco", "Municipal");
        long muniZ = institucion("Municipalidad de Zapallar", "Municipal");

        long muniCerrada = beca(muniA, "a muni próxima", future, far);
        long muniAbierta = beca(muniZ, "z muni abierta", null, far);
        long lagos = beca(ulagos, "lagos", null, far);
        long chile = beca(uchile, "chile", null, far);
        long bicentenario = beca(mineduc, "Beca Bicentenario", null, far);
        long gratuidad = beca(mineduc, "Gratuidad", null, far);

        var ids = becas.buscarCatalogo(null, null, null, "Relevancia-", null, null, null, "relevancia",
                PageRequest.of(0, 100)).map(b -> b.getIdBeca()).getContent();
        assertEquals(List.of(chile, lagos, muniAbierta, muniCerrada, gratuidad, bicentenario), ids);
        var page = becas.buscarCatalogo(null, null, null, "Relevancia-", null, null, null, "relevancia", PageRequest.of(1, 2));
        assertEquals(List.of(muniAbierta, muniCerrada), page.map(b -> b.getIdBeca()).getContent());
        assertEquals(6, page.getTotalElements());
    }
}
