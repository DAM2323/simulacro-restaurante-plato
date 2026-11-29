package com.empresa.service;

import java.util.List;
import java.util.Optional;

import org.springframework.stereotype.Service;

import com.empresa.dto.PlatoReporteDto;
import com.empresa.entity.Plato;
import com.empresa.repository.PlatoRepository;

import lombok.RequiredArgsConstructor;

@Service
@RequiredArgsConstructor
public class PlatoServiceImpl implements PlatoService {

    private final PlatoRepository repository;

    @Override
    public List<Plato> listaPlato() {
        return repository.findAll();
    }

    @Override
    public Plato insertaActualizaPlato(Plato obj) {
        return repository.save(obj);
    }

    @Override
    public Optional<Plato> buscaPorId(int id) {
        return repository.findById(id);
    }

    @Override
    public void eliminaPlato(int id) {
        repository.deleteById(id);
    }

    @Override
    public List<Plato> consultaPorNombreYCategoria(String nombre, int idCategoria) {
        return repository.consultaPorNombreYCategoria("%" + nombre.trim() + "%", idCategoria);
    }

    @Override
    public List<PlatoReporteDto> reportePlatosPorCategoria() {
        return repository.reportePlatosPorCategoria();
    }
}