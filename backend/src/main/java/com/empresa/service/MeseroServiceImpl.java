package com.empresa.service;

import java.util.List;
import java.util.Optional;

import org.springframework.stereotype.Service;

import com.empresa.entity.Mesero;
import com.empresa.repository.MeseroRepository;

import lombok.RequiredArgsConstructor;

@Service
@RequiredArgsConstructor
public class MeseroServiceImpl implements MeseroService {

    private final MeseroRepository repository;

    @Override
    public List<Mesero> listaMesero() {
        return repository.findAll();
    }

    @Override
    public Mesero insertaActualizaMesero(Mesero obj) {
        return repository.save(obj);
    }

    @Override
    public Optional<Mesero> buscaPorId(int id) {
        return repository.findById(id);
    }

    @Override
    public void eliminaMesero(int id) {
        repository.deleteById(id);
    }
}