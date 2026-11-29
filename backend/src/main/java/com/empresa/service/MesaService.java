package com.empresa.service;

import com.empresa.entity.Mesa;
import java.util.List;
import java.util.Optional;

public interface MesaService {
    List<Mesa> listaMesa();
    Mesa insertaActualizaMesa(Mesa obj);
    Optional<Mesa> buscaPorId(int id);
    void eliminaMesa(int id);
}