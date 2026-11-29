import { HttpClient, HttpParams } from '@angular/common/http';
import { Injectable } from '@angular/core';
import { Observable } from 'rxjs';
import { AppSettings } from '../app.settings';
import { PlatoReporte, PlatoRestaurante } from '../models/plato-restaurante';

const baseUrl = AppSettings.URL_ENDPOINT + '/plato';

@Injectable({
  providedIn: 'root',
})
export class PlatoRestauranteService {

  constructor(private http: HttpClient) {}

  /** POST /url/plato */
  registraPlato(obj: PlatoRestaurante): Observable<PlatoRestaurante> {
    return this.http.post<PlatoRestaurante>(baseUrl, obj);
  }

  /** GET /url/plato/consulta?nombre=&idCategoria=  (idCategoria = -1 => todas) */
  consultaPlato(nombre: string, idCategoria: number): Observable<PlatoRestaurante[]> {
    const params = new HttpParams()
      .set('nombre', nombre)
      .set('idCategoria', idCategoria);
    return this.http.get<PlatoRestaurante[]>(baseUrl + '/consulta', { params });
  }

  /** GET /url/plato/reporte  => [{categoria, cantidad}] */
  reportePlatosPorCategoria(): Observable<PlatoReporte[]> {
    return this.http.get<PlatoReporte[]>(baseUrl + '/reporte');
  }
}
