-- =========================================
-- PARCHE v2 - Biblioteca (MariaDB)
-- 1) Añadir 2 campos obligatorios a una tabla
-- 2) Eliminar un campo de otra tabla
-- 3) Cambiar un campo de texto a número
-- 4) Hacer obligatorio un campo que era NULL
-- =========================================

-- 1) AÑADIR 2 NUEVOS CAMPOS OBLIGATORIOS A UNA TABLA
--    -> Tabla: socios
--    -> Nuevos campos: direccion y codigo_postal (NOT NULL)
-- =================================================
ALTER TABLE socios
  ADD COLUMN direccion VARCHAR(200) NOT NULL DEFAULT 'SIN ESPECIFICAR',
  ADD COLUMN codigo_postal VARCHAR(10) NOT NULL DEFAULT '00000';

SELECT * FROM socios;

-- =================================================
-- 2) ELIMINAR UN CAMPO DE OTRA TABLA
--    -> Tabla: editoriales
--    -> Campo a eliminar: web
-- =================================================
ALTER TABLE editoriales
  DROP COLUMN web;

SELECT * FROM editoriales;

-- =================================================
-- 3) UN CAMPO CADENA DE TEXTO PASA A SER NÚMERO
--    -> Tabla: socios
--    -> Campo: telefono (VARCHAR -> BIGINT)
--    1. limpiar caracteres comunes antes (espacios, guiones, '+'),
--    2. convertir los vacíos a NULL, y luego cambiar el tipo.
-- =================================================

-- Limpieza básica (evita errores por caracteres no numéricos)
UPDATE socios
SET telefono = REPLACE(REPLACE(REPLACE(telefono, ' ', ''), '-', ''), '+', '')
WHERE telefono IS NOT NULL;

-- Si tras limpiar queda vacío, lo ponemos en NULL
UPDATE socios
SET telefono = NULL
WHERE telefono = '';

-- Cambio de tipo (seguirá permitiendo NULL)
ALTER TABLE socios
  MODIFY telefono BIGINT UNSIGNED NULL;

SELECT * FROM socios;

-- =================================================
-- 4) HACER OBLIGATORIO UN CAMPO QUE NO LO ERA
--    -> Tabla: autores
--    -> Campo: nacionalidad (antes NULL, ahora NOT NULL)
--    rellenar NULL/ vacío antes de poner NOT NULL
-- =================================================

UPDATE autores
SET nacionalidad = 'Desconocida'
WHERE nacionalidad IS NULL OR TRIM(nacionalidad) = '';

ALTER TABLE autores
  MODIFY nacionalidad VARCHAR(80) NOT NULL;

SELECT * FROM autores;