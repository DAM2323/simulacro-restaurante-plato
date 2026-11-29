package com.empresa.service;

import java.util.List;
import java.util.Optional;

import org.springframework.stereotype.Service;

import com.empresa.entity.Ingrediente;
import com.empresa.repository.IngredienteRepository;

import lombok.RequiredArgsConstructor;

@Service
@RequiredArgsConstructor
public class IngredienteServiceImpl implements IngredienteService {
	
    private final IngredienteRepository repository;

    @Override
    public List<Ingrediente> listaIngrediente() {
        return repository.findAll();
    }

    @Override
    public Ingrediente insertaActualizaIngrediente(Ingrediente obj) {
        return repository.save(obj);
    }

    @Override
    public Optional<Ingrediente> buscaPorId(int id) {
        return repository.findById(id);
    }

    @Override
    public void eliminaIngrediente(int id) {
        repository.deleteById(id);
    }
}