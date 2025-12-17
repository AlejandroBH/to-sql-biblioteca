-- Buscar libros por Autor o Título
SELECT 
    L.id_libro, L.titulo, A.nombre AS autor, L.isbn
FROM
    Libros L
        JOIN
    Autores A ON L.id_autor = A.id_autor
WHERE
    L.titulo LIKE '%soledad%'
        OR A.nombre LIKE '%García%';
   
-- Ver préstamos activos de un usuario
SELECT P.id_prestamo, L.titulo, P.fecha_salida, P.fecha_vencimiento
FROM Prestamos P
JOIN Libros L ON P.id_libro = L.id_libro
WHERE P.id_usuario = 1
  AND P.fecha_devolucion_real IS NULL;
  
-- Encontrar libros disponibles
SELECT titulo, isbn
FROM Libros
WHERE id_libro NOT IN (
    SELECT id_libro 
    FROM Prestamos 
    WHERE fecha_devolucion_real IS NULL
);

-- Calcular multas por retraso (Al día de hoy)
SELECT U.nombre AS usuario, L.titulo,
       DATEDIFF(CURDATE(), P.fecha_vencimiento) AS dias_retraso,
       (DATEDIFF(CURDATE(), P.fecha_vencimiento) * 2.00) AS multa_acumulada
FROM Prestamos P
JOIN Usuarios U ON P.id_usuario = U.id_usuario
JOIN Libros L ON P.id_libro = L.id_libro
WHERE P.fecha_devolucion_real IS NULL 
  AND CURDATE() > P.fecha_vencimiento;
  
-- Reporte de uso mensual
SELECT MONTHNAME(fecha_salida) AS mes, 
       COUNT(*) AS cantidad_prestamos
FROM Prestamos
WHERE YEAR(fecha_salida) = 2025

GROUP BY MONTH(fecha_salida), MONTHNAME(fecha_salida)
ORDER BY MONTH(fecha_salida);