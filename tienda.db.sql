CREATE TABLE categorias (
    categoria_id SERIAL PRIMARY KEY,
    nombre_categoria VARCHAR(50) NOT NULL,
    descripcion TEXT
);

CREATE TABLE proveedores (
    proveedor_id SERIAL PRIMARY KEY,
    nombre_proveedor VARCHAR(100) NOT NULL,
    contacto VARCHAR(100),
    telefono VARCHAR(20),
    email VARCHAR(100),
    direccion TEXT
);


CREATE TABLE usuarios (
    usuario_id SERIAL PRIMARY KEY,
    nombre_usuario VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    contrasena VARCHAR(100) NOT NULL,
    rol VARCHAR(20) NOT NULL
);


CREATE TABLE productos (
    producto_id SERIAL PRIMARY KEY,
    nombre_producto VARCHAR(100) NOT NULL,
    descripcion TEXT,
    precio DECIMAL(10, 2) NOT NULL,
    stock INT NOT NULL,
    categoria_id INT REFERENCES categorias(categoria_id),
    proveedor_id INT REFERENCES proveedores(proveedor_id)
);


CREATE TABLE compras (
    compra_id SERIAL PRIMARY KEY,
    producto_id INT REFERENCES productos(producto_id),
    usuario_id INT REFERENCES usuarios(usuario_id),
    cantidad INT NOT NULL,
    fecha_compra TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    total DECIMAL(10, 2) NOT NULL
);



-- INSERTS PARA categorias
INSERT INTO categorias (nombre_categoria, descripcion) VALUES
('Electrónica', 'Dispositivos electrónicos y gadgets'),
('Ropa', 'Prendas de vestir'),
('Hogar', 'Artículos para el hogar'),
('Deportes', 'Equipamiento deportivo'),
('Libros', 'Libros de مختلف géneros');

-- INSERTS PARA proveedores
INSERT INTO proveedores (nombre_proveedor, contacto, telefono, email, direccion) VALUES
('TechSupply', 'Juan Pérez', '8888-1111', 'contacto@techsupply.com', 'San José, Costa Rica'),
('ModaPlus', 'Ana Gómez', '8888-2222', 'ventas@modaplus.com', 'Alajuela, Costa Rica'),
('HogarCR', 'Luis Martínez', '8888-3333', 'info@hogarcr.com', 'Cartago, Costa Rica'),
('SportLine', 'Carlos Ruiz', '8888-4444', 'contacto@sportline.com', 'Heredia, Costa Rica'),
('BookWorld', 'María López', '8888-5555', 'soporte@bookworld.com', 'San José, Costa Rica');

-- INSERTS PARA usuarios
INSERT INTO usuarios (nombre_usuario, email, contrasena, rol) VALUES
('admin', 'admin@mail.com', '123456', 'admin'),
('cliente1', 'cliente1@mail.com', '123456', 'cliente'),
('cliente2', 'cliente2@mail.com', '123456', 'cliente'),
('vendedor1', 'vendedor1@mail.com', '123456', 'vendedor'),
('cliente3', 'cliente3@mail.com', '123456', 'cliente');

-- INSERTS PARA productos
INSERT INTO productos (nombre_producto, descripcion, precio, stock, categoria_id, proveedor_id) VALUES
('Laptop', 'Laptop de 16GB RAM', 1200.00, 10, 1, 1),
('Camiseta', 'Camiseta deportiva', 25.50, 50, 2, 2),
('Sofá', 'Sofá de 3 plazas', 500.00, 5, 3, 3),
('Balón', 'Balón de fútbol', 30.00, 20, 4, 4),
('Novela', 'Libro de ficción', 15.00, 40, 5, 5);

-- INSERTS PARA compras
INSERT INTO compras (producto_id, usuario_id, cantidad, total) VALUES
(1, 2, 1, 1200.00),
(2, 3, 2, 51.00),
(3, 5, 1, 500.00),
(4, 2, 3, 90.00),
(5, 3, 2, 30.00);