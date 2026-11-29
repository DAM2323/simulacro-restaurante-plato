import { CommonModule, isPlatformBrowser } from '@angular/common';
import { AfterViewInit, Component, OnInit, PLATFORM_ID, ViewChild, inject, signal } from '@angular/core';
import { FormControl, FormGroup, ReactiveFormsModule } from '@angular/forms';
import { MatButtonModule } from '@angular/material/button';
import { MatFormFieldModule } from '@angular/material/form-field';
import { MatIconModule } from '@angular/material/icon';
import { MatInputModule } from '@angular/material/input';
import { MatPaginator, MatPaginatorModule } from '@angular/material/paginator';
import { MatProgressBarModule } from '@angular/material/progress-bar';
import { MatSelectModule } from '@angular/material/select';
import { MatSort, MatSortModule } from '@angular/material/sort';
import { MatTableDataSource, MatTableModule } from '@angular/material/table';
import { MatToolbarModule } from '@angular/material/toolbar';
import { finalize } from 'rxjs';
import Swal from 'sweetalert2';

import { MenuComponent } from '../../menu/menu.component';
import { CategoriaPlato, PlatoRestaurante } from '../../models/plato-restaurante';
import { PlatoRestauranteService } from '../../services/plato-restaurante-service';
import { UtilService } from '../../services/util-service';

interface ConsultaFormControls {
  nombre: FormControl<string>;
  categoria: FormControl<number>;
}

@Component({
  selector: 'app-consulta-plato',
  standalone: true,
  imports: [
    CommonModule, ReactiveFormsModule, MatTableModule, MatIconModule, MatFormFieldModule,
    MatInputModule, MatSelectModule, MatToolbarModule, MatButtonModule, MatPaginatorModule,
    MatSortModule, MatProgressBarModule, MenuComponent,
  ],
  templateUrl: './consulta-plato.html',
  styleUrl: './consulta-plato.css',
})
export class ConsultaPlato implements OnInit, AfterViewInit {

  private platoService = inject(PlatoRestauranteService);
  private utilService = inject(UtilService);
  private platformId = inject(PLATFORM_ID);

  forms = new FormGroup<ConsultaFormControls>({
    nombre: new FormControl('', { nonNullable: true }),
    categoria: new FormControl(-1, { nonNullable: true }),   // -1 = [Todos]
  });

  cargando = signal(false);
  lstCategorias = signal<CategoriaPlato[]>([]);

  dataSource = new MatTableDataSource<PlatoRestaurante>([]);
  displayedColumns = ['idPlato', 'codigo', 'nombre', 'categoria', 'precio', 'estado'];

  @ViewChild(MatPaginator) paginator!: MatPaginator;
  @ViewChild(MatSort) sort!: MatSort;

  ngOnInit(): void {
    // Ordenar por campos anidados / numericos
    this.dataSource.sortingDataAccessor = (p: PlatoRestaurante, columna: string) => {
      switch (columna) {
        case 'categoria': return p.categoria?.descripcion?.toLowerCase() ?? '';
        case 'codigo':
        case 'nombre':    return (p[columna] ?? '').toLowerCase();
        case 'precio':    return Number(p.precio);
        case 'estado':    return p.estado ?? '';
        default:          return p.idPlato ?? 0;
      }
    };

    // Los datos se piden solo en el navegador (en el prerender del build no hay backend)
    if (!isPlatformBrowser(this.platformId)) return;
    this.utilService.listaCategoriaPlato().subscribe({
      next: (r) => this.lstCategorias.set(r),
      error: () => Swal.fire('Error', 'No se pudo cargar el combo de categorías.', 'error'),
    });
    this.buscar();   // carga inicial: todos los platos
  }

  ngAfterViewInit(): void {
    this.dataSource.paginator = this.paginator;
    this.dataSource.sort = this.sort;
  }

  filtrar(): void {
    this.buscar();
  }

  limpiar(): void {
    this.forms.reset({ nombre: '', categoria: -1 });
    this.buscar();
  }

  private buscar(): void {
    const { nombre, categoria } = this.forms.getRawValue();
    this.cargando.set(true);
    this.platoService.consultaPlato(nombre.trim(), categoria)
      .pipe(finalize(() => this.cargando.set(false)))
      .subscribe({
        next: (r) => {
          this.dataSource.data = r;
          this.paginator?.firstPage();
        },
        error: () => Swal.fire('Error', 'No se pudo consultar los platos.', 'error'),
      });
  }
}
