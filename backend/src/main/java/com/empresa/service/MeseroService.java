package com.empresa.service;

import com.empresa.entity.Mesero;
import java.util.List;
import java.util.Optional;

public interface MeseroService {
    List<Mesero> listaMesero();
    Mesero insertaActualizaMesero(Mesero obj);
    Optional<Mesero> buscaPorId(int id);
    void eliminaMesero(int id);
}