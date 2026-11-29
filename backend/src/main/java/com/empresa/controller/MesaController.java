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

import com.empresa.entity.Mesa;
import com.empresa.service.MesaService;

import com.empresa.util.AppSettings;

import lombok.RequiredArgsConstructor;

@RestController
@RequestMapping("/url/mesa")
@CrossOrigin(AppSettings.URL_CROSS_ORIGIN)
@RequiredArgsConstructor
public class MesaController {

    private final MesaService service;

    @GetMapping
    public ResponseEntity<List<Mesa>> lista() {
        return ResponseEntity.ok(service.listaMesa());
    }

    @PostMapping
    public ResponseEntity<Mesa> registra(@RequestBody Mesa obj) {
        return ResponseEntity.ok(service.insertaActualizaMesa(obj));
    }

    @PutMapping
    public ResponseEntity<Mesa> actualiza(@RequestBody Mesa obj) {
        return ResponseEntity.ok(service.insertaActualizaMesa(obj));
    }

    @DeleteMapping("/{id}")
    public ResponseEntity<Void> elimina(@PathVariable int id) {
        service.eliminaMesa(id);
        return ResponseEntity.ok().build();
    }
}