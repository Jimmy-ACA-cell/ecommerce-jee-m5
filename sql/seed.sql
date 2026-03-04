-- 1. Insertar CATEGORÍAS 
INSERT INTO categorias (nombre_categoria) VALUES 
('Máquinas'),    -- ID 1
('Molinos'),     -- ID 2
('Tostadoras'),  -- ID 3
('Accesorios'),  -- ID 4
('Café');        -- ID 5

-- 2. Insertar PRODUCTOS 
INSERT INTO productos (codigo, nombre_producto, descripcion, precio, stock, categoria_id) VALUES
-- Máquinas (ID 1)
('m1', 'Máquina Espresso Pro 2 Grupos', 'Máquina profesional de 2 grupos, ideal para cafeterías con volumen medio-alto.', 3499000, 5, 1),

-- Molinos (ID 2)
('m2', 'Molino Comercial 75mm', 'Molino con muelas de 75mm para molienda consistente y duradera.', 499900, 10, 2),

-- Tostadoras (ID 3)
('t1', 'Tostadora 5kg', 'Tostadora para pequeños lotes, control de perfil y refrigeración rápida.', 2899900, 2, 3),

-- Accesorios (ID 4)
('a1', 'Tamper profesional 58mm', 'Tamper ergonómico con base niveladora y acabado en acero inoxidable.', 39990, 50, 4),
('a2', 'balanza de precisión 0.1g', 'Tamper ergonómico con base niveladora y acabado en acero inoxidable.', 89990, 30, 4),

-- Café (ID 5)
('c1', 'Café Especial - Colombia 1kg', 'Café de especialidad, tueste medio, notas a caramelo y cítricos.', 24990, 100, 5),
('c2', 'Café verde Especial - Colombia 1kg', 'Café verde de especialidad, grano sin tostar, notas a té verde y sutiles toques herbales.', 24990, 100, 5),
('c3', 'Café Especialidad - Sello de autor 1kg', 'Café de especialidad, tueste oscuro, notas a chocolate amargo y nuez.', 24990, 100, 5);


-- 3. Insertar USUARIOS 
INSERT INTO usuarios (nombre, apellido, correo, contraseña, direccion) VALUES
('Juan', 'Pérez', 'juan.perez@email.com', 'password123', 'Calle Falsa 123, Santiago'),
('Maria', 'González', 'maria.g@email.com', 'securepass', 'Av. Providencia 456, Santiago'),
('Carlos', 'Café', 'lover@coffee.com', 'coffeelover', 'Barrio Italia 789, Santiago');

-- 4. Insertar PEDIDOS (Ejemplos actualizados con los nuevos IDs de productos)
-- Pedido 1: Juan Pérez compra Café (c1)
INSERT INTO pedidos (usuario_id, fecha_pedido, status, monto_total) VALUES
(1, '2023-10-01 10:00:00', 'entregado', 24990); 

INSERT INTO detalles_pedido (pedido_id, producto_id, cantidad, precio_unitario) VALUES
(1, 5, 1, 24990); -- ID 5 es c1 (Café Especial) porque es el 6to insertado (1 Maq, 1 Mol, 1 Tost, 2 Acc, 1 Cafe...)
-- Secuencia esperada: 
-- 1: m1, 2: m2, 3: t1, 4: a1, 5: a2, 6: c1, 7: c2, 8: c3.

-- Pedido 2: Maria compró accesorios (a1)
INSERT INTO pedidos (usuario_id, fecha_pedido, status, monto_total) VALUES
(2, '2023-10-05 15:30:00', 'pagado', 79980); -- 2 * 39990

INSERT INTO detalles_pedido (pedido_id, producto_id, cantidad, precio_unitario) VALUES
(2, 4, 2, 39990); -- ID 4 es a1 (Tamper)
