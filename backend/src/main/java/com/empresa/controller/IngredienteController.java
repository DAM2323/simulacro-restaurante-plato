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

import com.empresa.entity.Ingrediente;
import com.empresa.service.IngredienteService;

import com.empresa.util.AppSettings;

import lombok.RequiredArgsConstructor;

@RestController
@RequestMapping("/url/ingrediente")
@CrossOrigin(AppSettings.URL_CROSS_ORIGIN)
@RequiredArgsConstructor
public class IngredienteController {

    private final  IngredienteService service;

    @GetMapping
    public ResponseEntity<List<Ingrediente>> lista() {
        return ResponseEntity.ok(service.listaIngrediente());
    }

    @PostMapping
    public ResponseEntity<Ingrediente> registra(@RequestBody Ingrediente obj) {
        return ResponseEntity.ok(service.insertaActualizaIngrediente(obj));
    }

    @PutMapping
    public ResponseEntity<Ingrediente> actualiza(@RequestBody Ingrediente obj) {
        return ResponseEntity.ok(service.insertaActualizaIngrediente(obj));
    }

    @DeleteMapping("/{id}")
    public ResponseEntity<Void> elimina(@PathVariable int id) {
        service.eliminaIngrediente(id);
        return ResponseEntity.ok().build();
    }
}