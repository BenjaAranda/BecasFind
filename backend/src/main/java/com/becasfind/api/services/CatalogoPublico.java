package com.becasfind.api.services;

import com.becasfind.api.models.dtos.InformacionFicha;
import org.springframework.core.io.ClassPathResource;
import org.springframework.stereotype.Component;
import java.io.IOException;
import java.nio.charset.StandardCharsets;
import java.util.Map;
import java.util.Set;
import java.util.UUID;
import java.util.stream.Collectors;

@Component
public class CatalogoPublico {
    private final Set<UUID> publicIds;
    private final Set<UUID> enRevision;
    private final Map<UUID, FichaApartada> apartadas;

    /** Ficha que se ve solo en administración, con su clasificación y el motivo. */
    public record FichaApartada(InformacionFicha informacion, String motivo) {}

    public CatalogoPublico() throws IOException {
        try (var input = new ClassPathResource("catalogo-publico-uuid.txt").getInputStream()) {
            publicIds = new String(input.readAllBytes(), StandardCharsets.UTF_8).lines()
                    .filter(line -> !line.isBlank()).map(UUID::fromString).collect(Collectors.toUnmodifiableSet());
        }
        try (var input = new ClassPathResource("catalogo-en-revision-uuid.txt").getInputStream()) {
            enRevision = new String(input.readAllBytes(), StandardCharsets.UTF_8).lines()
                    .filter(line -> !line.isBlank()).map(UUID::fromString).collect(Collectors.toUnmodifiableSet());
        }
        if (!publicIds.containsAll(enRevision)) throw new IllegalStateException("La revisión debe pertenecer al catálogo público");
        // Una ficha por línea: UUID, clasificación y motivo separados por tabulaciones.
        try (var input = new ClassPathResource("catalogo-solo-administracion.txt").getInputStream()) {
            apartadas = new String(input.readAllBytes(), StandardCharsets.UTF_8).lines()
                    .filter(line -> !line.isBlank()).map(line -> line.split("\t", 3))
                    .collect(Collectors.toUnmodifiableMap(campos -> UUID.fromString(campos[0]),
                            campos -> new FichaApartada(InformacionFicha.valueOf(campos[1]), campos[2])));
        }
        if (apartadas.keySet().stream().anyMatch(publicIds::contains)) {
            throw new IllegalStateException("Una ficha solo de administración no puede estar en el catálogo público");
        }
    }

    public com.becasfind.api.models.dtos.EstadoPostulacion estado(com.becasfind.api.models.entities.Beca beca) {
        if (enRevision.contains(beca.getPublicId())) return com.becasfind.api.models.dtos.EstadoPostulacion.EN_REVISION;
        return com.becasfind.api.models.dtos.EstadoPostulacion.calcular(beca.getEstadoActiva(), beca.getConvocatoriaAnual(), beca.getFechaInicioPostulacion(), beca.getFechaCierrePostulacion());
    }

    /** La misma regla con que el explorador muestra una beca: está en el catálogo o tiene un plazo vigente. */
    public boolean publicada(UUID publicId, Boolean activa, java.time.LocalDate cierre, java.time.LocalDate hoy) {
        return publicIds.contains(publicId) || vigente(activa, cierre, hoy);
    }

    public static boolean vigente(Boolean activa, java.time.LocalDate cierre, java.time.LocalDate hoy) {
        return Boolean.TRUE.equals(activa) && cierre != null && !cierre.isBefore(hoy);
    }

    /** La ficha apartada del explorador, o null si no lo está. */
    public FichaApartada apartada(UUID publicId) {
        return apartadas.get(publicId);
    }

    public Set<UUID> apartadas(InformacionFicha informacion) {
        return apartadas.entrySet().stream().filter(ficha -> ficha.getValue().informacion() == informacion)
                .map(Map.Entry::getKey).collect(Collectors.toUnmodifiableSet());
    }

    public Set<UUID> getEnRevision() {
        return enRevision;
    }

    public Set<UUID> getPublicIds() {
        return publicIds;
    }
}
