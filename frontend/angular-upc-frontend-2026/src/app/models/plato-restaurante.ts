/** Item del combo de categorias (GET /api/util/listaCategoriaPlato) */
export interface CategoriaPlato {
  idDataCatalogo: number;
  descripcion: string;
}

/** Entidad Plato del backend (/url/plato) */
export interface PlatoRestaurante {
  idPlato?: number;
  categoria: { idDataCatalogo: number; descripcion?: string };
  codigo: string;
  nombre: string;
  precio: number;
  estado?: string;
}

/** Fila del reporte (GET /url/plato/reporte) */
export interface PlatoReporte {
  categoria: string;
  cantidad: number;
}
