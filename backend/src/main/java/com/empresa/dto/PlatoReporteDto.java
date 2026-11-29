package com.empresa.dto;

import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

/** Fila del reporte: cantidad de platos por categoria. */
@Data
@NoArgsConstructor
@AllArgsConstructor
public class PlatoReporteDto {

	private String categoria;
	private Long cantidad;
}
