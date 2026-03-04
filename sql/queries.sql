-- 1. BUSCAR PRODUCTOS POR NOMBRE O CATEGORÍA
-- "Un usuario busca 'Café' en la barra de búsqueda"
SELECT p.nombre_producto, p.precio, c.nombre_categoria as category, p.stock
  FROM productos p
  JOIN categorias c ON p.categoria_id = c.id
 WHERE p.nombre_producto LIKE '%café%' 
    OR c.nombre_categoria LIKE '%café%';

-- 2. TOP 3 PRODUCTOS MÁS VENDIDOS
-- "Para mostrar en la sección 'Destacados'"
SELECT p.nombre_producto, SUM(dp.cantidad) as total_units_sold
    FROM detalles_pedido dp
    JOIN productos p ON dp.producto_id = p.id
GROUP BY p.nombre_producto
ORDER BY total_units_sold DESC
   LIMIT 3;

-- 3. VENTAS TOTALES POR MES
-- "Reporte para el administrador (KPI de Ingresos)"
  SELECT 
    DATE_FORMAT(fecha_pedido, '%Y-%m') as mes,
    COUNT(id) as total_pedidos,
    SUM(monto_total) as ingresos_totales
    FROM pedidos
GROUP BY mes
ORDER BY mes DESC;

-- 4. ALERTA DE STOCK BAJO
-- "Productos que necesitan reposición urgente, incluyendo su categoría"
SELECT p.nombre_producto, p.stock, c.nombre_categoria
FROM productos p
JOIN categorias c ON p.categoria_id = c.id
WHERE p.stock < 10
ORDER BY p.stock ASC;

-- 5. CLIENTES VIP
-- "Usuarios que han gastado más que el promedio de todos los pedidos"
  SELECT u.nombre, u.apellido, SUM(p.monto_total) as total_gastado
    FROM usuarios u
    JOIN pedidos p ON u.id = p.usuario_id
GROUP BY u.id, u.nombre, u.apellido
  HAVING total_gastado > (
    SELECT AVG(monto_total) 
	  FROM pedidos
);

-- 6. PRODUCTOS SIN MOVIMIENTO
-- "Identificar productos que NUNCA se han vendido para liquidación"
SELECT nombre_producto, stock 
  FROM productos 
 WHERE id NOT IN (
    SELECT DISTINCT producto_id 
      FROM detalles_pedido
);

-- 7. TICKET PROMEDIO
-- "¿Cuánto gasta en promedio un cliente en nuestra tienda?"
SELECT CAST(AVG(monto_total) AS DECIMAL(10,2)) as ticket_promedio
  FROM pedidos;


-- TRANSACCIÓN.

-- Escenario: El cliente Juan Pérez (ID 1) compra 2 'Filtro V60 Hario' (ID 3, Precio 8990 c/u).
-- Total = 17980.

START TRANSACTION;

    -- 1. Insertar la Cabecera del Pedido
    INSERT INTO pedidos (usuario_id, monto_total, status)
         VALUES (1, 17980, 'pagado'); 
    
    -- Capturamos el ID generado
    SET @order_id = LAST_INSERT_ID();

    -- 2. Insertar el Detalle (Ítems)
    INSERT INTO detalles_pedido (pedido_id, producto_id, cantidad, precio_unitario)
         VALUES (@order_id, 3, 2, 8990);

    -- 3. Descontar Stock
    UPDATE productos 
       SET stock = stock - 2
     WHERE id = 3;

    -- 4. Verificar Stock 
    -- Si el stock baja de 0 (por el CHECK constraint), MySQL lanzará error y se debe hacer ROLLBACK.

COMMIT;

-- Si todo salió bien, los datos son persistentes.
