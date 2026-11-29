package com.empresa.entity;

import com.fasterxml.jackson.annotation.JsonIgnoreProperties;

import jakarta.persistence.*;
import lombok.*;

@Data
@NoArgsConstructor
@AllArgsConstructor
@Entity
@Table(name = "mesa")
public class Mesa {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "idMesa")
    private Integer idMesa;

    @JsonIgnoreProperties({ "hibernateLazyInitializer", "handler" })
    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "idEstadoMesa", nullable = false)
    private DataCatalogo estadoMesa;

    @Column(name = "numeroMesa", nullable = false, length = 10)
    private String numeroMesa;

    @Column(name = "capacidad")
    private Integer capacidad;

    @Column(name = "ubicacion", length = 50)
    private String ubicacion;
}
