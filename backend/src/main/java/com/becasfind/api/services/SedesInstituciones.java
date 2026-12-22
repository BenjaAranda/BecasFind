package com.becasfind.api.services;

import org.springframework.core.io.ClassPathResource;
import org.springframework.stereotype.Component;

import java.io.IOException;
import java.nio.charset.StandardCharsets;
import java.text.Normalizer;
import java.util.Arrays;
import java.util.HashMap;
import java.util.Locale;
import java.util.Map;
import java.util.Set;
import java.util.stream.Collectors;

/**
 * Regiones donde cada universidad, IP o CFT tiene sedes (archivo instituciones-sedes.tsv).
 * Las becas sin región propia de esas instituciones se ofrecen en el filtro de región solo ahí;
 * cualquier otra institución sin región propia se considera nacional.
 */
@Component
public class SedesInstituciones {
    static final Set<String> REGIONES = Set.of("Arica y Parinacota", "Tarapacá", "Antofagasta", "Atacama", "Coquimbo",
            "Valparaíso", "Metropolitana de Santiago", "O'Higgins", "Maule", "Ñuble", "Biobío", "La Araucanía",
            "Los Ríos", "Los Lagos", "Aysén", "Magallanes");

    private final Map<String, Set<String>> sedes = new HashMap<>();

    public SedesInstituciones() throws IOException {
        try (var input = new ClassPathResource("instituciones-sedes.tsv").getInputStream()) {
            for (String line : new String(input.readAllBytes(), StandardCharsets.UTF_8).lines().toList()) {
                if (line.isBlank() || line.startsWith("#")) continue;
                String[] parts = line.split("\t");
                if (parts.length != 2) throw new IllegalStateException("Línea de sedes no válida: " + line);
                Set<String> regiones = Arrays.stream(parts[1].split("\\|")).map(String::strip).collect(Collectors.toUnmodifiableSet());
                if (!REGIONES.containsAll(regiones)) throw new IllegalStateException("Región desconocida en sedes: " + line);
                sedes.put(normalizar(parts[0]), regiones.stream().map(SedesInstituciones::normalizar).collect(Collectors.toUnmodifiableSet()));
            }
        }
    }

    /** Si la institución está en la lista de sedes (si no, sus becas sin región se tratan como nacionales). */
    public boolean conocida(String institucion) {
        return sedes.containsKey(normalizar(institucion));
    }

    /** Si la institución tiene sede en la región (por nombre, sin importar tildes). */
    public boolean tieneSedeEn(String institucion, String region) {
        Set<String> regiones = sedes.get(normalizar(institucion));
        return regiones != null && regiones.contains(normalizar(region));
    }

    static String normalizar(String nombre) {
        return Normalizer.normalize(nombre == null ? "" : nombre, Normalizer.Form.NFD).replaceAll("\\p{M}", "")
                .toLowerCase(Locale.ROOT).replace('-', ' ').replaceAll("[^a-z0-9' ]", " ").replaceAll("\\s+", " ").strip();
    }
}
