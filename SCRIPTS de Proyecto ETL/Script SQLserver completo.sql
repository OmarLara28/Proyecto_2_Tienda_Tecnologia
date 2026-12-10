-- =====================================================
-- PROYECTO 2 - TIENDA DE TECNOLOGIA
-- UNIVERSIDAD LATINA DE COSTA RICA
-- ANALISIS MULTIDIMENSIONALES
-- SQL SERVER
-- =====================================================


-- =====================================================
-- 1. CREACION DEL DATA WAREHOUSE
-- =====================================================

/*

CREATE DATABASE DW_TIENDA_TECNOLOGIA;
GO

*/


USE DW_TIENDA_TECNOLOGIA;
GO


-- =====================================================
-- 2. CREACION DE LAS TABLAS DIMENSIONALES
-- =====================================================

/*

-- DIMENSION CLIENTE

CREATE TABLE DIM_CLIENTE (
    id_cliente INT PRIMARY KEY,
    nombre NVARCHAR(100) NOT NULL,
    apellido NVARCHAR(100) NOT NULL,
    correo NVARCHAR(100),
    telefono NVARCHAR(20),
    provincia NVARCHAR(50)
);


-- DIMENSION PRODUCTO

CREATE TABLE DIM_PRODUCTO (
    id_producto INT PRIMARY KEY,
    nombre_producto NVARCHAR(100) NOT NULL,
    marca NVARCHAR(50),
    categoria NVARCHAR(100) NOT NULL,
    precio DECIMAL(12,2) NOT NULL
);


-- DIMENSION SUCURSAL

CREATE TABLE DIM_SUCURSAL (
    id_sucursal INT PRIMARY KEY,
    nombre_sucursal NVARCHAR(100) NOT NULL,
    provincia NVARCHAR(50),
    canton NVARCHAR(50)
);


-- DIMENSION FECHA

CREATE TABLE DIM_FECHA (
    id_fecha INT PRIMARY KEY,
    fecha DATE NOT NULL UNIQUE,
    dia INT NOT NULL,
    mes INT NOT NULL,
    trimestre INT NOT NULL,
    anio INT NOT NULL
);


-- =====================================================
-- 3. CREACION DE LA TABLA DE HECHOS
-- =====================================================

CREATE TABLE HECHO_VENTAS (
    id_detalle INT PRIMARY KEY,
    id_venta INT NOT NULL,
    id_cliente INT NOT NULL,
    id_producto INT NOT NULL,
    id_sucursal INT NOT NULL,
    id_fecha INT NOT NULL,
    cantidad INT NOT NULL,
    precio_unitario DECIMAL(12,2) NOT NULL,
    total_venta DECIMAL(18,2) NOT NULL,
    metodo_pago NVARCHAR(50),

    FOREIGN KEY (id_cliente)
        REFERENCES DIM_CLIENTE(id_cliente),

    FOREIGN KEY (id_producto)
        REFERENCES DIM_PRODUCTO(id_producto),

    FOREIGN KEY (id_sucursal)
        REFERENCES DIM_SUCURSAL(id_sucursal),

    FOREIGN KEY (id_fecha)
        REFERENCES DIM_FECHA(id_fecha)
);

*/


-- =====================================================
-- 4. VERIFICACION DE LAS TABLAS CREADAS
-- =====================================================

SELECT name AS Tablas
FROM sys.tables
ORDER BY name;


-- =====================================================
-- 5. LIMPIEZA DEL DATA WAREHOUSE
-- TAREA UTILIZADA EN VISUAL STUDIO SSIS
-- NO EJECUTAR MANUALMENTE SIN RESPALDO
-- =====================================================

/*

SET XACT_ABORT ON;

IF DB_NAME() <> 'DW_TIENDA_TECNOLOGIA'
    THROW 50001, 'Base de datos incorrecta', 1;

BEGIN TRANSACTION;

DELETE FROM dbo.HECHO_VENTAS;
DELETE FROM dbo.DIM_CLIENTE;
DELETE FROM dbo.DIM_PRODUCTO;
DELETE FROM dbo.DIM_SUCURSAL;
DELETE FROM dbo.DIM_FECHA;

COMMIT TRANSACTION;

*/


-- =====================================================
-- 6. COPIA DE SEGURIDAD
-- EJEMPLO OPCIONAL MEDIANTE SQL
-- AJUSTAR LA RUTA ANTES DE EJECUTAR
-- =====================================================

/*

BACKUP DATABASE DW_TIENDA_TECNOLOGIA
TO DISK = N'C:\SQLBackup\DW_TIENDA_TECNOLOGIA_Respaldo.bak'
WITH CHECKSUM, STATS = 10;

*/


-- =====================================================
-- 7. VALIDACION DE LA DIMENSION CLIENTE
-- =====================================================

SELECT *
FROM dbo.DIM_CLIENTE;

SELECT COUNT(*) AS Total_Clientes
FROM dbo.DIM_CLIENTE;

-- Resultado esperado: 10 clientes.


-- =====================================================
-- 8. VALIDACION DE LA DIMENSION PRODUCTO
-- =====================================================

SELECT *
FROM dbo.DIM_PRODUCTO;

SELECT COUNT(*) AS Total_Productos
FROM dbo.DIM_PRODUCTO;

-- Resultado esperado: 15 productos.


-- =====================================================
-- 9. VALIDACION DE LA DIMENSION SUCURSAL
-- =====================================================

SELECT *
FROM dbo.DIM_SUCURSAL;

SELECT COUNT(*) AS Total_Sucursales
FROM dbo.DIM_SUCURSAL;

-- Resultado esperado: 4 sucursales.


-- =====================================================
-- 10. VALIDACION DE LA DIMENSION FECHA
-- =====================================================

SELECT *
FROM dbo.DIM_FECHA
ORDER BY fecha;

SELECT COUNT(*) AS Total_Fechas
FROM dbo.DIM_FECHA;

-- Resultado esperado: 20 fechas.


-- =====================================================
-- 11. VALIDACION DE LA TABLA DE HECHOS
-- =====================================================

SELECT *
FROM dbo.HECHO_VENTAS;

SELECT COUNT(*) AS Total_Detalles,
       SUM(cantidad) AS Unidades_Vendidas,
       SUM(total_venta) AS Total_Ventas
FROM dbo.HECHO_VENTAS;

-- Resultados esperados:
-- Total_Detalles: 30
-- Unidades_Vendidas: 39
-- Total_Ventas: 5405000.00


-- =====================================================
-- 12. VALIDACION GENERAL DE LA MIGRACION
-- =====================================================

SELECT 'DIM_CLIENTE' AS Tabla,
       COUNT(*) AS Registros
FROM dbo.DIM_CLIENTE

UNION ALL

SELECT 'DIM_PRODUCTO', COUNT(*)
FROM dbo.DIM_PRODUCTO

UNION ALL

SELECT 'DIM_SUCURSAL', COUNT(*)
FROM dbo.DIM_SUCURSAL

UNION ALL

SELECT 'DIM_FECHA', COUNT(*)
FROM dbo.DIM_FECHA

UNION ALL

SELECT 'HECHO_VENTAS', COUNT(*)
FROM dbo.HECHO_VENTAS;


-- =====================================================
-- 13. TOTAL DE REGISTROS DEL DATA WAREHOUSE
-- =====================================================

SELECT
    (SELECT COUNT(*) FROM dbo.DIM_CLIENTE) +
    (SELECT COUNT(*) FROM dbo.DIM_PRODUCTO) +
    (SELECT COUNT(*) FROM dbo.DIM_SUCURSAL) +
    (SELECT COUNT(*) FROM dbo.DIM_FECHA) +
    (SELECT COUNT(*) FROM dbo.HECHO_VENTAS)
    AS Total_Registros;

-- Resultado esperado: 79 registros.


-- =====================================================
-- 14. COMPROBACION DE INTEGRIDAD
-- =====================================================

DBCC CHECKCONSTRAINTS WITH ALL_CONSTRAINTS;


-- =====================================================
-- 15. COMPROBACION DE LOS CALCULOS DE VENTAS
-- =====================================================

SELECT COUNT(*) AS Totales_Incorrectos
FROM dbo.HECHO_VENTAS
WHERE total_venta <> cantidad * precio_unitario;

-- Resultado esperado: 0.


-- =====================================================
-- CONSULTAS ANALITICAS ADICIONALES
-- =====================================================


-- =====================================================
-- 16. VENTAS POR CATEGORIA DE PRODUCTO
-- =====================================================

SELECT
    p.categoria,
    SUM(h.cantidad) AS Unidades,
    SUM(h.total_venta) AS Total_Ventas
FROM dbo.HECHO_VENTAS h
INNER JOIN dbo.DIM_PRODUCTO p
    ON p.id_producto = h.id_producto
GROUP BY p.categoria
ORDER BY Total_Ventas DESC;


-- =====================================================
-- 17. VENTAS POR SUCURSAL
-- =====================================================

SELECT
    s.nombre_sucursal,
    SUM(h.total_venta) AS Total_Ventas
FROM dbo.HECHO_VENTAS h
INNER JOIN dbo.DIM_SUCURSAL s
    ON s.id_sucursal = h.id_sucursal
GROUP BY s.nombre_sucursal
ORDER BY Total_Ventas DESC;


-- =====================================================
-- 18. VENTAS POR ANIO Y TRIMESTRE
-- =====================================================

SELECT
    f.anio,
    f.trimestre,
    SUM(h.total_venta) AS Total_Ventas
FROM dbo.HECHO_VENTAS h
INNER JOIN dbo.DIM_FECHA f
    ON f.id_fecha = h.id_fecha
GROUP BY f.anio, f.trimestre
ORDER BY f.anio, f.trimestre;


-- =====================================================
-- 19. VENTAS POR CLIENTE
-- =====================================================

SELECT
    c.id_cliente,
    c.nombre,
    c.apellido,
    SUM(h.total_venta) AS Total_Ventas
FROM dbo.HECHO_VENTAS h
INNER JOIN dbo.DIM_CLIENTE c
    ON c.id_cliente = h.id_cliente
GROUP BY
    c.id_cliente,
    c.nombre,
    c.apellido
ORDER BY Total_Ventas DESC;


-- =====================================================
-- RESULTADOS FINALES COMPROBADOS
-- =====================================================

-- Clientes: 10
-- Productos: 15
-- Sucursales: 4
-- Fechas: 20
-- Detalles de ventas: 30
-- Total de registros migrados: 79
-- Unidades vendidas: 39
-- Total de ventas: 5405000.00 colones
-- Totales incorrectos: 0
-- Diferencia entre MySQL y SQL Server: 0

-- Migracion realizada mediante Visual Studio 2022 y SSIS.

-- =====================================================
-- FIN DEL SCRIPT SQL SERVER
-- =====================================================