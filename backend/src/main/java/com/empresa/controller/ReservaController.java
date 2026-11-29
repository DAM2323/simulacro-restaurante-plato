package com.empresa.controller;

import java.util.List;

import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.CrossOrigin;
import org.springframework.web.bind.annotation.DeleteMapping;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.PutMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

import com.empresa.entity.Reserva;
import com.empresa.service.ReservaService;

import com.empresa.util.AppSettings;

import lombok.RequiredArgsConstructor;

@RestController
@RequestMapping("/url/reserva")
@CrossOrigin(AppSettings.URL_CROSS_ORIGIN)
@RequiredArgsConstructor
public class ReservaController {


    private final  ReservaService service;

    @GetMapping
    public ResponseEntity<List<Reserva>> lista() {
        return ResponseEntity.ok(service.listaReserva());
    }

    @PostMapping
    public ResponseEntity<Reserva> registra(@RequestBody Reserva obj) {
        return ResponseEntity.ok(service.insertaActualizaReserva(obj));
    }

    @PutMapping
    public ResponseEntity<Reserva> actualiza(@RequestBody Reserva obj) {
        return ResponseEntity.ok(service.insertaActualizaReserva(obj));
    }

    @DeleteMapping("/{id}")
    public ResponseEntity<Void> elimina(@PathVariable int id) {
        service.eliminaReserva(id);
        return ResponseEntity.ok().build();
    }
}