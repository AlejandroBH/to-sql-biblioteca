INSERT INTO Autores (nombre, nacionalidad) VALUES 
('Gabriel García Márquez', 'Colombiana'),
('Miguel de Cervantes', 'Española'),
('J.K. Rowling', 'Británica'),
('Isabel Allende', 'Chilena');

INSERT INTO Libros (titulo, id_autor, isbn, ejemplares_totales) VALUES 
('Cien años de soledad', 1, '978-0307474728', 5),
('Don Quijote de la Mancha', 2, '978-8424116286', 3),
('Harry Potter y la piedra filosofal', 3, '978-8478884451', 10),
('La casa de los espíritus', 4, '978-1416551843', 4);

INSERT INTO Usuarios (nombre, email, fecha_registro) VALUES 
('Juan Pérez', 'juan.perez@email.com', '2025-01-15'),
('María García', 'maria.garcia@email.com', '2025-02-10'),
('Carlos López', 'carlos.lopez@email.com', '2025-03-05');

INSERT INTO Prestamos (id_libro, id_usuario, fecha_salida, fecha_vencimiento, fecha_devolucion_real) VALUES 
(1, 1, '2025-11-20', '2025-12-04', '2025-12-03'), 
(2, 2, '2025-12-01', '2025-12-15', NULL),
(3, 3, '2025-12-10', '2025-12-24', NULL),
(4, 1, '2025-12-05', '2025-12-19', NULL);