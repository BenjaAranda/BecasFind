package com.becasfind.api.services;

import java.text.Normalizer;
import java.util.List;
import java.util.Locale;

/**
 * Prioridad de cada institución en el orden «Más relevantes» del explorador (menor = más arriba).
 *
 * <p>Primero las universidades, según los años de acreditación institucional de la CNA
 * (excelencia 7, avanzada 6 y 5, 4, básica), después los institutos profesionales y CFT, otras
 * organizaciones y las municipalidades. Los beneficios del Estado (MINEDUC y JUNAEB) van al final,
 * porque ya tienen su propia vista «Estatales y JUNAEB». Los nombres se comparan sin tildes ni mayúsculas
 * para cubrir las variantes que trae el catálogo («Universidad de Las Americas», «UTFSM»...).</p>
 */
public final class RelevanciaInstituciones {

    public static final int ESTADO = 500;
    public static final int UNIVERSIDAD_SIN_RANKING = 150;
    public static final int TECNICO_PROFESIONAL_SIN_RANKING = 290;
    public static final int OTRA = 300;
    public static final int MUNICIPAL = 400;

    /** Universidades en orden de prioridad; cada entrada admite alias. */
    private static final List<List<String>> UNIVERSIDADES = List.of(
            // Acreditación de excelencia (7 años)
            List.of("universidad de chile", "uchile"),
            List.of("pontificia universidad catolica de chile", "puc chile"),
            List.of("universidad de concepcion"),
            List.of("universidad de santiago", "usach"),
            List.of("pontificia universidad catolica de valparaiso", "pucv"),
            // Avanzada (6 años)
            List.of("universidad tecnica federico santa maria", "utfsm", "usm"),
            List.of("universidad de los andes"),
            List.of("universidad adolfo ibanez"),
            List.of("universidad diego portales"),
            List.of("universidad austral"),
            List.of("universidad del desarrollo"),
            List.of("andres bello", "unab"),
            List.of("universidad de talca"),
            List.of("universidad de valparaiso"),
            List.of("universidad catolica del norte"),
            List.of("universidad de la frontera"),
            List.of("universidad de tarapaca"),
            // Avanzada (5 años)
            List.of("universidad del bio-bio", "universidad del bio bio", "universidad del biobio"),
            List.of("universidad de antofagasta"),
            List.of("universidad de la serena"),
            List.of("universidad catolica de la santisima concepcion"),
            List.of("universidad catolica de temuco"),
            List.of("universidad catolica del maule"),
            List.of("universidad alberto hurtado"),
            List.of("universidad de playa ancha"),
            List.of("universidad de los lagos"),
            List.of("universidad de magallanes"),
            List.of("universidad arturo prat"),
            List.of("universidad mayor"),
            List.of("universidad finis terrae"),
            List.of("universidad san sebastian"),
            List.of("universidad central"),
            List.of("universidad autonoma de chile", "universidad autonoma"),
            List.of("universidad de las americas", "udla"),
            // Avanzada (4 años)
            List.of("universidad catolica silva henriquez"),
            List.of("universidad de atacama"),
            List.of("universidad de o'higgins", "universidad de ohiggins"),
            List.of("universidad metropolitana de ciencias de la educacion", "umce"),
            List.of("universidad tecnologica metropolitana", "utem"),
            List.of("universidad santo tomas"),
            List.of("universidad bernardo o'higgins", "universidad bernardo ohiggins"),
            List.of("universidad academia de humanismo cristiano"),
            List.of("universidad vina del mar", "universidad de vina del mar"),
            // Básica (3 años)
            List.of("universidad de aysen"),
            List.of("universidad gabriela mistral"),
            List.of("universidad miguel de cervantes"),
            List.of("universidad adventista"),
            List.of("uniacc"),
            List.of("universidad del alba"));

    /** Institutos profesionales y CFT, del más grande y mejor acreditado al resto. */
    private static final List<List<String>> TECNICO_PROFESIONALES = List.of(
            List.of("duoc"),
            List.of("inacap"),
            List.of("santo tomas"),
            List.of("aiep"),
            List.of("ip chile"),
            List.of("enac"));

    private RelevanciaInstituciones() {
    }

    public static int prioridad(String nombre, String tipo) {
        String name = normalizar(nombre);
        String category = normalizar(tipo);
        if (name.contains("junaeb") || name.contains("ministerio de educacion")
                || name.contains("junta nacional de auxilio escolar") || category.equals("organismo gubernamental")) {
            return ESTADO;
        }
        if (category.equals("municipal") || name.startsWith("municipalidad") || name.startsWith("ilustre municipalidad")) {
            return MUNICIPAL;
        }
        int universidad = buscar(UNIVERSIDADES, name);
        if (universidad >= 0) return 10 + universidad;
        int tecnico = buscar(TECNICO_PROFESIONALES, name);
        if (tecnico >= 0) return 200 + tecnico;
        if (category.equals("universidad") || name.startsWith("universidad")) return UNIVERSIDAD_SIN_RANKING;
        if (category.equals("instituto profesional") || category.equals("centro de formacion tecnica")) {
            return TECNICO_PROFESIONAL_SIN_RANKING;
        }
        return OTRA;
    }

    private static int buscar(List<List<String>> lista, String name) {
        String words = " " + name.replaceAll("[()/,.]", " ").replaceAll("\\s+", " ") + " ";
        for (int i = 0; i < lista.size(); i++) {
            for (String alias : lista.get(i)) {
                if (words.contains(" " + alias + " ")) return i;
            }
        }
        return -1;
    }

    static String normalizar(String value) {
        if (value == null) return "";
        String plain = Normalizer.normalize(value, Normalizer.Form.NFD).replaceAll("\\p{M}", "");
        return plain.toLowerCase(Locale.ROOT).replace('’', '\'').replaceAll("\\s+", " ").strip();
    }
}
