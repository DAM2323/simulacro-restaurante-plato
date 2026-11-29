package com.empresa.service;

import java.util.List;

import com.empresa.dto.UsuarioResponseDto;

public interface UsuarioService {
	public abstract UsuarioResponseDto buscaPorId(int idUsuario);
	public abstract List<UsuarioResponseDto> listaUsuarios();
}
