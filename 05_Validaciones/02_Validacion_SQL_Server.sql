-- Consultas de solo lectura. Ejecutar en SSMS.
USE DW_TIENDA_TECNOLOGIA;
GO

SELECT 'DIM_CLIENTE' AS Tabla, COUNT(*) AS Registros FROM dbo.DIM_CLIENTE
UNION ALL SELECT 'DIM_PRODUCTO', COUNT(*) FROM dbo.DIM_PRODUCTO
UNION ALL SELECT 'DIM_SUCURSAL', COUNT(*) FROM dbo.DIM_SUCURSAL
UNION ALL SELECT 'DIM_FECHA', COUNT(*) FROM dbo.DIM_FECHA
UNION ALL SELECT 'HECHO_VENTAS', COUNT(*) FROM dbo.HECHO_VENTAS;

SELECT COUNT(*) AS Total_Detalles,
       SUM(cantidad) AS Unidades_Vendidas,
       SUM(total_venta) AS Total_Ventas
FROM dbo.HECHO_VENTAS;

-- No se esperan infracciones de las restricciones.
DBCC CHECKCONSTRAINTS WITH ALL_CONSTRAINTS;

-- Resultado esperado: 0.
SELECT COUNT(*) AS Totales_Incorrectos
FROM dbo.HECHO_VENTAS
WHERE total_venta <> cantidad * precio_unitario;
