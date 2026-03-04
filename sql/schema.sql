-- 1. Tabla de Usuarios (Clientes).
CREATE TABLE usuarios (
              id INT AUTO_INCREMENT PRIMARY KEY, -- Identificador único autoincremental.
          correo VARCHAR(100) NOT NULL UNIQUE, -- Correo obligatorio y no repetible.
      contraseña VARCHAR(255) NOT NULL, -- Contraseña obligatoria.
	      nombre VARCHAR(100) NOT NULL, -- Nombre obligatorio.
        apellido VARCHAR(100) NOT NULL, -- Apellido obligatorio.
       direccion TEXT, -- Dirección de envío.
  fecha_registro TIMESTAMP DEFAULT CURRENT_TIMESTAMP -- Fecha de registro automática.
);

-- 2. Tabla de Categorías.
CREATE TABLE categorias (
				  id INT AUTO_INCREMENT PRIMARY KEY,
    nombre_categoria VARCHAR(50) NOT NULL UNIQUE, 
         descripcion TEXT
);

-- 3. Tabla de Productos.
CREATE TABLE productos (
                 id INT AUTO_INCREMENT PRIMARY KEY,
       categoria_id INTEGER NOT NULL, -- FK: Relación con Categorías.
			 codigo VARCHAR(50) UNIQUE, -- Código del producto (ej: "m1", "t1").
    nombre_producto VARCHAR(100) NOT NULL,
        descripcion TEXT,
             precio DECIMAL(10, 2) NOT NULL CHECK (precio >= 0), -- El precio debe ser positivo.
              stock INTEGER NOT NULL DEFAULT 0 CHECK (stock >= 0), -- No podemos tener stock negativo.
         imagen_url VARCHAR(255), -- URL de la imagen del producto.
          is_active BOOLEAN DEFAULT TRUE, -- Para "borrado lógico" si se deja de vender.
     fecha_registro TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    
    -- Definición de la Llave Foránea.
     CONSTRAINT fk_categoria
    FOREIGN KEY (categoria_id)
     REFERENCES categorias(id)
      ON DELETE RESTRICT -- No borrar la categoría si tiene productos asignados.
);

-- Índice para buscar rápido productos por nombre y categoría.
CREATE INDEX idx_products_name ON productos(nombre_producto);
CREATE INDEX idx_products_category ON productos(categoria_id);


-- 4. Tabla de Pedidos. 
CREATE TABLE pedidos (
            id INT AUTO_INCREMENT PRIMARY KEY,
    usuario_id INTEGER, -- FK: Quién hizo el pedido.
  fecha_pedido TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
   monto_total DECIMAL(10, 2) NOT NULL DEFAULT 0 CHECK (monto_total >= 0),
        status VARCHAR(20) DEFAULT 'pendiente', -- pendiente, pagado, enviado, cancelado.
    
    -- Definición de la Llave Foránea.
     CONSTRAINT fk_user
    FOREIGN KEY (usuario_id)
     REFERENCES usuarios(id)
      ON DELETE SET NULL -- Si se borra el usuario, mantenemos el pedido (con user_id null) o RESTRICT
);


-- Índice para ver el historial de pedidos de un usuario. 
CREATE INDEX idx_orders_user ON pedidos(usuario_id);
CREATE INDEX idx_orders_date ON pedidos(fecha_pedido);


-- 5. Tabla de Detalles del Pedido (productos exactos se llevaron en el pedido).
CREATE TABLE detalles_pedido (
                 id INT AUTO_INCREMENT PRIMARY KEY,
          pedido_id INTEGER NOT NULL, -- FK: A qué pedido pertenece.
        producto_id INTEGER NOT NULL, -- FK: Qué producto es.
           cantidad INTEGER NOT NULL CHECK (cantidad > 0), -- Al menos 1 unidad.
    precio_unitario DECIMAL(10, 2) NOT NULL CHECK (precio_unitario >= 0), -- Precio al momento de la compra.
        
    -- Definición de la Llave Foránea.
     CONSTRAINT fk_pedido
    FOREIGN KEY (pedido_id)
     REFERENCES pedidos(id)
      ON DELETE CASCADE, -- Si se borra el pedido, se borran sus items.
    
    -- Definición de la Llave Foránea.
     CONSTRAINT fk_producto
    FOREIGN KEY (producto_id)
     REFERENCES productos(id)
	  ON DELETE RESTRICT,
    
    -- Restricción única: Un producto no debería aparecer dos veces en el mismo pedido (simplemente sumamos la cantidad en el mismo renglón).
    UNIQUE(pedido_id, producto_id)
); 