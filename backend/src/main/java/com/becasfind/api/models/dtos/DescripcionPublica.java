package com.becasfind.api.models.dtos;

import java.util.HashSet;
import java.util.Set;
import java.util.regex.Pattern;

/**
 * Deja en la descripción solo lo que le sirve a un estudiante. El catálogo guarda además notas internas
 * de revisión (fuentes, dictámenes, alcances) que nunca deben salir por el API público.
 */
final class DescripcionPublica {
    private static final Set<String> SECCIONES = Set.of("BENEFICIO", "REQUISITOS PRINCIPALES", "REQUISITOS", "LÍMITES", "DOCUMENTOS REQUERIDOS");
    private static final Pattern TRAZABILIDAD = Pattern.compile("(?i)TRAZABILIDAD EDITORIAL:");
    /** Rótulo en mayúsculas con dos puntos. */
    private static final Pattern ENCABEZADO = Pattern.compile(
            "^([A-ZÁÉÍÓÚÑÜ][A-ZÁÉÍÓÚÑÜ0-9 /·.,-]*[A-ZÁÉÍÓÚÑÜ0-9])(?:\\s*\\([^)]*\\))?\\s*:.*$");
    /** Título suelto con fecha («ACLARACIÓN DOCUMENTAL · 03/11/2026»). */
    private static final Pattern TITULO = Pattern.compile("^[A-ZÁÉÍÓÚÑÜ][A-ZÁÉÍÓÚÑÜ ]{3,}·.*$");

    private DescripcionPublica() { }

    static String limpiar(String texto) {
        if (texto == null) return null;
        String visible = TRAZABILIDAD.split(texto, 2)[0].strip();
        var salida = new StringBuilder();
        var vistas = new HashSet<String>();
        boolean conRotulos = false;
        boolean copiar = false;
        for (String linea : visible.split("\\R")) {
            var m = ENCABEZADO.matcher(linea.strip());
            boolean rotulo = m.matches();
            if (rotulo || TITULO.matcher(linea.strip()).matches()) {
                conRotulos = true;
                // Una sección repetida es una versión anterior de la ficha.
                copiar = rotulo && SECCIONES.contains(m.group(1)) && vistas.add(m.group(1));
            }
            if (copiar) salida.append(linea).append('\n');
        }
        return conRotulos ? salida.toString().strip() : visible;
    }
}
