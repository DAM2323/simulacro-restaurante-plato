package com.empresa.service;

import java.util.List;
import java.util.Optional;

import org.springframework.stereotype.Service;

import com.empresa.entity.Mesa;
import com.empresa.repository.MesaRepository;

import lombok.RequiredArgsConstructor;

@Service
@RequiredArgsConstructor
public class MesaServiceImpl implements MesaService {

    private final MesaRepository repository;

    @Override
    public List<Mesa> listaMesa() {
        return repository.findAll();
    }

    @Override
    public Mesa insertaActualizaMesa(Mesa obj) {
        return repository.save(obj);
    }

    @Override
    public Optional<Mesa> buscaPorId(int id) {
        return repository.findById(id);
    }

    @Override
    public void eliminaMesa(int id) {
        repository.deleteById(id);
    }
}