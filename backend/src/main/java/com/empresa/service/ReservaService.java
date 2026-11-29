 package com.empresa.service;

import com.empresa.entity.Reserva;
import java.util.List;
import java.util.Optional;

public interface ReservaService {
    List<Reserva> listaReserva();
    Reserva insertaActualizaReserva(Reserva obj);
    Optional<Reserva> buscaPorId(int id);
    void eliminaReserva(int id);
}