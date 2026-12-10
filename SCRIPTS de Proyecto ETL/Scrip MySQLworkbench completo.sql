-- =====================================================
-- PROYECTO 2 - TIENDA DE TECNOLOGIA
-- UNIVERSIDAD LATINA DE COSTA RICA
-- ANALISIS MULTIDIMENSIONALES
-- MYSQL
-- =====================================================


-- =====================================================
-- 1. CREACION DE LA BASE DE DATOS
-- =====================================================

/*

CREATE DATABASE bd_tienda_tecnologia;

*/

USE bd_tienda_tecnologia;


-- =====================================================
-- 2. CREACION DE LAS TABLAS
-- =====================================================

/*

-- TABLA CLIENTES

CREATE TABLE clientes (
    id_cliente INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    apellido VARCHAR(100) NOT NULL,
    correo VARCHAR(100),
    telefono VARCHAR(20),
    provincia VARCHAR(50)
);


-- TABLA CATEGORIAS

CREATE TABLE categorias (
    id_categoria INT AUTO_INCREMENT PRIMARY KEY,
    nombre_categoria VARCHAR(100) NOT NULL,
    descripcion VARCHAR(200)
);


-- TABLA PRODUCTOS

CREATE TABLE productos (
    id_producto INT AUTO_INCREMENT PRIMARY KEY,
    nombre_producto VARCHAR(100) NOT NULL,
    marca VARCHAR(50),
    precio DECIMAL(12,2) NOT NULL,
    stock INT NOT NULL,
    id_categoria INT NOT NULL,

    FOREIGN KEY (id_categoria)
        REFERENCES categorias(id_categoria)
);


-- TABLA SUCURSALES

CREATE TABLE sucursales (
    id_sucursal INT AUTO_INCREMENT PRIMARY KEY,
    nombre_sucursal VARCHAR(100) NOT NULL,
    provincia VARCHAR(50),
    canton VARCHAR(50)
);


-- TABLA VENTAS

CREATE TABLE ventas (
    id_venta INT AUTO_INCREMENT PRIMARY KEY,
    fecha_venta DATE NOT NULL,
    id_cliente INT NOT NULL,
    id_sucursal INT NOT NULL,
    metodo_pago VARCHAR(50),

    FOREIGN KEY (id_cliente)
        REFERENCES clientes(id_cliente),

    FOREIGN KEY (id_sucursal)
        REFERENCES sucursales(id_sucursal)
);


-- TABLA DETALLE DE VENTAS

CREATE TABLE detalle_ventas (
    id_detalle INT AUTO_INCREMENT PRIMARY KEY,
    id_venta INT NOT NULL,
    id_producto INT NOT NULL,
    cantidad INT NOT NULL,
    precio_unitario DECIMAL(12,2) NOT NULL,

    FOREIGN KEY (id_venta)
        REFERENCES ventas(id_venta),

    FOREIGN KEY (id_producto)
        REFERENCES productos(id_producto)
);

*/


-- =====================================================
-- 3. VERIFICACION DE LAS TABLAS
-- =====================================================

SHOW TABLES;


-- =====================================================
-- 4. INSERCION DE LOS 10 CLIENTES
-- =====================================================

/*

INSERT INTO clientes
(nombre, apellido, correo, telefono, provincia)
VALUES
('Carlos','Mora','carlos@example.com','88880001','Guanacaste'),
('Maria','Lopez','maria@example.com','88880002','San Jose'),
('Jose','Vargas','jose@example.com','88880003','Alajuela'),
('Ana','Rodriguez','ana@example.com','88880004','Heredia'),
('Luis','Jimenez','luis@example.com','88880005','Guanacaste'),
('Sofia','Castro','sofia@example.com','88880006','Puntarenas'),
('Daniel','Rojas','daniel@example.com','88880007','Cartago'),
('Laura','Solano','laura@example.com','88880008','Guanacaste'),
('Andres','Chaves','andres@example.com','88880009','Limon'),
('Valeria','Ramirez','valeria@example.com','88880010','Alajuela');

*/


-- =====================================================
-- 5. INSERCION DE LAS 5 CATEGORIAS
-- =====================================================

/*

INSERT INTO categorias
(nombre_categoria, descripcion)
VALUES
('Celulares','Telefonos inteligentes'),
('Computadoras','Computadoras portatiles'),
('Accesorios','Accesorios tecnologicos'),
('Audio','Audifonos y parlantes'),
('Monitores','Pantallas para computadoras');

*/


-- =====================================================
-- 6. INSERCION DE LOS 15 PRODUCTOS
-- =====================================================

/*

INSERT INTO productos
(nombre_producto, marca, precio, stock, id_categoria)
VALUES
('iPhone 16','Apple',450000,25,1),
('Galaxy S25','Samsung',420000,30,1),
('Redmi Note 14','Xiaomi',125000,40,1),
('Laptop Pavilion','HP',350000,20,2),
('Laptop IdeaPad','Lenovo',290000,18,2),
('MacBook Air','Apple',650000,10,2),
('Mouse inalambrico','Logitech',15000,50,3),
('Teclado mecanico','Redragon',35000,35,3),
('Cargador USB-C','Samsung',18000,45,3),
('AirPods','Apple',95000,25,4),
('Parlante Bluetooth','JBL',45000,30,4),
('Audifonos Gamer','HyperX',55000,20,4),
('Monitor 24 pulgadas','LG',85000,15,5),
('Monitor 27 pulgadas','Samsung',120000,12,5),
('Monitor Gamer','ASUS',180000,10,5);

*/


-- =====================================================
-- 7. INSERCION DE LAS 4 SUCURSALES
-- =====================================================

/*

INSERT INTO sucursales
(nombre_sucursal, provincia, canton)
VALUES
('Sucursal Liberia','Guanacaste','Liberia'),
('Sucursal Santa Cruz','Guanacaste','Santa Cruz'),
('Sucursal Nicoya','Guanacaste','Nicoya'),
('Sucursal San Jose','San Jose','San Jose');

*/


-- =====================================================
-- 8. INSERCION DE LAS 20 VENTAS
-- =====================================================

/*

INSERT INTO ventas
(fecha_venta, id_cliente, id_sucursal, metodo_pago)
VALUES
('2026-01-10',1,1,'Tarjeta'),
('2026-01-15',2,4,'Efectivo'),
('2026-02-05',3,2,'SINPE'),
('2026-02-18',4,3,'Tarjeta'),
('2026-03-08',5,1,'Efectivo'),
('2026-03-20',6,2,'SINPE'),
('2026-04-10',7,4,'Tarjeta'),
('2026-04-25',8,3,'Efectivo'),
('2026-05-12',9,1,'Tarjeta'),
('2026-05-22',10,2,'SINPE'),
('2026-06-05',1,3,'Tarjeta'),
('2026-06-18',2,4,'Efectivo'),
('2026-07-03',3,1,'SINPE'),
('2026-07-21',4,2,'Tarjeta'),
('2026-08-09',5,3,'Efectivo'),
('2026-08-24',6,4,'Tarjeta'),
('2026-09-15',7,1,'SINPE'),
('2026-10-10',8,2,'Tarjeta'),
('2026-11-20',9,3,'Efectivo'),
('2026-12-05',10,4,'Tarjeta');

*/


-- =====================================================
-- 9. INSERCION DE LOS 30 DETALLES DE VENTAS
-- =====================================================

/*

INSERT INTO detalle_ventas
(id_venta, id_producto, cantidad, precio_unitario)
VALUES
(1,1,1,450000),
(1,9,1,18000),
(2,2,1,420000),
(2,10,1,95000),
(3,3,2,125000),
(4,4,1,350000),
(4,7,1,15000),
(5,5,1,290000),
(6,6,1,650000),
(6,8,1,35000),
(7,7,3,15000),
(8,8,2,35000),
(8,12,1,55000),
(9,9,2,18000),
(10,10,1,95000),
(10,11,1,45000),
(11,11,2,45000),
(12,12,1,55000),
(12,7,2,15000),
(13,13,1,85000),
(14,14,1,120000),
(14,8,1,35000),
(15,15,1,180000),
(16,1,1,450000),
(16,10,1,95000),
(17,2,1,420000),
(18,3,2,125000),
(18,9,2,18000),
(19,4,1,350000),
(20,5,1,290000);

*/


-- =====================================================
-- 10. CONSULTAS PARA VISUALIZAR LAS TABLAS
-- =====================================================

SELECT * FROM clientes;

SELECT * FROM categorias;

SELECT * FROM productos;

SELECT * FROM sucursales;

SELECT * FROM ventas;

SELECT * FROM detalle_ventas;


-- =====================================================
-- 11. CONTEO INDIVIDUAL DE REGISTROS
-- =====================================================

SELECT COUNT(*) AS Total_Clientes
FROM clientes;

SELECT COUNT(*) AS Total_Categorias
FROM categorias;

SELECT COUNT(*) AS Total_Productos
FROM productos;

SELECT COUNT(*) AS Total_Sucursales
FROM sucursales;

SELECT COUNT(*) AS Total_Ventas
FROM ventas;

SELECT COUNT(*) AS Total_Detalles
FROM detalle_ventas;


-- =====================================================
-- 12. CONTEO GENERAL DE LAS TABLAS
-- =====================================================

SELECT 'Clientes' AS Tabla,
       COUNT(*) AS Registros
FROM clientes

UNION ALL

SELECT 'Categorias', COUNT(*)
FROM categorias

UNION ALL

SELECT 'Productos', COUNT(*)
FROM productos

UNION ALL

SELECT 'Sucursales', COUNT(*)
FROM sucursales

UNION ALL

SELECT 'Ventas', COUNT(*)
FROM ventas

UNION ALL

SELECT 'Detalle ventas', COUNT(*)
FROM detalle_ventas;


-- =====================================================
-- 13. TOTAL DE REGISTROS DE MYSQL
-- =====================================================

SELECT
    (SELECT COUNT(*) FROM clientes) +
    (SELECT COUNT(*) FROM categorias) +
    (SELECT COUNT(*) FROM productos) +
    (SELECT COUNT(*) FROM sucursales) +
    (SELECT COUNT(*) FROM ventas) +
    (SELECT COUNT(*) FROM detalle_ventas)
    AS Total_Registros;

-- Resultado esperado: 84 registros.


-- =====================================================
-- CONSULTAS UTILIZADAS EN LA MIGRACION ETL
-- VISUAL STUDIO 2022 - SSIS
-- ORIGEN ADO.NET MEDIANTE ODBC
-- =====================================================


-- =====================================================
-- 14. ETL_DIM_CLIENTE
-- =====================================================

SELECT
    id_cliente,
    nombre,
    apellido,
    correo,
    telefono,
    provincia
FROM bd_tienda_tecnologia.clientes;

-- Destino: DIM_CLIENTE.
-- Registros esperados: 10.


-- =====================================================
-- 15. ETL_DIM_PRODUCTO
-- =====================================================

SELECT
    p.id_producto,
    p.nombre_producto,
    p.marca,
    c.nombre_categoria AS categoria,
    p.precio
FROM bd_tienda_tecnologia.productos p
INNER JOIN bd_tienda_tecnologia.categorias c
    ON p.id_categoria = c.id_categoria;

-- Transformacion: union de productos y categorias.
-- Destino: DIM_PRODUCTO.
-- Registros esperados: 15.


-- =====================================================
-- 16. ETL_DIM_SUCURSAL
-- =====================================================

SELECT
    id_sucursal,
    nombre_sucursal,
    provincia,
    canton
FROM bd_tienda_tecnologia.sucursales;

-- Destino: DIM_SUCURSAL.
-- Registros esperados: 4.


-- =====================================================
-- 17. ETL_DIM_FECHA
-- CONSULTA FINAL CORREGIDA
-- =====================================================

SELECT DISTINCT
    DATE_FORMAT(fecha_venta, '%Y%m%d') AS id_fecha,
    DATE_FORMAT(fecha_venta, '%Y-%m-%d') AS fecha,
    CAST(DAY(fecha_venta) AS CHAR) AS dia,
    CAST(MONTH(fecha_venta) AS CHAR) AS mes,
    CAST(QUARTER(fecha_venta) AS CHAR) AS trimestre,
    CAST(YEAR(fecha_venta) AS CHAR) AS anio
FROM bd_tienda_tecnologia.ventas;

-- Transformaciones realizadas en Visual Studio:
-- id_fecha_conv: DT_I4
-- fecha_conv: DT_DBDATE
-- dia_conv: DT_I4
-- mes_conv: DT_I4
-- trimestre_conv: DT_I4
-- anio_conv: DT_I4

-- Destino: DIM_FECHA.
-- Registros esperados: 20.


-- =====================================================
-- 18. ETL_HECHO_VENTAS
-- =====================================================

SELECT
    d.id_detalle,
    v.id_venta,
    v.id_cliente,
    d.id_producto,
    v.id_sucursal,
    DATE_FORMAT(v.fecha_venta, '%Y%m%d') AS id_fecha,
    d.cantidad,
    d.precio_unitario,
    CAST(
        d.cantidad * d.precio_unitario
        AS DECIMAL(18,2)
    ) AS total_venta,
    v.metodo_pago
FROM bd_tienda_tecnologia.detalle_ventas d
INNER JOIN bd_tienda_tecnologia.ventas v
    ON d.id_venta = v.id_venta;

-- Transformacion:
-- Union entre ventas y detalle_ventas.
-- Calculo del importe total.
-- Conversion de id_fecha a DT_I4 en SSIS.
-- Alias de conversion: id_fecha_conv.

-- Destino: HECHO_VENTAS.
-- Registros esperados: 30.


-- =====================================================
-- CONSULTAS DE VALIDACION
-- =====================================================


-- =====================================================
-- 19. VALIDACION DE REGISTROS PARA EL DATA WAREHOUSE
-- =====================================================

SELECT 'DIM_CLIENTE' AS Tabla,
       COUNT(*) AS Registros
FROM clientes

UNION ALL

SELECT 'DIM_PRODUCTO', COUNT(*)
FROM productos

UNION ALL

SELECT 'DIM_SUCURSAL', COUNT(*)
FROM sucursales

UNION ALL

SELECT 'DIM_FECHA', COUNT(DISTINCT fecha_venta)
FROM ventas

UNION ALL

SELECT 'HECHO_VENTAS', COUNT(*)
FROM detalle_ventas;


-- =====================================================
-- 20. VALIDACION DEL TOTAL DE VENTAS
-- =====================================================

SELECT
    COUNT(*) AS Total_Detalles,
    SUM(cantidad) AS Unidades_Vendidas,
    SUM(cantidad * precio_unitario) AS Total_Ventas
FROM detalle_ventas;

-- Resultados comprobados:
-- Total_Detalles: 30
-- Unidades_Vendidas: 39
-- Total_Ventas: 5405000.00


-- =====================================================
-- CONSULTAS ANALITICAS ADICIONALES
-- OPCIONALES
-- =====================================================


-- =====================================================
-- 21. VENTAS POR CATEGORIA
-- =====================================================

SELECT
    c.nombre_categoria AS Categoria,
    SUM(d.cantidad) AS Unidades_Vendidas,
    SUM(d.cantidad * d.precio_unitario) AS Total_Ventas
FROM detalle_ventas d
INNER JOIN productos p
    ON d.id_producto = p.id_producto
INNER JOIN categorias c
    ON p.id_categoria = c.id_categoria
GROUP BY c.nombre_categoria
ORDER BY Total_Ventas DESC;


-- =====================================================
-- 22. VENTAS POR SUCURSAL
-- =====================================================

SELECT
    s.nombre_sucursal,
    SUM(d.cantidad) AS Unidades_Vendidas,
    SUM(d.cantidad * d.precio_unitario) AS Total_Ventas
FROM detalle_ventas d
INNER JOIN ventas v
    ON d.id_venta = v.id_venta
INNER JOIN sucursales s
    ON v.id_sucursal = s.id_sucursal
GROUP BY s.nombre_sucursal
ORDER BY Total_Ventas DESC;


-- =====================================================
-- 23. VENTAS POR TRIMESTRE
-- =====================================================

SELECT
    YEAR(v.fecha_venta) AS Anio,
    QUARTER(v.fecha_venta) AS Trimestre,
    SUM(d.cantidad * d.precio_unitario) AS Total_Ventas
FROM detalle_ventas d
INNER JOIN ventas v
    ON d.id_venta = v.id_venta
GROUP BY
    YEAR(v.fecha_venta),
    QUARTER(v.fecha_venta)
ORDER BY Anio, Trimestre;


-- =====================================================
-- 24. VENTAS POR CLIENTE
-- =====================================================

SELECT
    c.id_cliente,
    c.nombre,
    c.apellido,
    SUM(d.cantidad * d.precio_unitario) AS Total_Ventas
FROM detalle_ventas d
INNER JOIN ventas v
    ON d.id_venta = v.id_venta
INNER JOIN clientes c
    ON v.id_cliente = c.id_cliente
GROUP BY
    c.id_cliente,
    c.nombre,
    c.apellido
ORDER BY Total_Ventas DESC;


-- =====================================================
-- 25. PRODUCTOS MAS VENDIDOS
-- =====================================================

SELECT
    p.id_producto,
    p.nombre_producto,
    SUM(d.cantidad) AS Unidades_Vendidas,
    SUM(d.cantidad * d.precio_unitario) AS Total_Ventas
FROM detalle_ventas d
INNER JOIN productos p
    ON d.id_producto = p.id_producto
GROUP BY
    p.id_producto,
    p.nombre_producto
ORDER BY Unidades_Vendidas DESC;


-- =====================================================
-- 26. VENTAS POR METODO DE PAGO
-- =====================================================

SELECT
    v.metodo_pago,
    COUNT(DISTINCT v.id_venta) AS Cantidad_Ventas,
    SUM(d.cantidad * d.precio_unitario) AS Total_Ventas
FROM ventas v
INNER JOIN detalle_ventas d
    ON v.id_venta = d.id_venta
GROUP BY v.metodo_pago
ORDER BY Total_Ventas DESC;


-- =====================================================
-- RESULTADOS FINALES DEL PROYECTO
-- =====================================================

-- Clientes: 10
-- Categorias: 5
-- Productos: 15
-- Sucursales: 4
-- Ventas: 20
-- Detalles de ventas: 30

-- Total de registros de MySQL: 84
-- Total de registros del Data Warehouse: 79
-- Unidades vendidas: 39
-- Total de ventas: 5405000.00 colones
-- Diferencia entre MySQL y SQL Server: 0

-- Migracion realizada mediante Visual Studio 2022.
-- Herramienta ETL: Integration Services (SSIS).
-- Conexion: ADO.NET mediante ODBC.

-- =====================================================
-- FIN DEL SCRIPT MYSQL
-- =====================================================