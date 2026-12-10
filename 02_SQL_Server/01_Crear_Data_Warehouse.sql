-- Ejecutar una sola vez en una instancia nueva de SQL Server.
CREATE DATABASE DW_TIENDA_TECNOLOGIA;
GO
USE DW_TIENDA_TECNOLOGIA;
GO
CREATE TABLE DIM_CLIENTE (
 id_cliente INT PRIMARY KEY, nombre NVARCHAR(100) NOT NULL,
 apellido NVARCHAR(100) NOT NULL, correo NVARCHAR(100),
 telefono NVARCHAR(20), provincia NVARCHAR(50)
);
CREATE TABLE DIM_PRODUCTO (
 id_producto INT PRIMARY KEY, nombre_producto NVARCHAR(100) NOT NULL,
 marca NVARCHAR(50), categoria NVARCHAR(100) NOT NULL, precio DECIMAL(12,2) NOT NULL
);
CREATE TABLE DIM_SUCURSAL (
 id_sucursal INT PRIMARY KEY, nombre_sucursal NVARCHAR(100) NOT NULL,
 provincia NVARCHAR(50), canton NVARCHAR(50)
);
CREATE TABLE DIM_FECHA (
 id_fecha INT PRIMARY KEY, fecha DATE NOT NULL UNIQUE,
 dia INT NOT NULL, mes INT NOT NULL, trimestre INT NOT NULL, anio INT NOT NULL
);
CREATE TABLE HECHO_VENTAS (
 id_detalle INT PRIMARY KEY, id_venta INT NOT NULL,
 id_cliente INT NOT NULL, id_producto INT NOT NULL,
 id_sucursal INT NOT NULL, id_fecha INT NOT NULL,
 cantidad INT NOT NULL, precio_unitario DECIMAL(12,2) NOT NULL,
 total_venta DECIMAL(18,2) NOT NULL, metodo_pago NVARCHAR(50),
 FOREIGN KEY (id_cliente) REFERENCES DIM_CLIENTE(id_cliente),
 FOREIGN KEY (id_producto) REFERENCES DIM_PRODUCTO(id_producto),
 FOREIGN KEY (id_sucursal) REFERENCES DIM_SUCURSAL(id_sucursal),
 FOREIGN KEY (id_fecha) REFERENCES DIM_FECHA(id_fecha)
);
SELECT name AS Tablas FROM sys.tables ORDER BY name;
