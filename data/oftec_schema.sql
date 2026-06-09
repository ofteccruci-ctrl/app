-- OF TEC normalized database schema
-- Generated: 2026-06-08T18:54:26Z
PRAGMA foreign_keys = ON;

DROP TABLE IF EXISTS productos;
CREATE TABLE productos (
  id INTEGER PRIMARY KEY AUTOINCREMENT,
  id INTEGER,
  codigo TEXT,
  nombre_producto TEXT,
  activo_sgo TEXT,
  Modelos TEXT,
  descripcion TEXT,
  categorias TEXT,
  linea TEXT,
  edad_min REAL,
  edad_max REAL,
  capacidad REAL,
  altura_caida REAL,
  recorrido REAL,
  alto REAL,
  largo REAL,
  ancho REAL,
  volumen REAL,
  peso REAL,
  requiere_grua TEXT,
  requiere_andamio TEXT,
  requiere_empotrar TEXT,
  requiere_amurar TEXT,
  requiere_plataforma_elevadora TEXT,
  tiempo_instalacion TEXT,
  WEB TEXT,
  REVENTA TEXT,
  REPUESTO TEXT,
  documentacion_total TEXT,
  doc_cad TEXT,
  doc_ficha_tecnica TEXT,
  doc_garantia TEXT,
  doc_instructivo TEXT,
  doc_lista_empaque_pdf TEXT,
  doc_planos TEXT,
  doc_render_glb TEXT,
  doc_listado_buloneria TEXT,
  codigo_producto TEXT,
  descripcion_pdm TEXT,
  en_revision TEXT,
  revisado TEXT,
  validado TEXT,
  web_pdm TEXT,
  DOCS_OBJETIVO REAL,
  DOCS_CON_DATOS REAL,
  DOCS_CUMPLIDOS REAL,
  DOCS_OK REAL,
  DOCS_NC REAL,
  DOCS_PE REAL,
  estado_documental_pdm REAL,
  ranking REAL,
  nombre_ranking TEXT,
  web_ranking TEXT,
  estado_documental_ranking REAL,
  articulos_despachados REAL,
  conteo_postventa REAL,
  tipo_actin TEXT,
  nombre_actin TEXT,
  activo_actin TEXT,
  web_actin TEXT
);
CREATE INDEX IF NOT EXISTS idx_productos_codigo ON productos (codigo);
CREATE INDEX IF NOT EXISTS idx_productos_codigo_producto ON productos (codigo_producto);

DROP TABLE IF EXISTS documentos_producto;
CREATE TABLE documentos_producto (
  id INTEGER PRIMARY KEY AUTOINCREMENT,
  codigo_producto TEXT,
  tipo_producto TEXT,
  descripcion_producto TEXT,
  tipo_documento TEXT,
  estado_documento TEXT,
  revision TEXT,
  fecha_vigencia TEXT,
  en_revision TEXT,
  revisado TEXT,
  validado TEXT,
  web TEXT,
  EST_DOCUMENTAL_ORIGEN REAL,
  OBSERVACIONES TEXT
);
CREATE INDEX IF NOT EXISTS idx_documentos_producto_codigo_producto ON documentos_producto (codigo_producto);

DROP TABLE IF EXISTS registros_tiempo;
CREATE TABLE registros_tiempo (
  id INTEGER PRIMARY KEY AUTOINCREMENT,
  usuario TEXT,
  origen TEXT,
  proyecto TEXT,
  tipo_registro TEXT,
  codigo_producto TEXT,
  nombre_producto_referencia TEXT,
  producto_original TEXT,
  actividad TEXT,
  estado_inicio TEXT,
  fecha_inicio TEXT,
  hora_inicio TEXT,
  tiempo_pausa TEXT,
  observaciones TEXT,
  estado_fin TEXT,
  fecha_fin TEXT,
  hora_fin TEXT,
  DURACI_N TEXT,
  horas_decimales REAL,
  alerta_calidad TEXT
);
CREATE INDEX IF NOT EXISTS idx_registros_tiempo_usuario ON registros_tiempo (usuario);
CREATE INDEX IF NOT EXISTS idx_registros_tiempo_proyecto ON registros_tiempo (proyecto);
CREATE INDEX IF NOT EXISTS idx_registros_tiempo_codigo_producto ON registros_tiempo (codigo_producto);

DROP TABLE IF EXISTS registros_tiempo_semis;
CREATE TABLE registros_tiempo_semis (
  id INTEGER PRIMARY KEY AUTOINCREMENT,
  usuario TEXT,
  referencia_original TEXT,
  codigo_referencia TEXT,
  nombre_referencia TEXT,
  documento TEXT,
  estado TEXT,
  fecha_inicio TEXT,
  hora_inicio TEXT,
  tiempo_pausa TEXT,
  observaciones TEXT,
  fecha_fin TEXT,
  hora_fin TEXT,
  duracion TEXT,
  horas_decimales REAL
);
CREATE INDEX IF NOT EXISTS idx_registros_tiempo_semis_usuario ON registros_tiempo_semis (usuario);
CREATE INDEX IF NOT EXISTS idx_registros_tiempo_semis_codigo_referencia ON registros_tiempo_semis (codigo_referencia);

DROP TABLE IF EXISTS postventas;
CREATE TABLE postventas (
  id INTEGER PRIMARY KEY AUTOINCREMENT,
  ID_PRESUPUESTO INTEGER,
  numero_venta TEXT,
  cliente TEXT,
  numero_postventa INTEGER,
  usuario_abre TEXT,
  fecha_apertura TEXT,
  fecha_cierre TEXT,
  estado TEXT,
  calificacion TEXT,
  fecha_ultima_actividad TEXT,
  pedido_con_instalacion TEXT,
  PROVINCIA TEXT,
  CIUDAD TEXT,
  codigo_producto TEXT,
  nombre_producto_postventa TEXT,
  M3_ARTICULO REAL,
  tipo_falla TEXT,
  garantia TEXT,
  link TEXT
);
CREATE INDEX IF NOT EXISTS idx_postventas_codigo_producto ON postventas (codigo_producto);

DROP TABLE IF EXISTS ranking_producto;
CREATE TABLE ranking_producto (
  id INTEGER PRIMARY KEY AUTOINCREMENT,
  codigo_producto TEXT,
  ranking INTEGER,
  nombre_ranking TEXT,
  En_Revisi_n TEXT,
  Revisado TEXT,
  Validado TEXT,
  web_ranking TEXT,
  estado_documental_ranking REAL,
  articulos_despachados REAL,
  conteo_postventa REAL
);
CREATE INDEX IF NOT EXISTS idx_ranking_producto_codigo_producto ON ranking_producto (codigo_producto);

DROP TABLE IF EXISTS formulas_bom;
CREATE TABLE formulas_bom (
  id INTEGER PRIMARY KEY AUTOINCREMENT,
  codigo_articulo TEXT,
  codigo_insumo TEXT,
  descripcion_insumo TEXT,
  descripcion_adicional TEXT,
  cantidad_neta REAL,
  cantidad_bruta REAL,
  unidad TEXT
);
CREATE INDEX IF NOT EXISTS idx_formulas_bom_codigo_articulo ON formulas_bom (codigo_articulo);
CREATE INDEX IF NOT EXISTS idx_formulas_bom_codigo_insumo ON formulas_bom (codigo_insumo);

DROP TABLE IF EXISTS codificacion_items;
CREATE TABLE codificacion_items (
  id INTEGER PRIMARY KEY AUTOINCREMENT,
  fuente_hoja TEXT,
  familia TEXT,
  codigo_nuevo TEXT,
  codigo_actual TEXT,
  descripcion TEXT,
  descripcion_adicional TEXT,
  codificacion_ok TEXT,
  modelo_3d_ok TEXT,
  base_datos_ok TEXT,
  carga_sistemas_ok TEXT
);
CREATE INDEX IF NOT EXISTS idx_codificacion_items_codigo_nuevo ON codificacion_items (codigo_nuevo);
CREATE INDEX IF NOT EXISTS idx_codificacion_items_codigo_actual ON codificacion_items (codigo_actual);

DROP TABLE IF EXISTS bom_semielaborados;
CREATE TABLE bom_semielaborados (
  id INTEGER PRIMARY KEY AUTOINCREMENT,
  fuente_hoja TEXT,
  codigo_padre TEXT,
  descripcion_padre TEXT,
  codigo_hijo TEXT,
  descripcion_hijo TEXT,
  cantidad TEXT
);
CREATE INDEX IF NOT EXISTS idx_bom_semielaborados_codigo_padre ON bom_semielaborados (codigo_padre);
CREATE INDEX IF NOT EXISTS idx_bom_semielaborados_codigo_hijo ON bom_semielaborados (codigo_hijo);

DROP TABLE IF EXISTS alertas_calidad;
CREATE TABLE alertas_calidad (
  id INTEGER PRIMARY KEY AUTOINCREMENT,
  fuente TEXT,
  tipo_alerta TEXT,
  clave TEXT,
  detalle TEXT
);

DROP VIEW IF EXISTS v_producto_resumen;
CREATE VIEW v_producto_resumen AS
WITH doc AS (
  SELECT codigo_producto,
         COUNT(DISTINCT tipo_documento) AS documentos_controlados,
         SUM(CASE WHEN estado_documento = 'OK' THEN 1 ELSE 0 END) AS documentos_ok
  FROM documentos_producto
  GROUP BY codigo_producto
), pv AS (
  SELECT codigo_producto,
         COUNT(DISTINCT numero_postventa) AS postventas,
         SUM(CASE WHEN estado = 'Abierto' THEN 1 ELSE 0 END) AS postventas_abiertas
  FROM postventas
  GROUP BY codigo_producto
), rt AS (
  SELECT codigo_producto,
         SUM(horas_decimales) AS horas_trabajadas,
         COUNT(*) AS registros_tiempo
  FROM registros_tiempo
  GROUP BY codigo_producto
)
SELECT
  p.codigo_producto,
  COALESCE(p.nombre_producto, p.descripcion_pdm, p.nombre_ranking) AS nombre,
  p.linea,
  p.categorias,
  p.estado_documental_pdm,
  COALESCE(doc.documentos_controlados, 0) AS documentos_controlados,
  COALESCE(doc.documentos_ok, 0) AS documentos_ok,
  COALESCE(pv.postventas, 0) AS postventas,
  COALESCE(pv.postventas_abiertas, 0) AS postventas_abiertas,
  COALESCE(rt.horas_trabajadas, 0) AS horas_trabajadas,
  COALESCE(rt.registros_tiempo, 0) AS registros_tiempo
FROM productos p
LEFT JOIN doc ON doc.codigo_producto = p.codigo_producto
LEFT JOIN pv ON pv.codigo_producto = p.codigo_producto
LEFT JOIN rt ON rt.codigo_producto = p.codigo_producto;
