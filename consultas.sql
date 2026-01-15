USE biblioteca_db;

-- =========================================================
-- Q01) Listado de libros con editorial y categoría (3 tablas)
-- Requisitos: 3 tablas + ORDER BY
-- =========================================================
SELECT
  l.id_libro,
  l.titulo,
  e.nombre AS editorial,
  c.nombre AS categoria,
  l.isbn,
  l.disponible
FROM libros l
JOIN editoriales e ON e.id_editorial = l.id_editorial
JOIN categorias  c ON c.id_categoria  = l.id_categoria
ORDER BY e.nombre, c.nombre, l.titulo;

-- JOIN une tablas relacionadas por FK (id_editorial, id_categoria).
-- ORDER BY ordena para que sea legible.

-- =========================================================
-- Q02) Libros y sus autores (N:M) (3 tablas)
-- Requisitos: 3 tablas + función de cadena (CONCAT) + ORDER BY
-- =========================================================
SELECT
  l.titulo,
  CONCAT(a.nombre, ' ', a.apellidos) AS autor
FROM libros l
JOIN libro_autor la ON la.id_libro = l.id_libro
JOIN autores a      ON a.id_autor  = la.id_autor
ORDER BY l.titulo, autor;

-- las relaciones N:M se consultan pasando por la tabla puente.

-- =========================================================
-- Q03) Préstamos con socio y nº de libros por préstamo (4 tablas)
-- Requisitos: 4 tablas + agregada COUNT + GROUP BY + ORDER BY
-- =========================================================
SELECT
  p.id_prestamo,
  CONCAT(s.nombre, ' ', s.apellidos) AS socio,
  p.estado,
  p.fecha_prestamo,
  COUNT(pl.id_libro) AS num_libros,
  l.titulo AS libro
FROM prestamos p
JOIN socios s           ON s.id_socio     = p.id_socio
JOIN prestamos_libro pl ON pl.id_prestamo = p.id_prestamo
JOIN libros l           ON l.id_libro     = pl.id_libro
GROUP BY p.id_prestamo, socio, p.estado, p.fecha_prestamo, libro
ORDER BY p.fecha_prestamo DESC;

-- COUNT cuenta filas por préstamo; GROUP BY agrupa por préstamo.

-- =========================================================
-- Q04) Categorías con número de libros (2 tablas)
-- Requisitos: 2 tablas + agregada COUNT + ORDER BY
-- =========================================================
SELECT
  c.nombre AS categoria,
  COUNT(l.id_libro) AS total_libros
FROM categorias c
LEFT JOIN libros l ON l.id_categoria = c.id_categoria
GROUP BY c.id_categoria, c.nombre
ORDER BY total_libros DESC, categoria;

-- LEFT JOIN permite que salgan categorías sin libros (0 libros).

-- =========================================================
-- Q05) Socios y su última fecha de préstamo (2 tablas)
-- Requisitos: agregada CONCAT + MAX + ORDER BY
-- =========================================================
SELECT
  s.id_socio,
  CONCAT(s.nombre, ' ', s.apellidos) AS socio,
  MAX(p.fecha_prestamo) AS ultima_fecha_prestamo
FROM socios s
JOIN prestamos p ON p.id_socio = s.id_socio
GROUP BY s.id_socio, socio
ORDER BY ultima_fecha_prestamo DESC;

-- =========================================================
-- Q06) Socios con penalización total acumulada (2 tablas)
-- Requisitos: agregada SUM + GROUP BY + ORDER BY
-- =========================================================
SELECT
  CONCAT(s.nombre, ' ', s.apellidos) AS socio,
  SUM(p.penalizacion_euros) AS penalizacion_total
FROM socios s
LEFT JOIN prestamos p ON p.id_socio = s.id_socio
GROUP BY s.id_socio, socio
ORDER BY penalizacion_total DESC, socio;

-- =========================================================
-- Q07) Libros nunca prestados (subconsulta) + su editorial y categoría
-- Requisitos: 3 tablas + subconsulta + ORDER BY
-- =========================================================
SELECT
  l.id_libro,
  l.titulo,
  e.nombre AS editorial,
  c.nombre AS categoria,
  l.isbn
FROM libros l
JOIN editoriales e ON e.id_editorial = l.id_editorial
JOIN categorias  c ON c.id_categoria  = l.id_categoria
WHERE l.id_libro NOT IN (
  SELECT DISTINCT pl.id_libro
  FROM prestamos_libro pl
)
ORDER BY c.nombre, e.nombre, l.titulo;

-- =========================================================
-- Q08) Mostrar los préstamos con penalización mínima (2 tablas)
-- Requisitos: MIN + subconsulta + ORDER BY
-- =========================================================
SELECT
  p.id_prestamo,
  CONCAT(s.nombre, ' ', s.apellidos) AS socio,
  p.penalizacion_euros
FROM prestamos p
JOIN socios s ON s.id_socio = p.id_socio
WHERE p.penalizacion_euros = (
  SELECT MIN(penalizacion_euros)
  FROM prestamos
)
ORDER BY p.id_prestamo;

-- =========================================================
-- Q09) Socios con algún préstamo vencido (subconsulta EXISTS)
-- Requisitos: subconsulta + función de fecha (CURRENT_DATE) + 2 tablas
-- =========================================================
SELECT
  s.id_socio,
  CONCAT(s.nombre, ' ', s.apellidos) AS socio,
  p.fecha_prevista_devolucion,
  p.estado 
FROM socios s
JOIN prestamos p ON p.id_socio = s.id_socio
WHERE EXISTS (
  SELECT 1
  FROM prestamos p
  WHERE p.id_socio = s.id_socio
    AND p.estado = 'ABIERTO'
    AND p.fecha_prevista_devolucion < CURRENT_DATE
)
ORDER BY socio;

-- EXISTS es “hay al menos un préstamo que cumpla esto”.

-- =========================================================
-- Q10) Préstamos abiertos con días de retraso (2 tablas)
-- Requisitos: función de fecha DATEDIFF + ORDER BY
-- =========================================================
SELECT
  p.id_prestamo,
  CONCAT(s.nombre, ' ', s.apellidos) AS socio,
  p.fecha_prevista_devolucion,
  DATEDIFF(CURRENT_DATE, p.fecha_prevista_devolucion) AS dias_retraso
FROM prestamos p
JOIN socios s ON s.id_socio = p.id_socio
WHERE p.estado = 'ABIERTO'
  AND p.fecha_prevista_devolucion < CURRENT_DATE
ORDER BY dias_retraso DESC;

-- =========================================================
-- Q11) Mostrar cada categoría y, si tiene, el nombre de su categoría padre.
-- Requisitos: consulta de relación reflexiva + ORDER BY
-- =========================================================
SELECT
  hija.nombre AS categoria,
  padre.nombre AS categoria_padre
FROM categorias hija
LEFT JOIN categorias padre ON padre.id_categoria = hija.id_categoria_padre
ORDER BY categoria_padre, categoria;

-- “self-join” = la tabla se une consigo misma.

-- =========================================================
-- Q12) Editoriales con libros por encima de la media de páginas (2 tablas)
-- Requisitos: subconsulta + agregada AVG + 2 tablas + ORDER BY
-- =========================================================
SELECT
  e.nombre AS editorial,
  l.titulo,
  l.numero_paginas
FROM libros l
JOIN editoriales e ON e.id_editorial = l.id_editorial
WHERE l.numero_paginas > (
  SELECT AVG(numero_paginas) FROM libros
)
ORDER BY l.numero_paginas DESC;

-- =========================================================
-- Q13) Préstamos con penalización superior a la media (subconsulta)
-- Requisitos: subconsulta + agregada AVG + 2 tablas + ORDER BY
-- =========================================================
SELECT
  p.id_prestamo,
  CONCAT(s.nombre, ' ', s.apellidos) AS socio,
  p.penalizacion_euros
FROM prestamos p
JOIN socios s ON s.id_socio = p.id_socio
WHERE p.penalizacion_euros > (
  SELECT AVG(penalizacion_euros) FROM prestamos
)
ORDER BY p.penalizacion_euros DESC;

-- =========================================================
-- Q14) Detalle de líneas de préstamo (5 tablas)
-- Requisitos: 4+ tablas + función de cadena (UPPER) + ORDER BY
-- =========================================================
SELECT
  p.id_prestamo,
  CONCAT(s.nombre, ' ', s.apellidos) AS socio,
  UPPER(l.titulo) AS titulo,
  e.nombre AS editorial,
  c.nombre AS categoria,
  p.fecha_prestamo
FROM prestamos p
JOIN socios s           ON s.id_socio     = p.id_socio
JOIN prestamos_libro pl ON pl.id_prestamo = p.id_prestamo
JOIN libros l           ON l.id_libro     = pl.id_libro
JOIN editoriales e      ON e.id_editorial = l.id_editorial
JOIN categorias c       ON c.id_categoria = l.id_categoria
ORDER BY p.id_prestamo, titulo;

-- Libro en el préstamo, socio, editorial y categoría

-- =========================================================
-- Q15) Ver préstamos y socios y el año del préstamo
-- Requisitos: 2 tablas + función YEAR
SELECT
  p.id_prestamo,
  CONCAT(s.nombre, ' ', s.apellidos) AS socio,
  p.fecha_prestamo,
  YEAR(p.fecha_prestamo) AS anio_prestamo
FROM prestamos p
JOIN socios s ON s.id_socio = p.id_socio
ORDER BY anio_prestamo DESC, p.fecha_prestamo DESC;

