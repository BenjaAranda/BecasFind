package com.becasfind.api.services;

import java.util.ArrayList;
import java.util.List;
import java.util.Locale;
import java.util.Map;
import java.util.Set;

/**
 * Convierte lo que escribe el estudiante en términos de búsqueda: sin tildes ni mayúsculas, sin palabras vacías
 * («de», «la», «beca»…), con plurales simples reducidos y con las siglas de instituciones conocidas expandidas.
 * Cada término puede tener alternativas: «uc» calza con «catolica» o con la palabra «uc».
 */
final class TextoBusqueda {

    /** Un término ya normalizado y su forma de calzar: dentro de cualquier palabra o solo al inicio de una. */
    record Alternativa(String texto, boolean inicioDePalabra) { }

    private static final Set<String> PALABRAS_VACIAS = Set.of(
            "a", "al", "con", "de", "del", "e", "el", "en", "la", "las", "lo", "los", "o", "para", "por", "u",
            "un", "una", "y", "beca", "becas");

    /** Siglas de uso común en Chile y el fragmento del nombre oficial que las identifica. */
    private static final Map<String, List<String>> SIGLAS = Map.ofEntries(
            Map.entry("uc", List.of("catolica")),
            Map.entry("puc", List.of("pontificia universidad catolica")),
            Map.entry("pucv", List.of("catolica de valparaiso")),
            Map.entry("ucn", List.of("catolica del norte")),
            Map.entry("ucm", List.of("catolica del maule")),
            Map.entry("uct", List.of("catolica de temuco")),
            Map.entry("ucsc", List.of("catolica de la santisima")),
            Map.entry("ucsh", List.of("catolica silva henriquez")),
            Map.entry("uch", List.of("universidad de chile")),
            Map.entry("uchile", List.of("universidad de chile")),
            Map.entry("usach", List.of("universidad de santiago")),
            Map.entry("udec", List.of("universidad de concepcion")),
            Map.entry("udp", List.of("diego portales")),
            Map.entry("uai", List.of("adolfo iba")),
            Map.entry("udd", List.of("del desarrollo")),
            Map.entry("unab", List.of("andres bello")),
            Map.entry("uss", List.of("san sebastian")),
            Map.entry("utfsm", List.of("federico santa maria")),
            Map.entry("usm", List.of("federico santa maria")),
            Map.entry("ufro", List.of("de la frontera")),
            Map.entry("uach", List.of("universidad austral")),
            Map.entry("utem", List.of("tecnologica metropolitana")),
            Map.entry("umce", List.of("metropolitana de ciencias de la educacion")),
            Map.entry("uv", List.of("universidad de valparaiso")),
            Map.entry("uta", List.of("universidad de tarapaca")),
            Map.entry("ulagos", List.of("universidad de los lagos")),
            Map.entry("ubb", List.of("bio bio", "biobio")),
            Map.entry("ust", List.of("santo tomas")),
            Map.entry("cft", List.of("centro de formacion tecnica")),
            Map.entry("ip", List.of("instituto profesional")));

    /** Vocales con tilde o diéresis, la ñ y los signos que separan palabras («Bío-Bío», «(UC)»). */
    static final String CON_TILDE = "áéíóúàèìòùäëïöüâêîôûñ()/-.,:;\"'«»";
    static final String SIN_TILDE = "aeiouaeiouaeiouaeioun            ";

    private TextoBusqueda() {
    }

    /** Minúsculas y sin tildes, igual que la expresión SQL con la que se compara cada campo. */
    static String normalizar(String text) {
        String lower = text.toLowerCase(Locale.ROOT);
        StringBuilder out = new StringBuilder(lower.length());
        for (char c : lower.toCharArray()) {
            int i = CON_TILDE.indexOf(c);
            out.append(i >= 0 ? SIN_TILDE.charAt(i) : c);
        }
        return out.toString();
    }

    /** Cada elemento es un término que la ficha debe contener; basta con una de sus alternativas. */
    static List<List<Alternativa>> terminos(String query) {
        List<String> palabras = new ArrayList<>();
        for (String palabra : normalizar(query).split("[^\\p{L}\\p{N}]+")) {
            if (!palabra.isEmpty() && !palabras.contains(palabra)) palabras.add(palabra);
        }
        List<String> utiles = palabras.stream().filter(p -> !PALABRAS_VACIAS.contains(p)).toList();
        // «beca» sola, o «de la», sigue buscando algo en vez de devolver todo el catálogo.
        if (utiles.isEmpty()) utiles = palabras;

        List<List<Alternativa>> terminos = new ArrayList<>();
        for (String palabra : utiles) {
            List<Alternativa> alternativas = new ArrayList<>();
            // Una palabra corta («uc», «ip») dentro de otra no significa nada: «educacion» no es la «uc».
            alternativas.add(new Alternativa(singular(palabra), palabra.length() <= 3));
            for (String nombre : SIGLAS.getOrDefault(palabra, List.of())) alternativas.add(new Alternativa(nombre, false));
            terminos.add(alternativas);
        }
        return terminos;
    }

    /** «universidades» → «universidad», «indigenas» → «indigena»: la ficha en singular también calza. */
    static String singular(String palabra) {
        if (palabra.length() > 5 && palabra.endsWith("es") && "dlnrz".indexOf(palabra.charAt(palabra.length() - 3)) >= 0) {
            return palabra.substring(0, palabra.length() - 2);
        }
        if (palabra.length() > 4 && palabra.endsWith("s")) return palabra.substring(0, palabra.length() - 1);
        return palabra;
    }

    static String escaparLike(String literal) {
        return literal.replace("!", "!!").replace("%", "!%").replace("_", "!_");
    }
}
