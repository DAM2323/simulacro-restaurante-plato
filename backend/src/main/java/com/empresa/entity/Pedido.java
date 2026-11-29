package com.empresa.entity;

import jakarta.persistence.*;
import lombok.*;
import java.math.BigDecimal;
import java.time.LocalDateTime;

@Data
@NoArgsConstructor
@AllArgsConstructor
@Entity
@Table(name = "pedido")
public class Pedido {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "idPedido")
    private Integer idPedido;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "idMesa", nullable = false)
    private Mesa mesa;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "idMesero", nullable = false)
    private Mesero mesero;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "idEstadoPedido", nullable = false)
    private DataCatalogo estadoPedido;

    @Column(name = "fechaHora")
    private LocalDateTime fechaHora;

    @Column(name = "total", precision = 10, scale = 2)
    private BigDecimal total;
}
