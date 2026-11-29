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
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;

import com.empresa.dto.PlatoReporteDto;
import com.empresa.entity.Plato;
import com.empresa.service.PlatoService;

import com.empresa.util.AppSettings;

import lombok.RequiredArgsConstructor;

@RestController
@RequestMapping("/url/plato")
@CrossOrigin(AppSettings.URL_CROSS_ORIGIN)
@RequiredArgsConstructor
public class PlatoController {


    private final PlatoService service;

    @GetMapping
    public ResponseEntity<List<Plato>> lista() {
        return ResponseEntity.ok(service.listaPlato());
    }

    // GET /url/plato/consulta?nombre=&idCategoria=   (idCategoria = -1 => todas)
    @GetMapping("/consulta")
    public ResponseEntity<List<Plato>> consulta(
            @RequestParam(name = "nombre", defaultValue = "") String nombre,
            @RequestParam(name = "idCategoria", defaultValue = "-1") int idCategoria) {
        return ResponseEntity.ok(service.consultaPorNombreYCategoria(nombre, idCategoria));
    }

    // GET /url/plato/reporte   => [{categoria, cantidad}]
    @GetMapping("/reporte")
    public ResponseEntity<List<PlatoReporteDto>> reporte() {
        return ResponseEntity.ok(service.reportePlatosPorCategoria());
    }

    @PostMapping
    public ResponseEntity<Plato> registra(@RequestBody Plato obj) {
        return ResponseEntity.ok(service.insertaActualizaPlato(obj));
    }

    @PutMapping
    public ResponseEntity<Plato> actualiza(@RequestBody Plato obj) {
        return ResponseEntity.ok(service.insertaActualizaPlato(obj));
    }

    @DeleteMapping("/{id}")
    public ResponseEntity<Void> elimina(@PathVariable int id) {
        service.eliminaPlato(id);
        return ResponseEntity.ok().build();
    }
}