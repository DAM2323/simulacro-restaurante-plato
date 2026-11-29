import { CommonModule, isPlatformBrowser } from '@angular/common';
import { Component, OnInit, PLATFORM_ID, inject, signal } from '@angular/core';
import { FormControl, FormGroup, ReactiveFormsModule, Validators } from '@angular/forms';
import { MatButtonModule } from '@angular/material/button';
import { MatFormFieldModule } from '@angular/material/form-field';
import { MatIconModule } from '@angular/material/icon';
import { MatInputModule } from '@angular/material/input';
import { MatSelectModule } from '@angular/material/select';
import { MatToolbarModule } from '@angular/material/toolbar';
import { firstValueFrom } from 'rxjs';
import Swal from 'sweetalert2';

import { MenuComponent } from '../../menu/menu.component';
import { CategoriaPlato, PlatoRestaurante } from '../../models/plato-restaurante';
import { PlatoRestauranteService } from '../../services/plato-restaurante-service';
import { UtilService } from '../../services/util-service';

interface PlatoFormControls {
  codigo: FormControl<string>;
  nombre: FormControl<string>;
  precio: FormControl<number | null>;
  categoria: FormControl<number | null>;
}

@Component({
  selector: 'app-registrar-plato',
  standalone: true,
  imports: [
    CommonModule, ReactiveFormsModule, MatFormFieldModule, MatInputModule, MatSelectModule,
    MatButtonModule, MatIconModule, MatToolbarModule, MenuComponent,
  ],
  templateUrl: './registrar-plato.html',
  styleUrl: './registrar-plato.css',
})
export class RegistrarPlato implements OnInit {

  private platoService = inject(PlatoRestauranteService);
  private utilService = inject(UtilService);
  private platformId = inject(PLATFORM_ID);

  lstCategorias = signal<CategoriaPlato[]>([]);
  enviando = signal(false);

  forms = new FormGroup<PlatoFormControls>({
    codigo: new FormControl('', {
      nonNullable: true,
      validators: [Validators.required, Validators.maxLength(20), Validators.pattern(/^[A-Za-z0-9-]+$/)],
    }),
    nombre: new FormControl('', {
      nonNullable: true,
      validators: [Validators.required, Validators.minLength(3), Validators.maxLength(100)],
    }),
    precio: new FormControl<number | null>(null, {
      validators: [Validators.required, Validators.min(0.01), Validators.max(99999999.99),
                   Validators.pattern(/^\d+(\.\d{1,2})?$/)],
    }),
    categoria: new FormControl<number | null>(null, { validators: [Validators.required] }),
  });

  ngOnInit(): void {
    // El combo se carga solo en el navegador (en el prerender del build no hay backend)
    if (!isPlatformBrowser(this.platformId)) return;
    this.utilService.listaCategoriaPlato().subscribe({
      next: (r) => this.lstCategorias.set(r),
      error: () => Swal.fire('Error', 'No se pudo cargar el combo de categorías.', 'error'),
    });
  }

  getError(nombre: keyof PlatoFormControls): string {
    const ctrl = this.forms.controls[nombre];
    if (!ctrl.errors || !ctrl.touched) return '';
    if (ctrl.hasError('required')) return 'Este campo es obligatorio';
    if (ctrl.hasError('minlength')) return `Mínimo ${ctrl.errors['minlength'].requiredLength} caracteres`;
    if (ctrl.hasError('maxlength')) return `Máximo ${ctrl.errors['maxlength'].requiredLength} caracteres`;
    if (ctrl.hasError('min')) return `El valor mínimo es ${ctrl.errors['min'].min}`;
    if (ctrl.hasError('max')) return `El valor máximo es ${ctrl.errors['max'].max}`;
    if (ctrl.hasError('pattern')) {
      return nombre === 'precio'
        ? 'Use un número con hasta 2 decimales (ej. 25.50)'
        : 'Solo letras, números y guion (ej. PLT-03)';
    }
    return '';
  }

  async registrar(): Promise<void> {
    if (this.forms.invalid || this.enviando()) {
      this.forms.markAllAsTouched();
      return;
    }
    const raw = this.forms.getRawValue();
    const obj: PlatoRestaurante = {
      categoria: { idDataCatalogo: raw.categoria as number },
      codigo: raw.codigo.trim().toUpperCase(),
      nombre: raw.nombre.trim(),
      precio: raw.precio as number,
      estado: '1',
    };

    this.enviando.set(true);
    try {
      const resp = await firstValueFrom(this.platoService.registraPlato(obj));
      await Swal.fire({
        title: 'UPC : Mensajes',
        text: `Plato registrado correctamente (código interno ${resp.idPlato}).`,
        icon: 'success',
      });
      this.limpiar();
    } catch (e: any) {
      await Swal.fire('Error', e?.error?.message ?? 'Ocurrió un error al registrar el plato.', 'error');
    } finally {
      this.enviando.set(false);
    }
  }

  limpiar(): void {
    this.forms.reset({ codigo: '', nombre: '', precio: null, categoria: null });
  }
}
