# 🍽️ Sistema de Restaurante – Backend (Grupo 06)

Backend del sistema de restaurante desarrollado como proyecto académico con una arquitectura cliente-servidor.

* **Backend:** Java + Spring Boot (entregado terminado por el docente)
* **Frontend:** Angular (lo desarrolla cada alumno)
* **Base de datos:** MySQL
* **Pruebas de API:** Postman

## 📋 Descripción

El docente entrega el backend terminado (API REST). Cada alumno desarrolla en **Angular** el módulo de **una tabla** (listar, registrar, editar y eliminar), consumiendo los endpoints de este documento y cargando los combos (selectores) de los campos foráneos con los endpoints de `/api/util`.

Los endpoints de estas tablas **no usan token**: no hace falta hacer login ni enviar el header `Authorization`.

## 🛠️ Tecnologías utilizadas

### Backend

* Java 25
* Spring Boot 4.1.1
* Spring Data JPA
* Spring Security (los endpoints de este documento están abiertos con `permitAll`)
* Maven (incluye `mvnw`)
* MySQL

### Frontend (a cargo de los alumnos)

* Angular
* TypeScript
* HTML5 y CSS3

### Herramientas

* Postman
* Git

## ▶️ Ejecución del backend

1. Crear la base de datos ejecutando el script `SQL_Grupo06_Sistema_Restaurante.sql` en MySQL. Crea la base `grupo06_sistema_restaurante` con datos de ejemplo.
2. Revisar `src/main/resources/application.properties` y ajustar el usuario y la contraseña de MySQL a tu máquina (por defecto `root` / `mysql`).
3. Levantar el backend:

```bash
./mvnw spring-boot:run
```

En Windows: `mvnw.cmd spring-boot:run`.

El servidor estará disponible en:

```
http://localhost:8091
```

El backend acepta peticiones del frontend solo desde `http://localhost:4200` (CORS). Levanta Angular con `ng serve` en ese puerto.

## 👥 Asignación de tablas

| N° | Código | Alumno | Tabla asignada | Ruta base |
| -- | ------ | ------ | -------------- | --------- |
| 1 | N04024348 | Chuquisengo Gomez Aldighieri Farid | `Mesa` | `/url/mesa` |
| 2 | N01026940 | Galindo Rivadeneyra Freddy Mauricio | `Mesero` | `/url/mesero` |
| 3 | N01002352 | Porras Aliano Juan David | `Plato` | `/url/plato` |
| 4 | N04434539 | Rondinel Mendivel Fiorella Naomi | `Ingrediente` | `/url/ingrediente` |
| 5 | N03900209 | Sanchez Montalvo Angelo Jeferson | `Reserva` | `/url/reserva` |

Cada alumno trabaja **solo su tabla**, pero puede ver el resto de secciones para entender cómo se relacionan.

## 📌 Reglas generales para consumir la API

**URL base:** `http://localhost:8091`

> ⚠️ Las rutas de las tablas empiezan con **`/url/`** (no `/api/`). Los combos sí usan `/api/util`.

### Operaciones de cada tabla

Las cinco tablas tienen exactamente los mismos endpoints. Reemplaza `{ruta}` por la ruta base de tu tabla (por ejemplo `mesa`).

| Operación | Método | Endpoint | Cuerpo | Respuesta |
| --------- | ------ | -------- | ------ | --------- |
| Listar | `GET` | `/url/{ruta}` | — | `200` y lista de registros |
| **Registrar** | `POST` | `/url/{ruta}` | JSON **sin** el id | `200` y el registro creado (con su id) |
| Actualizar | `PUT` | `/url/{ruta}` | JSON **con** el id | `200` y el registro actualizado |
| Eliminar | `DELETE` | `/url/{ruta}/{id}` | — | `200` sin contenido |

> ⚠️ En este grupo **no existe** el endpoint «obtener por id» (`GET /url/{ruta}/{id}`). Para mostrar un registro al editar, usa los datos de la lista (`GET /url/{ruta}`).

### Cómo enviar los campos foráneos

Los campos foráneos se envían como **objeto con solo su id**, no como número suelto:

```json
"usuario": { "idUsuario": 1 },
"estadoMesa": { "idDataCatalogo": 1 }
```

* Si la clave foránea apunta a un **usuario**, el id se llama `idUsuario`.
* Si apunta a un **catálogo** (estado, categoría, unidad de medida), el id se llama `idDataCatalogo`.
* Si apunta a una **mesa**, el id se llama `idMesa`.

### Formatos de datos

| Tipo | Formato | Ejemplo |
| ---- | ------- | ------- |
| Fecha y hora | `yyyy-MM-dd'T'HH:mm:ss` | `"2026-12-01T20:00:00"` |
| Decimal | número JSON con punto | `35.00` |
| Entero | número JSON | `4` |
| Estado | texto; `"1"` = activo | `"1"` |

### Puntos importantes

* En el **PUT** el id debe ir dentro del JSON (no en la URL). Si lo omites, el backend crea un registro nuevo en lugar de actualizar.
* En el **POST** no envíes el id: lo genera la base de datos.
* Siempre envía el header `Content-Type: application/json` en `POST` y `PUT`.
* Si un campo obligatorio de la base de datos (`NOT NULL`) llega vacío, el backend responde con error `500`.
* Los valores por defecto de la base de datos **no se aplican** si omites el campo: envía siempre los campos que quieras guardar (`capacidad`, `ubicacion`, `turno`, `estado`, `stockMinimo`, etc.).
* Solo `Mesero` y `Plato` tienen campo `estado`. `Mesa`, `Ingrediente` y `Reserva` no lo tienen.

## 🔗 Endpoints para cargar los combos (campos foráneos)

Todos son `GET`, no necesitan token y se cargan **al abrir el formulario**.

| Endpoint | Qué devuelve | Valor del combo | Texto a mostrar |
| -------- | ------------ | --------------- | --------------- |
| `/api/util/listaUsuarios` | Usuarios | `idUsuario` | `nombreCompleto` |
| `/api/util/listaMesas` | Mesas | `idMesa` | `numeroMesa` |
| `/api/util/listaEstadoMesa` | Catálogo: estado de mesa | `idDataCatalogo` | `descripcion` |
| `/api/util/listaCategoriaPlato` | Catálogo: categoría de plato | `idDataCatalogo` | `descripcion` |
| `/api/util/listaUnidadDeMedida` | Catálogo: unidad de medida | `idDataCatalogo` | `descripcion` |
| `/api/util/listaEstadoReserva` | Catálogo: estado de reserva | `idDataCatalogo` | `descripcion` |

> `listaUsuarios` devuelve **todos** los usuarios (sin filtrar por rol).
> `/api/util/listaEstadoPedido` y `/api/util/listaMetodoPago` también existen, pero ninguno de los cinco registros los usa.
> ⚠️ En la base de datos no hay un catálogo propio de «Estado de reserva»: `listaEstadoReserva` devuelve el mismo catálogo que el estado de mesa (`1` Disponible, `2` Ocupada, `3` Reservada), y los datos de ejemplo de `Reserva` usan esos ids.

Ejemplo de respuesta de un combo de catálogo (`/api/util/listaEstadoMesa`):

```json
[
  { "idDataCatalogo": 1, "descripcion": "Disponible", "estado": "1", "catalogo": { "idCatalogo": 1, "descripcion": "Estado Mesa", "estado": "1" } },
  { "idDataCatalogo": 2, "descripcion": "Ocupada", "estado": "1", "catalogo": { "idCatalogo": 1, "descripcion": "Estado Mesa", "estado": "1" } }
]
```

Ejemplo de respuesta de un combo de usuarios (`/api/util/listaUsuarios`):

```json
[
  { "idUsuario": 1, "nombreCompleto": "…", "dni": "…", "correo": "…" }
]
```

### Ejemplo en Angular

```typescript
// util.service.ts
import { HttpClient } from '@angular/common/http';
import { Injectable } from '@angular/core';

@Injectable({ providedIn: 'root' })
export class UtilService {
  private api = 'http://localhost:8091/api/util';
  constructor(private http: HttpClient) {}

  listaEstadoMesa() { return this.http.get<any[]>(`${this.api}/listaEstadoMesa`); }
  listaUsuarios()   { return this.http.get<any[]>(`${this.api}/listaUsuarios`); }
}
```

```html
<!-- el valor del combo es el objeto con su id -->
<select [(ngModel)]="mesa.estadoMesa" name="estadoMesa">
  <option *ngFor="let e of estados" [ngValue]="{ idDataCatalogo: e.idDataCatalogo }">{{ e.descripcion }}</option>
</select>
```

---

## 1️⃣ Alumno 1 – `Mesa`

**Alumno:** Chuquisengo Gomez Aldighieri Farid (N04024348)
**Ruta base:** `/url/mesa`

### Campos

| Campo | Tipo | Obligatorio | Detalle |
| ----- | ---- | ----------- | ------- |
| `idMesa` | número | — | Lo genera la base de datos |
| `estadoMesa` | objeto | ✅ | Clave foránea a catálogo (Disponible, Ocupada, Reservada) |
| `numeroMesa` | texto | ✅ | Hasta 10 caracteres, por ejemplo `"MESA-06"` |
| `capacidad` | número | No | Entero. Envíalo siempre (la BD usa 4 por defecto) |
| `ubicacion` | texto | No | Hasta 50 caracteres, por ejemplo `"Terraza"` |

### Combos que debe cargar

| Campo foráneo | Endpoint | Valor | Texto |
| ------------- | -------- | ----- | ----- |
| `estadoMesa` | `GET /api/util/listaEstadoMesa` | `idDataCatalogo` | `descripcion` |

### Registrar – `POST /url/mesa`

```json
{
  "estadoMesa": { "idDataCatalogo": 1 },
  "numeroMesa": "MESA-06",
  "capacidad": 4,
  "ubicacion": "Terraza"
}
```

### Actualizar – `PUT /url/mesa`

Mismo JSON, agregando `"idMesa": 1` como primer campo.

---

## 2️⃣ Alumno 2 – `Mesero`

**Alumno:** Galindo Rivadeneyra Freddy Mauricio (N01026940)
**Ruta base:** `/url/mesero`

### Campos

| Campo | Tipo | Obligatorio | Detalle |
| ----- | ---- | ----------- | ------- |
| `idMesero` | número | — | Lo genera la base de datos |
| `usuario` | objeto | ✅ | Clave foránea a usuario |
| `codigoMesero` | texto | ✅ | Hasta 20 caracteres, por ejemplo `"MES-006"` |
| `turno` | texto | No | Hasta 20 caracteres: `"Mañana"`, `"Tarde"` o `"Noche"`. Envíalo siempre |
| `estado` | texto | No | `"1"` = activo |

### Combos que debe cargar

| Campo foráneo | Endpoint | Valor | Texto |
| ------------- | -------- | ----- | ----- |
| `usuario` | `GET /api/util/listaUsuarios` | `idUsuario` | `nombreCompleto` |

> `turno` es un texto libre (no tiene combo en la API). Puedes llenar el selector del turno con las tres opciones fijas.

### Registrar – `POST /url/mesero`

```json
{
  "usuario": { "idUsuario": 1 },
  "codigoMesero": "MES-006",
  "turno": "Tarde",
  "estado": "1"
}
```

### Actualizar – `PUT /url/mesero`

Mismo JSON, agregando `"idMesero": 1` como primer campo.

---

## 3️⃣ Alumno 3 – `Plato`

**Alumno:** Porras Aliano Juan David (N01002352)
**Ruta base:** `/url/plato`

### Campos

| Campo | Tipo | Obligatorio | Detalle |
| ----- | ---- | ----------- | ------- |
| `idPlato` | número | — | Lo genera la base de datos |
| `categoria` | objeto | ✅ | Clave foránea a catálogo (Entradas, Platos de Fondo, Bebidas) |
| `codigo` | texto | ✅ | Hasta 20 caracteres, por ejemplo `"PLT-03"` |
| `nombre` | texto | ✅ | Hasta 100 caracteres |
| `precio` | decimal | ✅ | Máximo `99999999.99` |
| `estado` | texto | No | `"1"` = activo |

### Combos que debe cargar

| Campo foráneo | Endpoint | Valor | Texto |
| ------------- | -------- | ----- | ----- |
| `categoria` | `GET /api/util/listaCategoriaPlato` | `idDataCatalogo` | `descripcion` |

### Registrar – `POST /url/plato`

```json
{
  "categoria": { "idDataCatalogo": 5 },
  "codigo": "PLT-03",
  "nombre": "Ají de Gallina",
  "precio": 35.00,
  "estado": "1"
}
```

### Actualizar – `PUT /url/plato`

Mismo JSON, agregando `"idPlato": 1` como primer campo.

---

## 4️⃣ Alumno 4 – `Ingrediente`

**Alumno:** Rondinel Mendivel Fiorella Naomi (N04434539)
**Ruta base:** `/url/ingrediente`

### Campos

| Campo | Tipo | Obligatorio | Detalle |
| ----- | ---- | ----------- | ------- |
| `idIngrediente` | número | — | Lo genera la base de datos |
| `unidadMedida` | objeto | ✅ | Clave foránea a catálogo (und, kg, g, L, ml) |
| `nombre` | texto | ✅ | Hasta 100 caracteres |
| `stockActual` | decimal | ✅ | Por ejemplo `25.50` |
| `stockMinimo` | decimal | ✅ | Por ejemplo `5.00` |

### Combos que debe cargar

| Campo foráneo | Endpoint | Valor | Texto |
| ------------- | -------- | ----- | ----- |
| `unidadMedida` | `GET /api/util/listaUnidadDeMedida` | `idDataCatalogo` | `descripcion` |

### Registrar – `POST /url/ingrediente`

```json
{
  "unidadMedida": { "idDataCatalogo": 16 },
  "nombre": "Cebolla Roja",
  "stockActual": 25.50,
  "stockMinimo": 5.00
}
```

### Actualizar – `PUT /url/ingrediente`

Mismo JSON, agregando `"idIngrediente": 1` como primer campo.

---

## 5️⃣ Alumno 5 – `Reserva`

**Alumno:** Sanchez Montalvo Angelo Jeferson (N03900209)
**Ruta base:** `/url/reserva`

### Campos

| Campo | Tipo | Obligatorio | Detalle |
| ----- | ---- | ----------- | ------- |
| `idReserva` | número | — | Lo genera la base de datos |
| `usuario` | objeto | ✅ | Clave foránea a usuario (quien reserva) |
| `mesa` | objeto | ✅ | Clave foránea a mesa |
| `estadoReserva` | objeto | ✅ | Clave foránea a catálogo (1 Disponible, 2 Ocupada, 3 Reservada) |
| `fechaReserva` | fecha y hora | ✅ | `yyyy-MM-dd'T'HH:mm:ss` |
| `numeroPersonas` | número | ✅ | Entero |

### Combos que debe cargar

| Campo foráneo | Endpoint | Valor | Texto |
| ------------- | -------- | ----- | ----- |
| `usuario` | `GET /api/util/listaUsuarios` | `idUsuario` | `nombreCompleto` |
| `mesa` | `GET /api/util/listaMesas` | `idMesa` | `numeroMesa` |
| `estadoReserva` | `GET /api/util/listaEstadoReserva` | `idDataCatalogo` | `descripcion` |

### Registrar – `POST /url/reserva`

```json
{
  "usuario": { "idUsuario": 1 },
  "mesa": { "idMesa": 1 },
  "estadoReserva": { "idDataCatalogo": 3 },
  "fechaReserva": "2026-12-01T20:00:00",
  "numeroPersonas": 4
}
```

### Actualizar – `PUT /url/reserva`

Mismo JSON, agregando `"idReserva": 1` como primer campo.

---

## 🧪 Pruebas con Postman

El proyecto incluye la colección **`Grupo06_Sistema_Restaurante.postman_collection.json`**.

1. En Postman: **Import** y selecciona el archivo.
2. La colección ya trae la variable `baseUrl` con el valor `http://localhost:8091`. Cámbiala si tu backend usa otro puerto.
3. Con el backend levantado, abre la carpeta de **tu alumno**. Cada carpeta contiene, en este orden:
   * **Combos:** los `GET` de `/api/util` que llenan tus selectores. Guardan automáticamente el primer id de cada lista para usarlo en el registro.
   * **1. Registrar** (`POST`): crea un registro con esos ids y guarda el id creado.
4. Para correr toda una carpeta de una vez: clic derecho sobre ella, **Run folder**.

Cada petición incluye pruebas automáticas (pestaña **Tests**) que verifican el código de respuesta esperado (`200`) y que la lista de cada combo no esté vacía.

> Cada vez que ejecutas **Registrar** se crea un registro nuevo en la base. Para repetir la prueba sin acumular datos, bórralo con `DELETE /url/{ruta}/{id}` o vuelve a ejecutar el script SQL.

### 📎 IDs de referencia (datos de ejemplo del script)

| Dato | Ids |
| ---- | --- |
| Usuarios, Mesas, Meseros, Platos, Ingredientes, Reservas | `1` a `5` en cada tabla |
| Estado de mesa (y de reserva) | `1` Disponible, `2` Ocupada, `3` Reservada |
| Categoría de plato | `4` Entradas, `5` Platos de Fondo, `6` Bebidas |
| Unidad de medida | `15` Unidad (und), `16` Kilogramo (kg), `17` Gramo (g), `18` Litro (L), `19` Mililitro (ml) |

Estos ids sirven para probar rápido, pero en Angular **siempre carga los combos desde `/api/util`**; no escribas ids fijos en el código.

## ❗ Errores comunes

| Síntoma | Causa probable |
| ------- | -------------- |
| `401` | Estás llamando a una ruta que no es de este documento, o con la ruta mal escrita (recuerda `/url/` para las tablas y `/api/util` para los combos). |
| `404` o `405` al pedir un solo registro | En este grupo no existe `GET /url/{ruta}/{id}`; usa la lista. |
| Error de CORS en el navegador | Angular no está corriendo en `http://localhost:4200`. |
| `500` al registrar | Falta un campo obligatorio, o enviaste un campo foráneo como número suelto en vez de objeto `{ "idXxx": n }`. |
| El PUT crea un registro nuevo | Falta el id dentro del JSON. |
| `fechaReserva` rechazada | Debe ir como `yyyy-MM-dd'T'HH:mm:ss` y es obligatoria. |
| `500` al eliminar una mesa, usuario u otro dato | Está en uso por otro registro (por ejemplo, una mesa con reservas). |

## 📄 Licencia

Proyecto desarrollado con fines académicos.
