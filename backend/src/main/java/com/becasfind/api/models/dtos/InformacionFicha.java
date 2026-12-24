package com.becasfind.api.models.dtos;

/** Por qué una ficha se ve solo en administración. Nunca se informa en el sitio público. */
public enum InformacionFicha {
    /** El beneficio existe y tiene información reciente: falta conseguir monto, requisitos o fechas. */
    POR_COMPLETAR,
    /** Sin información reciente o suficiente para saber si el beneficio existe hoy. */
    INSUFICIENTE
}
