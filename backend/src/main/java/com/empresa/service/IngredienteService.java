package com.empresa.service;

import com.empresa.entity.Ingrediente;
import java.util.List;
import java.util.Optional;

public interface IngredienteService {
    List<Ingrediente> listaIngrediente();
    Ingrediente insertaActualizaIngrediente(Ingrediente obj);
    Optional<Ingrediente> buscaPorId(int id);
    void eliminaIngrediente(int id);
}