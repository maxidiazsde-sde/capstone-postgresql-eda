-- =========================================================
-- PROYECTO CAPSTONE - ESTRUCTURA Y DATOS
-- Base de datos: capstone_project
-- =========================================================

-- ---------------------------------------------------------
-- 1. CREACIÓN DE TABLAS
-- ---------------------------------------------------------

CREATE TABLE clientes (
    id_cliente SERIAL PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    email VARCHAR(150) UNIQUE NOT NULL,
    fecha_registro DATE NOT NULL
);

CREATE TABLE productos (
    id_producto SERIAL PRIMARY KEY,
    nombre_producto VARCHAR(100) NOT NULL,
    categoria VARCHAR(50) NOT NULL,
    precio NUMERIC(10,2) CHECK (precio > 0),
    stock INTEGER CHECK (stock >= 0)
);

CREATE TABLE pedidos (
    id_pedido SERIAL PRIMARY KEY,
    id_cliente INTEGER NOT NULL,
    id_producto INTEGER NOT NULL,
    cantidad INTEGER NOT NULL CHECK (cantidad > 0),
    fecha_pedido DATE,

    CONSTRAINT fk_cliente
        FOREIGN KEY (id_cliente)
        REFERENCES clientes(id_cliente),

    CONSTRAINT fk_producto
        FOREIGN KEY (id_producto)
        REFERENCES productos(id_producto)
);

-- ---------------------------------------------------------
-- 2. CARGA DE CLIENTES
-- ---------------------------------------------------------

INSERT INTO clientes (nombre, email, fecha_registro)
VALUES
('Juan Perez', 'juan@email.com', '2025-01-15'),
('Maria Gomez', 'maria@email.com', '2025-02-10'),
('Carlos Lopez', 'carlos@email.com', '2025-03-05'),
('Ana Martinez', 'ana@email.com', '2025-03-20'),
('Lucia Fernandez', 'lucia@email.com', '2025-04-12'),
('Pedro Rodriguez', 'pedro@email.com', '2025-05-08'),
('Sofia Torres', 'sofia@email.com', '2025-06-01');

-- ---------------------------------------------------------
-- 3. CARGA DE PRODUCTOS
-- ---------------------------------------------------------

INSERT INTO productos (nombre_producto, categoria, precio, stock)
VALUES
('Notebook Lenovo', 'Tecnologia', 850000, 10),
('Mouse Logitech', 'Accesorios', 25000, 50),
('Teclado Redragon', 'Accesorios', 60000, 30),
('Monitor Samsung', 'Tecnologia', 320000, 15),
('Auriculares Sony', 'Audio', 120000, 20),
('Webcam Logitech', 'Accesorios', 90000, 25),
('Parlante JBL', 'Audio', 150000, 12);

-- ---------------------------------------------------------
-- 4. CARGA DE PEDIDOS
-- ---------------------------------------------------------

INSERT INTO pedidos (id_cliente, id_producto, cantidad, fecha_pedido)
VALUES
(1, 1, 1, '2025-01-20'),
(1, 2, 2, '2025-01-20'),
(1, 4, 1, '2025-02-15'),

(2, 5, 2, '2025-02-18'),
(2, 2, 1, '2025-03-10'),

(3, 3, 1, '2025-03-15'),
(3, 4, 2, '2025-04-05'),

(4, 6, 1, '2025-04-20'),
(4, 2, 3, '2025-05-12'),

(5, 1, 1, '2025-05-18'),
(5, 5, 1, '2025-06-10'),

(6, 7, 2, '2025-06-15'),
(6, 3, 1, '2025-07-01'),

(7, 2, 2, '2025-07-10'),
(7, 6, 1, '2025-08-05'),

(1, 5, 1, '2025-08-15'),
(2, 7, 1, '2025-08-20'),

-- Registro con fecha nula para demostrar limpieza con COALESCE
(3, 2, 1, NULL);
