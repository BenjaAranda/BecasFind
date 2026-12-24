package com.becasfind.api.models.dtos;

import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;

import java.time.LocalDate;

@Getter
@Setter
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class BecaDTO {

    private Long idBeca;

    private Long version;

    private java.util.UUID publicId;

    private String nombre;

    private String descripcionCorta;

    private String montoCobertura;

    private CoberturaDTO cobertura;

    private LocalDate fechaCierrePostulacion;

    private LocalDate fechaInicioPostulacion;

    private String urlOficial;

    private String nombreInstitucion;

    private String nombreTipoBeca;

    private String nombreRegion;

    private Boolean estadoActiva;

    private EstadoPostulacion estadoPostulacion;

    /** Si la beca aparece hoy en el explorador público. Solo se informa en administración. */
    private Boolean publicada;

    /** Si la ficha se apartó del explorador, qué tan completa está y por qué. Solo se informa en administración. */
    private InformacionFicha informacion;

    private String motivoInformacion;

    private Boolean convocatoriaAnual;

    private String periodoPostulacion;
}
