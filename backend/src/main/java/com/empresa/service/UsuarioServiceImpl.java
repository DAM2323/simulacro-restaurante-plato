package com.empresa.service;

import java.util.List;

import org.springframework.stereotype.Service;

import com.empresa.dto.UsuarioResponseDto;
import com.empresa.entity.Usuario;
import com.empresa.repository.UsuarioRepository;

import lombok.RequiredArgsConstructor;

@Service
@RequiredArgsConstructor
public class UsuarioServiceImpl implements UsuarioService{

	private final UsuarioRepository repository;
	
	@Override
	public UsuarioResponseDto buscaPorId(int idUsuario) {
		Usuario objUsuario = repository.findById(idUsuario).orElse(null);
		if (objUsuario == null) {
			return null;
		}else {
			UsuarioResponseDto objDto = new UsuarioResponseDto();
			objDto.setIdUsuario(objUsuario.getIdUsuario());
			objDto.setNombreCompleto(
					objUsuario.getNombres().
					concat(" ").
					concat(objUsuario.getApellidos()));
			objDto.setDni(objUsuario.getDni());
			objDto.setCorreo(objUsuario.getCorreo());
			return objDto;
		}
	}

	@Override
	public List<UsuarioResponseDto> listaUsuarios() {
		return repository.findAll().stream().map(u -> new UsuarioResponseDto(
				u.getIdUsuario(), u.getNombreCompleto(), u.getDni(), u.getCorreo())).toList();
	}

}
