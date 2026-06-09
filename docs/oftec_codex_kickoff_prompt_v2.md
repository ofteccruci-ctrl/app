# Prompt inicial para Codex - Plataforma OF TEC / PDM

Quiero construir una app web interna para reemplazar el trabajo operativo en Excel por una interfaz interactiva en Chrome.

## Regla principal para Codex

La informacion historica ya esta normalizada. No empieces desde cero ni inventes datos.

La base historica principal es:

`/workspace/output/oftec_base_normalizada.sqlite`

Tambien existe una version revisable por negocio:

`/workspace/output/oftec_base_normalizada.xlsx`

El desarrollo debe usar la SQLite como fuente historica inicial. El Excel normalizado sirve para validar con usuarios no tecnicos.

## Archivos que deben estar en el repo o carpeta de trabajo

Copiar estos archivos a una carpeta `data/` del proyecto:

- `oftec_base_normalizada.sqlite`
- `oftec_schema.sql`
- `oftec_base_normalizada.xlsx`
- `oftec_auditoria_modelo_datos.docx`
- `oftec_handoff_codex.docx`
- `oftec_mvp_backlog.docx`

La app debe leer inicialmente desde:

`data/oftec_base_normalizada.sqlite`

## Que representa la base historica

La SQLite contiene datos historicos ya extraidos de tres fuentes Excel:

- Base de proyectos y reportes: tiempos, postventas, productos SGO y ranking.
- R03.08 OF TEC PDM: documentacion PDM, trazabilidad documental y time tracker.
- Maestro Productos: semielaborados, codificacion, formulas y BOM.

La base no es una maqueta. Tiene datos reales ya normalizados.

## Inventario de tablas historicas

Estas son las tablas cargadas en `oftec_base_normalizada.sqlite`:

| Tabla | Filas | Uso |
| --- | ---: | --- |
| `productos` | 2.313 | Maestro consolidado de productos desde SGO, PDM, ranking y ACTIN WEB. |
| `documentos_producto` | 17.424 | Trazabilidad PDM: producto, documento, estado, revision y vigencia. |
| `registros_tiempo` | 4.009 | Historico principal de toma de tiempos del area tecnica. |
| `registros_tiempo_semis` | 269 | Tiempos especificos asociados a semielaborados/documentos. |
| `postventas` | 4.288 | Historico de reclamos/postventas por producto. |
| `ranking_producto` | 999 | Ranking, web, estado documental, despachos y conteo postventa. |
| `formulas_bom` | 29.005 | Formulas/BOM: articulo, insumo, descripcion y cantidades. |
| `codificacion_items` | 1.593 | Codificacion interna por familia y estado de carga/modelo/base. |
| `bom_semielaborados` | 2.209 | Relaciones padre/hijo de semielaborados, tubos, piezas y vinculaciones. |
| `alertas_calidad` | 677 | Alertas detectadas en la auditoria historica. |
| `catalog_usuarios` | 5 | Catalogo inicial de usuarios. |
| `catalog_proyectos` | 15 | Catalogo inicial de proyectos. |
| `catalog_actividades` | 30 | Catalogo inicial de actividades. |
| `catalog_documentos` | 23 | Catalogo inicial de documentos. |
| `catalog_estados_documento` | 7 | Estados PDM detectados. |
| `control_modelo` | 14 | Control de tablas, filas, columnas y claves. |

Tambien existe una vista:

| Vista | Uso |
| --- | --- |
| `v_producto_resumen` | Resumen por producto con documentacion, postventas y horas trabajadas. |

## Claves principales

- `codigo_producto`: clave principal para cruzar productos, documentos PDM, postventas, ranking y tiempos.
- `codigo_articulo`: clave de articulo en formulas/BOM.
- `codigo_insumo`: clave de insumo en formulas/BOM.
- `codigo_nuevo` y `codigo_actual`: claves de codificacion interna.
- `codigo_padre` y `codigo_hijo`: claves de relaciones BOM/semielaborados.
- `usuario`, `proyecto`, `actividad`: dimensiones principales de tiempo.

## Importante sobre datos historicos

No modificar ni corregir automaticamente datos historicos dudosos.

Los problemas detectados ya estan en `alertas_calidad`:

- 401 postventas sin codigo de producto.
- 259 registros de tiempo sin usuario o proyecto.
- 17 registros de tiempo con duracion mayor a 12 horas.

La app debe mostrar esas alertas y permitir revisarlas. No debe ocultarlas.

## Objetivo del MVP

Construir una app web para consultar y gestionar:

- productos
- proyectos
- registros de tiempo
- documentacion PDM
- postventas
- semielaborados
- codificacion interna
- BOM/formulas
- alertas de calidad de datos

## Stack sugerido

- Frontend: React + TypeScript.
- Backend: Next.js API routes o Node/Express.
- Base inicial: SQLite usando `data/oftec_base_normalizada.sqlite`.
- Futuro: PostgreSQL si hay multiusuario real.

## Pantallas P0

1. Dashboard general.
2. Detalle de producto.
3. Registros de tiempo filtrables.
4. Cronometro basico.
5. Alertas de calidad.

## Pantalla: Dashboard general

Debe mostrar:

- cantidad de productos
- horas totales historicas
- productos con mas horas
- proyectos con mas horas
- postventas abiertas
- documentos OK/NC/PE
- alertas de calidad pendientes

Fuente sugerida:

- `v_producto_resumen`
- `registros_tiempo`
- `documentos_producto`
- `postventas`
- `alertas_calidad`

## Pantalla: Detalle de producto

Al seleccionar un producto por `codigo_producto`, mostrar tabs:

1. Resumen
   - nombre
   - linea/categoria
   - estado documental
   - horas trabajadas
   - postventas
   - documentos controlados

2. Tiempos
   - registros de `registros_tiempo`
   - filtros por fecha, usuario, proyecto y actividad

3. PDM
   - registros de `documentos_producto`
   - documento, estado, revision, vigencia

4. Postventas
   - registros de `postventas`
   - fecha, estado, tipo de falla, garantia, link

5. BOM / Formulas
   - `formulas_bom`
   - `bom_semielaborados`

## Pantalla: Registros de tiempo

Debe permitir filtrar por:

- fecha inicio
- mes
- anio
- usuario
- proyecto
- producto
- actividad
- tipo de registro

Tabla fuente:

- `registros_tiempo`

## Pantalla: Cronometro

Debe permitir crear registros nuevos.

Campos minimos:

- usuario
- proyecto
- producto opcional
- actividad
- inicio
- pausa
- fin
- observaciones

Regla: los nuevos registros deben guardarse en la base de la app. No escribir directamente sobre Excel.

## Endpoints iniciales sugeridos

- `GET /api/productos`
- `GET /api/productos/:codigo`
- `GET /api/productos/:codigo/tiempos`
- `GET /api/productos/:codigo/documentos`
- `GET /api/productos/:codigo/postventas`
- `GET /api/tiempos`
- `GET /api/documentos`
- `GET /api/postventas`
- `GET /api/alertas`
- `POST /api/tiempos`

## Primeras tareas para Codex

1. Crear estructura del proyecto.
2. Copiar los archivos de datos a `data/`.
3. Crear conexion SQLite.
4. Crear capa de consultas para cada tabla principal.
5. Crear endpoints API.
6. Construir dashboard general.
7. Construir detalle de producto.
8. Construir tabla de tiempos.
9. Construir vista de alertas.
10. Crear cronometro basico.
11. Agregar tests de consultas principales.

## Consultas de validacion que Codex debe probar

Codex debe validar que la base historica esta disponible ejecutando consultas equivalentes a:

```sql
SELECT COUNT(*) FROM productos;
SELECT COUNT(*) FROM documentos_producto;
SELECT COUNT(*) FROM registros_tiempo;
SELECT COUNT(*) FROM postventas;
SELECT COUNT(*) FROM alertas_calidad;
SELECT * FROM v_producto_resumen LIMIT 10;
```

Resultados esperados aproximados:

- productos: 2.313
- documentos_producto: 17.424
- registros_tiempo: 4.009
- postventas: 4.288
- alertas_calidad: 677

## Criterios de aceptacion inicial

- La app levanta localmente.
- Puede leer `data/oftec_base_normalizada.sqlite`.
- Muestra productos reales desde la base historica.
- Un producto muestra documentos PDM, postventas y tiempos vinculados.
- Las alertas de calidad son visibles.
- Se puede crear un registro nuevo de tiempo desde el cronometro.
- La app no depende del Excel original para funcionar.
