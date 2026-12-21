package com.becasfind.api.models.dtos;

import java.util.List;

public record FiltrosBecaDTO(List<Opcion> regiones, List<Opcion> tiposBeca,
                           List<Opcion> instituciones, List<Opcion> categorias,
                           /** Cada elemento es [idRegion, idTipoBeca, idInstitucion, idTipoInstitucion]; null si no aplica. */
                           List<List<Long>> combinaciones) {
    public record Opcion(Long id, String nombre) {}
}
