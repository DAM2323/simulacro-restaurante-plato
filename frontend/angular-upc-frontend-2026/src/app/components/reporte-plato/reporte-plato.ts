import { CommonModule, isPlatformBrowser } from '@angular/common';
import { Component, OnInit, PLATFORM_ID, inject, signal } from '@angular/core';
import { MatCardModule } from '@angular/material/card';
import { MatToolbarModule } from '@angular/material/toolbar';
import { ChartConfiguration, ChartOptions } from 'chart.js';
import { BaseChartDirective } from 'ng2-charts';
import Swal from 'sweetalert2';

import { MenuComponent } from '../../menu/menu.component';
import { PlatoRestauranteService } from '../../services/plato-restaurante-service';

@Component({
  selector: 'app-reporte-plato',
  standalone: true,
  imports: [CommonModule, MatToolbarModule, MatCardModule, BaseChartDirective, MenuComponent],
  templateUrl: './reporte-plato.html',
  styleUrl: './reporte-plato.css',
})
export class ReportePlato implements OnInit {

  private platoService = inject(PlatoRestauranteService);
  private platformId = inject(PLATFORM_ID);

  hasData = signal(false);

  // GRAFICO DE BARRAS: cantidad de platos por categoria
  barData: ChartConfiguration<'bar'>['data'] = {
    labels: [],
    datasets: [{
      data: [],
      label: 'Platos por categoría',
      backgroundColor: 'rgba(54, 162, 235, 0.7)',
      borderColor: 'rgba(54, 162, 235, 1)',
      borderWidth: 1,
    }],
  };

  barOptions: ChartOptions<'bar'> = {
    responsive: true,
    maintainAspectRatio: false,
    plugins: {
      legend: { position: 'top', labels: { font: { size: 13 } } },
      title: { display: true, text: 'Cantidad de platos por categoría', font: { size: 16, weight: 'bold' } },
    },
    scales: {
      y: { beginAtZero: true, ticks: { stepSize: 1 } },
    },
  };

  ngOnInit(): void {
    // Los datos se piden solo en el navegador (en el prerender del build no hay backend)
    if (!isPlatformBrowser(this.platformId)) return;
    this.platoService.reportePlatosPorCategoria().subscribe({
      next: (data) => {
        // Se asigna un objeto nuevo para que ng2-charts redibuje el grafico
        this.barData = {
          labels: data.map((d) => d.categoria),
          datasets: [{ ...this.barData.datasets[0], data: data.map((d) => d.cantidad) }],
        };
        this.hasData.set(data.length > 0);
      },
      error: () => Swal.fire('Error', 'No se pudo cargar el reporte de platos.', 'error'),
    });
  }
}
