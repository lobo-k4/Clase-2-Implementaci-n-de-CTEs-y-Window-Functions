-- 1. Limpieza de tablas (por si acaso)
DROP TABLE IF EXISTS ventas;
DROP TABLE IF EXISTS productos;

-- 2. Creación de tabla de Productos
CREATE TABLE productos (
    id SERIAL PRIMARY KEY,
    nombre VARCHAR(100),
    categoria VARCHAR(50),
    precio DECIMAL(10,2)
);

-- 3. Creación de tabla de Ventas
CREATE TABLE ventas (
    id SERIAL PRIMARY KEY,
    producto_id INT REFERENCES productos(id),
    cantidad INT,
    fecha DATE
);

-- 4. Inserción de Datos Maestros
INSERT INTO productos (nombre, categoria, precio) VALUES
('Laptop Pro', 'Electrónica', 1200.00),
('Smartphone X', 'Electrónica', 800.00),
('Teclado Mecánico', 'Electrónica', 150.00),
('Monitor 4K', 'Electrónica', 400.00),
('Silla Ergonómica', 'Muebles', 250.00),
('Escritorio Madera', 'Muebles', 300.00),
('Lámpara LED', 'Muebles', 50.00),
('Cafetera Express', 'Hogar', 120.00),
('Aspiradora Robot', 'Hogar', 210.00);

-- 5. Inserción de Ventas Simuladas
INSERT INTO ventas (producto_id, cantidad, fecha) VALUES
(1, 2, '2023-10-01'), (2, 5, '2023-10-01'), (3, 10, '2023-10-02'),
(4, 3, '2023-10-02'), (5, 1, '2023-10-03'), (6, 2, '2023-10-03'),
(7, 8, '2023-10-04'), (8, 4, '2023-10-04'), (9, 2, '2023-10-05'),
(1, 1, '2023-10-05'), (2, 3, '2023-10-06'), (5, 4, '2023-10-06');
