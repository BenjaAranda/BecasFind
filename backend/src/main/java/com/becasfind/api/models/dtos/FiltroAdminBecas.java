package com.becasfind.api.models.dtos;

/** Filtros del listado administrativo; un valor null no filtra. */
public record FiltroAdminBecas(String query, EstadoPostulacion estado, Boolean publicada, Boolean activa,
                               Integer cierraEnDias, Long regionId, Long idTipoBeca, Long idInstitucion,
                               Long idTipoInstitucion, DatoFaltante falta,
                               InformacionFicha informacion) {}
