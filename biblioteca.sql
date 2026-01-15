-- =========================================
-- BIBLIOTECA - Script de creación (MariaDB)
-- =========================================

-- =========================
-- Tabla: editoriales
-- =========================
CREATE TABLE IF NOT EXISTS editoriales (
  id_editorial int UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  nombre VARCHAR(150) NOT NULL,
  activa BOOLEAN NOT NULL DEFAULT TRUE,
  ciudad VARCHAR(100) NOT NULL,
  pais VARCHAR(100) NOT NULL,
  web VARCHAR(255) NULL,
  email_contacto VARCHAR(150) NOT NULL,
  fecha_fundacion DATE NULL,

  CONSTRAINT uq_editoriales_nombre UNIQUE (nombre),
  CONSTRAINT uq_editoriales_email UNIQUE (email_contacto)
) ENGINE=InnoDB;

-- =========================
-- Tabla: categorias (con relación reflexiva)
-- =========================
CREATE TABLE IF NOT EXISTS categorias (
  id_categoria int UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  nombre VARCHAR(120) NOT NULL,
  descripcion TEXT NULL,
  activa BOOLEAN NOT NULL DEFAULT TRUE,
  prioridad INT NOT NULL DEFAULT 0,
  fecha_creacion DATE NOT NULL DEFAULT CURRENT_DATE,
  codigo VARCHAR(20) NULL,
  color VARCHAR(20) NULL,
  id_categoria_padre INT UNSIGNED NULL,

  CONSTRAINT uq_categorias_nombre UNIQUE (nombre),
  CONSTRAINT fk_categorias_padre
    FOREIGN KEY (id_categoria_padre) REFERENCES categorias(id_categoria)
    ON UPDATE CASCADE
    ON DELETE SET NULL
) ENGINE=InnoDB;

-- =========================
-- Tabla: socios
-- =========================
CREATE TABLE IF NOT EXISTS socios (
  id_socio int UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  nombre VARCHAR(80) NOT NULL,
  apellidos VARCHAR(120) NOT NULL,
  email VARCHAR(150) NOT NULL,
  dni VARCHAR(12) NOT NULL,
  activo BOOLEAN NOT NULL DEFAULT TRUE,
  telefono VARCHAR(20) NULL,
  fecha_alta DATE NOT NULL DEFAULT CURRENT_DATE,

  CONSTRAINT uq_socios_email UNIQUE (email),
  CONSTRAINT uq_socios_dni UNIQUE (dni)
) ENGINE=InnoDB;

-- =========================
-- Tabla: autores
-- =========================
CREATE TABLE IF NOT EXISTS autores (
  id_autor INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  nombre VARCHAR(80) NOT NULL,
  apellidos VARCHAR(120) NOT NULL,
  seudonimo VARCHAR(120) NULL,
  nacionalidad VARCHAR(80) NULL,
  fecha_nacimiento DATE NULL,
  activo BOOLEAN NOT NULL DEFAULT TRUE,
  biografia TEXT NULL
) ENGINE=InnoDB;

-- =========================
-- Tabla: libros
-- =========================
CREATE TABLE IF NOT EXISTS libros (
  id_libro INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  titulo VARCHAR(200) NOT NULL,
  sinopsis TEXT NULL,
  fecha_publicacion DATE NULL,
  idioma ENUM('ES', 'EN', 'FR', 'DE', 'IT', 'PT', 'OTRO') NOT NULL DEFAULT 'ES',
  numero_paginas INT NOT NULL DEFAULT 0,
  isbn VARCHAR(20) NOT NULL,
  disponible BOOLEAN NOT NULL DEFAULT TRUE,
  id_editorial int UNSIGNED NOT NULL,
  id_categoria INT UNSIGNED NOT NULL,

  CONSTRAINT uq_libros_isbn UNIQUE (isbn),
  CONSTRAINT fk_libros_editoriales
    FOREIGN KEY (id_editorial) REFERENCES editoriales(id_editorial)
    ON UPDATE CASCADE
    ON DELETE RESTRICT,
  CONSTRAINT fk_libros_categorias
    FOREIGN KEY (id_categoria) REFERENCES categorias(id_categoria)
    ON UPDATE CASCADE
    ON DELETE RESTRICT
) ENGINE=InnoDB;

-- =========================
-- Tabla: prestamos
-- =========================
CREATE TABLE IF NOT EXISTS prestamos (
  id_prestamo INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  estado ENUM('ABIERTO', 'DEVUELTO', 'ATRASADO') NOT NULL DEFAULT 'ABIERTO',
  fecha_prestamo DATE NOT NULL DEFAULT CURRENT_DATE,
  fecha_prevista_devolucion DATE NOT NULL,
  fecha_devolucion DATE NULL,
  penalizacion_euros DECIMAL(8,2) NOT NULL DEFAULT 0.00,
  observaciones TEXT NULL,
  origen VARCHAR(50) NOT NULL DEFAULT 'MOSTRADOR',
  id_socio INT UNSIGNED NOT NULL,

  CONSTRAINT fk_prestamos_socios
    FOREIGN KEY (id_socio) REFERENCES socios(id_socio)
    ON UPDATE CASCADE
    ON DELETE RESTRICT
) ENGINE=InnoDB;

-- =========================
-- Tabla intermedia: libro_autor (N:M)
-- =========================
CREATE TABLE IF NOT EXISTS libro_autor (
  id_libro INT UNSIGNED NOT NULL,
  id_autor INT UNSIGNED NOT NULL,

  PRIMARY KEY (id_libro, id_autor),

  CONSTRAINT fk_libroautor_libros
    FOREIGN KEY (id_libro) REFERENCES libros(id_libro)
    ON UPDATE CASCADE
    ON DELETE CASCADE,
  CONSTRAINT fk_libroautor_autores
    FOREIGN KEY (id_autor) REFERENCES autores(id_autor)
    ON UPDATE CASCADE
    ON DELETE CASCADE
) ENGINE=InnoDB;

-- =========================
-- Tabla intermedia: prestamos_libro (N:M)
-- =========================
CREATE TABLE IF NOT EXISTS prestamos_libro (
  id_prestamo INT UNSIGNED NOT NULL,
  id_libro INT UNSIGNED NOT NULL,

  PRIMARY KEY (id_prestamo, id_libro),

  CONSTRAINT fk_prestamoslibro_prestamos
    FOREIGN KEY (id_prestamo) REFERENCES prestamos(id_prestamo)
    ON UPDATE CASCADE
    ON DELETE CASCADE,
  CONSTRAINT fk_prestamoslibro_libros
    FOREIGN KEY (id_libro) REFERENCES libros(id_libro)
    ON UPDATE CASCADE
    ON DELETE RESTRICT
) ENGINE=InnoDB;
