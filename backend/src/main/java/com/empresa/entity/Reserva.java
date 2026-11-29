package com.empresa.entity;

import java.time.LocalDateTime;

import com.fasterxml.jackson.annotation.JsonIgnoreProperties;

import jakarta.persistence.Entity;
import jakarta.persistence.GeneratedValue;
import jakarta.persistence.GenerationType;
import jakarta.persistence.Id;
import jakarta.persistence.JoinColumn;
import jakarta.persistence.ManyToOne;
import jakarta.persistence.Table;
import lombok.Getter;
import lombok.Setter;

@Getter
@Setter
@Entity
@Table(name = "reserva")
public class Reserva {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private int idReserva;

    // "password" se ignora para no exponer el hash en las respuestas JSON
    @JsonIgnoreProperties({ "hibernateLazyInitializer", "handler", "password" })
    @ManyToOne
    @JoinColumn(name = "idUsuario")
    private Usuario usuario;

    @JsonIgnoreProperties({ "hibernateLazyInitializer", "handler" })
    @ManyToOne
    @JoinColumn(name = "idMesa")
    private Mesa mesa;

    @JsonIgnoreProperties({ "hibernateLazyInitializer", "handler" })
    @ManyToOne
    @JoinColumn(name = "idEstadoReserva")
    private DataCatalogo estadoReserva;

    private LocalDateTime fechaReserva;

    private int numeroPersonas;
}