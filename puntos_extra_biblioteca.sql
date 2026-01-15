-- =========================================
-- BIBLIOTECA - Script de puntos extra (MariaDB)
-- =========================================
-- 1. 5 consultas con uniones o intersecciones y views
-- 2. 5 consultas con OUTER JOIN
-- 3. 5 consultas donde se utilicen 4 ó más tablas
-- 4. 5 consultas con funciones de fecha
-- 5. 2 funciones almacenadas


-- =========================
-- Primer punto: 5 consultas con uniones o intersecciones y views
-- =========================

-- Primera View: Libro + editorial + categoría
CREATE OR REPLACE VIEW vw_libros_detalle AS
SELECT
  l.id_libro,
  l.titulo,
  l.isbn,
  l.idioma,
  l.fecha_publicacion,
  l.numero_paginas,
  l.disponible,
  e.nombre AS editorial,
  c.nombre AS categoria
FROM libros l
JOIN editoriales e ON e.id_editorial = l.id_editorial
JOIN categorias c  ON c.id_categoria  = l.id_categoria;

-- Segunda View: Préstamo + socio + datos de socio
CREATE OR REPLACE VIEW vw_prestamos_socios AS
SELECT
  p.id_prestamo,
  p.estado,
  p.fecha_prestamo,
  p.fecha_prevista_devolucion,
  p.fecha_devolucion,
  p.penalizacion_euros,
  s.id_socio,
  CONCAT(s.nombre, ' ', s.apellidos) AS socio,
  s.email,
  s.telefono
FROM prestamos p
JOIN socios s ON s.id_socio = p.id_socio;

-- =========================================================
-- Q01) Ver Primera View
-- =========================================================
SELECT *
FROM vw_libros_detalle
ORDER BY editorial, titulo;

-- =========================================================
-- Q02) Filtrar usando la Primera View
-- =========================================================
SELECT
  titulo,
  editorial,
  categoria
FROM vw_libros_detalle
WHERE disponible = 1
ORDER BY titulo;

-- =========================================================
-- Q03) Union de elementos "contactables" (personas o editoriales)
-- =========================================================
SELECT
  'SOCIO' AS tipo,
  CONCAT(nombre, ' ', apellidos) AS nombre,
  email
FROM socios

UNION

SELECT
  'EDITORIAL' AS tipo,
  nombre,
  email_contacto
FROM editoriales;

-- =========================================================
-- Q04) Union de categorías y editoriales + su nombre
-- UNION ALL: No elimina duplicados en el caso de que los hubiera
-- =========================================================
SELECT
  'CATEGORIA' AS tipo,
  nombre
FROM categorias

UNION ALL

SELECT
  'EDITORIAL' AS tipo,
  nombre
FROM editoriales;

-- =========================================================
-- Q05) Union de socios y editoriales + su nombre
-- ORDER BY: Ordenado por tipo y nombre
-- =========================================================
SELECT
  'SOCIO' AS tipo,
  nombre
FROM socios

UNION

SELECT
  'EDITORIAL' AS tipo,
  nombre
FROM editoriales
ORDER BY tipo, nombre;


-- =========================
-- Segundo punto: 5 consultas con OUTER JOIN
-- =========================

-- =========================================================
-- Q01) Socios con o sin préstamos (LEFT JOIN)
-- =========================================================
SELECT
  s.id_socio,
  s.nombre,
  s.apellidos,
  p.id_prestamo,
  p.fecha_prestamo,
  p.estado
FROM socios s
LEFT JOIN prestamos p ON p.id_socio = s.id_socio
ORDER BY s.apellidos, s.nombre, p.fecha_prestamo;

-- =========================================================
-- Q02) Solo socios sin préstamos (LEFT JOIN)
-- =========================================================
SELECT
  s.id_socio,
  s.nombre,
  s.apellidos
FROM socios s
LEFT JOIN prestamos p ON p.id_socio = s.id_socio
WHERE p.id_prestamo IS NULL
ORDER BY s.apellidos, s.nombre;

-- =========================================================
-- Q03) Categorías con o sin libros (LEFT JOIN)
-- =========================================================
SELECT 
  c.id_categoria,
  c.nombre AS categoria,
  l.id_libro,
  l.titulo
FROM categorias c
LEFT JOIN libros l ON l.id_categoria  = c.id_categoria
ORDER BY c.nombre, l.titulo;

-- =========================================================
-- Q04) Libros con o sin editorial (RIGHT JOIN)
-- =========================================================
SELECT
  e.id_editorial,
  e.nombre AS editorial,
  l.id_libro,
  l.titulo
FROM editoriales e
RIGHT JOIN libros l ON l.id_editorial = e.id_editorial
ORDER BY l.titulo

-- =========================================================
-- Q05) Libros con o sin categoría (RIGHT JOIN)
-- =========================================================
SELECT
  c.id_categoria,
  c.nombre AS categoria,
  l.id_libro,
  l.titulo
FROM categorias c
RIGHT JOIN libros l ON l.id_categoria = c.id_categoria
ORDER BY l.titulo;


-- =========================
-- Tercer punto: 5 consultas donde se utilicen 5 ó más tablas
-- =========================

-- =========================================================
-- Q01) Préstamo, su socio, el libro y los autores
-- =========================================================
SELECT
  p.id_prestamo,
  CONCAT(s.nombre, ' ', s.apellidos) AS socio,
  l.titulo AS libro,
  GROUP_CONCAT(CONCAT(a.nombre, ' ', a.apellidos) SEPARATOR ', ') AS autor
FROM prestamos p
JOIN socios s           ON s.id_socio     = p.id_socio
JOIN prestamos_libro pl ON pl.id_prestamo = p.id_prestamo
JOIN libros l           ON l.id_libro     = pl.id_libro
JOIN libro_autor la     ON la.id_libro    = l.id_libro
JOIN autores a          ON a.id_autor     = la.id_autor
GROUP BY p.id_prestamo, socio, l.id_libro, l.titulo
ORDER BY p.id_prestamo, l.titulo;

-- =========================================================
-- Q02) Cuántos libros ha pedido cada socio
-- =========================================================
SELECT
  s.id_socio,
  CONCAT(s.nombre, ' ', s.apellidos) AS socio,
  COUNT(pl.id_libro) AS total_libros_prestados
FROM socios s
JOIN prestamos p           ON p.id_socio     = s.id_socio
JOIN prestamos_libro pl    ON pl.id_prestamo = p.id_prestamo
JOIN libros l              ON l.id_libro     = pl.id_libro
GROUP BY s.id_socio, socio
ORDER BY total_libros_prestados DESC, socio;

-- =========================================================
-- Q03) Top autores (aparecen en más préstamos)
-- =========================================================
SELECT
  a.id_autor,
  CONCAT(a.nombre, ' ', a.apellidos) AS autor,
  COUNT(DISTINCT p.id_prestamo) AS prestamos_en_los_que_aparece
FROM autores a
JOIN libro_autor la     ON la.id_autor = a.id_autor 
JOIN libros l           ON l.id_libro = la.id_libro 
JOIN prestamos_libro pl ON pl.id_libro = l.id_libro 
JOIN prestamos p        ON p.id_prestamo = pl.id_prestamo
GROUP BY a.id_autor, autor 
ORDER BY prestamos_en_los_que_aparece DESC, autor;

-- =========================================================
-- Q04) Préstamos con número de libros que incluye cada uno
-- =========================================================
SELECT
  p.id_prestamo,
  CONCAT(s.nombre, ' ', s.apellidos) AS socio,
  p.fecha_prestamo,
  COUNT(pl.id_libro) AS num_libros
FROM prestamos p
JOIN socios s           ON s.id_socio = p.id_socio
JOIN prestamos_libro pl ON pl.id_prestamo = p.id_prestamo 
JOIN libros l           ON l.id_libro = pl.id_libro
GROUP BY p.id_prestamo, socio, p.fecha_prestamo
ORDER BY num_libros DESC, p.fecha_prestamo;

-- =========================================================
-- Q05) Socios y las veces que ha pedido libros de una determinada categoría
-- =========================================================
SELECT
  s.id_socio,
  CONCAT(s.nombre, ' ', s.apellidos) AS socio,
  c.nombre AS categoria,
  COUNT(pl.id_libro) AS libros_de_esa_categoria
FROM socios s
JOIN prestamos p           ON p.id_socio     = s.id_socio
JOIN prestamos_libro pl    ON pl.id_prestamo = p.id_prestamo
JOIN libros l              ON l.id_libro     = pl.id_libro
JOIN categorias c          ON c.id_categoria = l.id_categoria
GROUP BY s.id_socio, socio, c.id_categoria, c.nombre
ORDER BY socio, libros_de_esa_categoria DESC, categoria;


-- =========================
-- Cuarto punto: 5 con funciones de fecha
-- =========================

-- =========================================================
-- Q01) Préstamos activos con días de retraso
-- =========================================================
SELECT
  p.id_prestamo,
  CONCAT(s.nombre, ' ', s.apellidos) AS socio,
  p.fecha_prevista_devolucion,
  DATEDIFF(CURDATE(), p.fecha_prevista_devolucion) AS dias_retraso
FROM prestamos p
JOIN socios s ON s.id_socio = p.id_socio
WHERE p.fecha_devolucion IS NULL
AND p.fecha_prevista_devolucion < CURDATE()
ORDER BY dias_retraso DESC;
	
-- =========================================================
-- Q02) Préstamos realizados en el año actual
-- =========================================================
SELECT 
  p.id_prestamo,
  CONCAT(s.nombre, ' ', s.apellidos) AS socio,
  p.fecha_prestamo
FROM prestamos p
JOIN socios s ON s.id_socio = p.id_socio 
WHERE YEAR(p.fecha_prestamo) = YEAR(CURDATE())
ORDER BY p.fecha_prestamo DESC;

-- =========================================================
-- Q03) Número de préstamos por año
-- =========================================================
SELECT 
  YEAR(p.fecha_prestamo) AS anio,
  COUNT(p.id_prestamo) AS total_prestamos
FROM prestamos p
GROUP BY YEAR(p.fecha_prestamo)
ORDER BY anio;

-- =========================================================
-- Q04) Préstamos realizados en los últimos 30 días
-- =========================================================
SELECT
  p.id_prestamo,
  CONCAT(s.nombre, ' ', s.apellidos) AS socio,
  p.fecha_prestamo
FROM prestamos p
JOIN socios s ON s.id_socio = p.id_socio 
WHERE p.fecha_prestamo >= DATE_SUB(CURDATE(), INTERVAL 30 DAY)
ORDER BY p.fecha_prestamo DESC;

-- =========================================================
-- Q05) Meses y sus préstamos
-- =========================================================
SELECT
  YEAR(p.fecha_prestamo) AS anio,
  MONTH(p.fecha_prestamo) AS mes,
  COUNT(p.id_prestamo) AS total_prestamos
FROM prestamos p
GROUP BY
  anio,
  mes
 ORDER BY total_prestamos DESC, anio, mes;


-- =========================
-- Quinto punto: 2 funciones almacenadas
-- =========================

-- =========================================================
-- F01) Libros prestados actualmente por un socio
-- =========================================================
DELIMITER |

CREATE OR REPLACE FUNCTION fn_libros_prestados_socio(p_id_socio INT)
RETURNS INT
BEGIN
  DECLARE v_existe INT DEFAULT 0;
  DECLARE v_total  INT DEFAULT 0;

  -- Comprobación previa: ¿existe el socio?
  SELECT COUNT(*)
  INTO v_existe
  FROM socios
  WHERE id_socio = p_id_socio;

  IF v_existe = 0 THEN
    RETURN -1;
  END IF;

  -- Consulta: préstamos abiertos del socio + libros asociados
  SELECT COUNT(*)
  INTO v_total
  FROM prestamos p
  JOIN prestamos_libro pl ON pl.id_prestamo = p.id_prestamo
  WHERE p.id_socio = p_id_socio
  AND p.fecha_devolucion IS NULL;

  RETURN v_total;
END;

DELIMITER ;

SELECT fn_libros_prestados_socio(1) AS libros_actuales;

-- =========================================================
-- F02) Autores de un libro
-- =========================================================
DELIMITER |

CREATE OR REPLACE FUNCTION fn_autores_de_libro(p_id_libro INT)
RETURNS VARCHAR (1000)
BEGIN
  DECLARE v_existe INT DEFAULT 0;
  DECLARE v_autores VARCHAR(1000);

  -- Comprobación previa: ¿existe el libro?
  SELECT COUNT(*)
  INTO v_existe
  FROM libros
  WHERE id_libro = p_id_libro;
  
  IF v_existe = 0 THEN
    RETURN NULL;
  END IF;
  
  -- Consulta principal: autores del libro
  SELECT GROUP_CONCAT(CONCAT(a.nombre, ' ', a.apellidos) SEPARATOR ', ')
  INTO v_autores 
  FROM libro_autor la 
  JOIN autores a ON a.id_autor = la.id_autor 
  WHERE la.id_libro = p_id_libro;
  
  RETURN v_autores;
END;

DELIMITER ;

SELECT fn_autores_de_libro(3) AS autores;