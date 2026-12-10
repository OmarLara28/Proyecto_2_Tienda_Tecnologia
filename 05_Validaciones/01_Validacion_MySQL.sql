-- Consultas de solo lectura. Ejecutar en MySQL Workbench.
USE bd_tienda_tecnologia;

-- Cantidades de origen correspondientes al modelo dimensional.
SELECT 'DIM_CLIENTE' AS Tabla, COUNT(*) AS Registros FROM clientes
UNION ALL SELECT 'DIM_PRODUCTO', COUNT(*) FROM productos
UNION ALL SELECT 'DIM_SUCURSAL', COUNT(*) FROM sucursales
UNION ALL SELECT 'DIM_FECHA', COUNT(DISTINCT fecha_venta) FROM ventas
UNION ALL SELECT 'HECHO_VENTAS', COUNT(*) FROM detalle_ventas;

-- Totales de las ventas originales.
SELECT COUNT(*) AS Total_Detalles,
       SUM(cantidad) AS Unidades_Vendidas,
       SUM(cantidad * precio_unitario) AS Total_Ventas
FROM detalle_ventas;
