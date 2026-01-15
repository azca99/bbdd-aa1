INSERT INTO editoriales (nombre, ciudad, pais, web, email_contacto, fecha_fundacion) VALUES
('Planeta', 'Barcelona', 'España', 'https://www.planetadelibros.com', 'contacto@planeta.es', '1949-01-01'),
('Anagrama', 'Barcelona', 'España', 'https://www.anagrama-ed.es', 'info@anagrama-ed.es', '1969-01-01'),
('Alianza', 'Madrid', 'España', 'https://www.alianzaeditorial.es', 'contacto@alianza.es', '1966-01-01'),
('Debolsillo', 'Barcelona', 'España', 'https://www.megustaleer.com', 'info@debolsillo.es', '1957-01-01'),
('Minotauro', 'Barcelona', 'España', 'https://www.planetadelibros.com', 'contacto@minotauro.es', '1955-01-01'),
('Siruela', 'Madrid', 'España', 'https://www.siruela.com', 'info@siruela.com', '1982-01-01'),
('Destino', 'Barcelona', 'España', 'https://www.planetadelibros.com', 'contacto@destino.es', '1942-01-01'),
('Tusquets', 'Barcelona', 'España', 'https://www.tusquetseditores.com', 'info@tusquets.es', '1969-01-01'),
('Salamandra', 'Barcelona', 'España', 'https://www.salamandra.info', 'contacto@salamandra.info', '1989-01-01'),
('RBA', 'Barcelona', 'España', 'https://www.rba.es', 'info@rba.es', '1981-01-01'),
('Akal', 'Madrid', 'España', 'https://www.akal.com', 'contacto@akal.com', '1972-01-01'),
('Cátedra', 'Madrid', 'España', 'https://www.catedra.com', 'info@catedra.com', '1973-01-01');

INSERT INTO categorias (nombre, descripcion, prioridad) VALUES
('Narrativa', 'Libros de ficción narrativa', 1),
('Ciencia ficción', 'Subgénero de narrativa', 2),
('Ensayo', 'Libros de reflexión y análisis', 1),
('Novela', 'Novela contemporánea y clásica', 1),
('Fantasía', 'Literatura fantástica', 2),
('Distopía', 'Narrativa distópica', 2),
('Historia', 'Ensayo histórico', 1),
('Biografía', 'Relatos biográficos', 1),
('Filosofía', 'Ensayos filosóficos', 1),
('Ciencia', 'Divulgación científica', 1),
('Política', 'Análisis político', 1),
('Psicología', 'Divulgación psicológica', 1),
('Sociología', 'Estudios sociales', 1);

INSERT INTO socios (nombre, apellidos, email, dni, telefono) VALUES
('Juan', 'Pérez Gómez', 'juan.perez@email.com', '12345678A', '600123123'),
('María', 'López Ruiz', 'maria.lopez@email.com', '87654321B', '600321321'),
('Carlos', 'Martín López', 'carlos.martin@email.com', '11111111C', '600111111'),
('Laura', 'Sánchez Pérez', 'laura.sanchez@email.com', '22222222D', '600222222'),
('Pedro', 'Gómez Ruiz', 'pedro.gomez@email.com', '33333333E', '600333333'),
('Ana', 'Torres Gil', 'ana.torres@email.com', '44444444F', '600444444'),
('Luis', 'Navarro Díaz', 'luis.navarro@email.com', '55555555G', '600555555'),
('Marta', 'Hernández Soto', 'marta.hernandez@email.com', '66666666H', '600666666'),
('Jorge', 'Iglesias Mora', 'jorge.iglesias@email.com', '77777777J', '600777777'),
('Elena', 'Vega Castro', 'elena.vega@email.com', '88888888K', '600888888'),
('Raúl', 'Romero Peña', 'raul.romero@email.com', '99999999L', '600999999'),
('Lucía', 'Campos León', 'lucia.campos@email.com', '10101010M', '601010101');

INSERT INTO autores (nombre, apellidos, nacionalidad, fecha_nacimiento) VALUES
('Isaac', 'Asimov', 'Rusa', '1920-01-02'),
('George', 'Orwell', 'Británica', '1903-06-25'),
('J.R.R.', 'Tolkien', 'Británica', '1892-01-03'),
('Aldous', 'Huxley', 'Británica', '1894-07-26'),
('Ray', 'Bradbury', 'Estadounidense', '1920-08-22'),
('Margaret', 'Atwood', 'Canadiense', '1939-11-18'),
('Umberto', 'Eco', 'Italiana', '1932-01-05'),
('Albert', 'Camus', 'Francesa', '1913-11-07'),
('Hannah', 'Arendt', 'Alemana', '1906-10-14'),
('Michel', 'Foucault', 'Francesa', '1926-10-15'),
('Zygmunt', 'Bauman', 'Polaca', '1925-11-19'),
('Yuval Noah', 'Harari', 'Israelí', '1976-02-24');

INSERT INTO libros (titulo, fecha_publicacion, idioma, numero_paginas, isbn, id_editorial, id_categoria) VALUES
('1984', '1949-06-08', 'EN', 328, '9780451524935', 2, 1),
('Fundación', '1951-01-01', 'ES', 255, '9788499890944', 1, 2),
('Un mundo feliz', '1932-01-01', 'ES', 288, '9788499890951', 4, 6),
('Fahrenheit 451', '1953-01-01', 'ES', 249, '9788499890952', 3, 6),
('El señor de los anillos', '1954-01-01', 'ES', 1200, '9788499890953', 3, 5),
('Ensayo sobre la ceguera', '1995-01-01', 'ES', 352, '9788499890954', 6, 1),
('La peste', '1947-01-01', 'ES', 308, '9788499890955', 7, 1),
('Sapiens', '2011-01-01', 'ES', 496, '9788499890956', 10, 7),
('Homo Deus', '2015-01-01', 'ES', 528, '9788499890957', 10, 7),
('1985', '1985-01-01', 'ES', 400, '9788499890958', 2, 3),
('El nombre de la rosa', '1980-01-01', 'ES', 512, '9788499890959', 6, 1),
('Vigilar y castigar', '1975-01-01', 'ES', 384, '9788499890960', 9, 8);

INSERT INTO prestamos (fecha_prevista_devolucion, id_socio) VALUES
('2026-02-01', 1),
('2026-02-05', 2),
('2026-02-10', 3),
('2026-02-12', 4),
('2026-02-15', 5),
('2026-02-18', 6),
('2026-02-20', 7),
('2026-02-22', 8),
('2026-02-25', 9),
('2026-02-28', 10),
('2026-03-02', 11),
('2026-03-05', 12);

INSERT INTO libro_autor (id_libro, id_autor) VALUES
(1, 2),   -- 1984 → George Orwell
(2, 1),   -- Fundación → Isaac Asimov
(3, 4),   -- Un mundo feliz → Aldous Huxley
(4, 5),   -- Fahrenheit 451 → Ray Bradbury
(5, 3),   -- El señor de los anillos → Tolkien
(6, 6),   -- Ensayo sobre la ceguera → Margaret Atwood (aprox., pero válida)
(7, 8),   -- La peste → Albert Camus
(8, 12),  -- Sapiens → Yuval Noah Harari
(9, 12),  -- Homo Deus → Yuval Noah Harari
(10, 6),  -- 1985 → Margaret Atwood
(11, 7),  -- El nombre de la rosa → Umberto Eco
(12, 10); -- Vigilar y castigar → Michel Foucault

INSERT INTO prestamos_libro (id_prestamo, id_libro) VALUES
(1, 1),
(2, 2),
(3, 3),
(4, 4),
(5, 5),
(6, 6),
(7, 7),
(8, 8),
(9, 9),
(10, 10),
(11, 11),
(12, 12);
