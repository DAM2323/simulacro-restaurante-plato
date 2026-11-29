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

import com.empresa.entity.Mesero;
import com.empresa.service.MeseroService;

import com.empresa.util.AppSettings;

import lombok.RequiredArgsConstructor;

@RestController
@RequestMapping("/url/mesero")
@CrossOrigin(AppSettings.URL_CROSS_ORIGIN)
@RequiredArgsConstructor
public class MeseroController {

    private final  MeseroService service;

    @GetMapping
    public ResponseEntity<List<Mesero>> lista() {
        return ResponseEntity.ok(service.listaMesero());
    }

    @PostMapping
    public ResponseEntity<Mesero> registra(@RequestBody Mesero obj) {
        return ResponseEntity.ok(service.insertaActualizaMesero(obj));
    }

    @PutMapping
    public ResponseEntity<Mesero> actualiza(@RequestBody Mesero obj) {
        return ResponseEntity.ok(service.insertaActualizaMesero(obj));
    }

    @DeleteMapping("/{id}")
    public ResponseEntity<Void> elimina(@PathVariable int id) {
        service.eliminaMesero(id);
        return ResponseEntity.ok().build();
    }
}