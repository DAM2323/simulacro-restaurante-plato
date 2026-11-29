package com.empresa.controller;

import java.util.List;

import org.springframework.web.bind.annotation.CrossOrigin;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.ResponseBody;
import org.springframework.web.bind.annotation.RestController;

import com.empresa.dto.UsuarioResponseDto;
import com.empresa.entity.DataCatalogo;
import com.empresa.entity.Mesa;
import com.empresa.service.DataCatalogoService;
import com.empresa.service.MesaService;
import com.empresa.service.UsuarioService;
import com.empresa.util.AppSettings;

import lombok.RequiredArgsConstructor;

@RestController
@RequestMapping("/api/util")
@RequiredArgsConstructor
@CrossOrigin(AppSettings.URL_CROSS_ORIGIN)
public class UtilController {

	private final DataCatalogoService dataCatalogoService;
	private final UsuarioService usuarioService;
	private final MesaService mesaService;

	// ---------------------------------------------------------------
	// Combos de claves foraneas hacia otras tablas
	// ---------------------------------------------------------------

	// Mesero (idUsuario), Reserva (idUsuario)
	@GetMapping("/listaUsuarios")
	@ResponseBody
	public List<UsuarioResponseDto> listaUsuarios() {
		return usuarioService.listaUsuarios();
	}

	// Reserva (idMesa)
	@GetMapping("/listaMesas")
	@ResponseBody
	public List<Mesa> listaMesas() {
		return mesaService.listaMesa();
	}

	// ---------------------------------------------------------------
	// Combos de claves foraneas hacia datacatalogo
	// ---------------------------------------------------------------

	// Mesa (idEstadoMesa)
	@GetMapping("/listaEstadoMesa")
	@ResponseBody
	public List<DataCatalogo> listaEstadoMesa() {
		return dataCatalogoService.listaDataCatalogo(AppSettings.CATALOGO_01_ESTADO_MESA);
	}

	// Plato (idCategoria)
	@GetMapping("/listaCategoriaPlato")
	@ResponseBody
	public List<DataCatalogo> listaCategoriaPlato() {
		return dataCatalogoService.listaDataCatalogo(AppSettings.CATALOGO_02_CATEGORIA_PLATO);
	}

	// Ingrediente (idUnidadMedida)
	@GetMapping("/listaUnidadDeMedida")
	@ResponseBody
	public List<DataCatalogo> listaUnidadDeMedida() {
		return dataCatalogoService.listaDataCatalogo(AppSettings.CATALOGO_05_UNIDAD_DE_MEDIDA);
	}

	// Reserva (idEstadoReserva)
	// OJO: el script no tiene un catalogo "Estado Reserva". Los datos de ejemplo de reserva usan
	// los ids 1, 2 y 3 (Disponible, Ocupada, Reservada), que son del catalogo Estado Mesa.
	@GetMapping("/listaEstadoReserva")
	@ResponseBody
	public List<DataCatalogo> listaEstadoReserva() {
		return dataCatalogoService.listaDataCatalogo(AppSettings.CATALOGO_01_ESTADO_MESA);
	}

	// Pertenecen a Pedido / DetallePedido (no los usan los cinco registros de los alumnos)
	@GetMapping("/listaEstadoPedido")
	@ResponseBody
	public List<DataCatalogo> listaEstadoPedido() {
		return dataCatalogoService.listaDataCatalogo(AppSettings.CATALOGO_03_ESTADO_PEDIDO);
	}

	@GetMapping("/listaMetodoPago")
	@ResponseBody
	public List<DataCatalogo> listaMetodoPago() {
		return dataCatalogoService.listaDataCatalogo(AppSettings.CATALOGO_04_METODO_PAGO);
	}
}
