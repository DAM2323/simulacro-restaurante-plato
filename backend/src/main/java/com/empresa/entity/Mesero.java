package com.empresa.entity;

import com.fasterxml.jackson.annotation.JsonIgnoreProperties;

import jakarta.persistence.*;
import lombok.*;

@Data
@NoArgsConstructor
@AllArgsConstructor
@Entity
@Table(name = "mesero")
public class Mesero {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "idMesero")
    private Integer idMesero;

    // "password" se ignora para no exponer el hash en las respuestas JSON
    @JsonIgnoreProperties({ "hibernateLazyInitializer", "handler", "password" })
    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "idUsuario", nullable = false)
    private Usuario usuario;

    @Column(name = "codigoMesero", nullable = false, length = 20)
    private String codigoMesero;

    @Column(name = "turno", length = 20)
    private String turno;

    @Column(name = "estado", length = 45)
    private String estado;
}
