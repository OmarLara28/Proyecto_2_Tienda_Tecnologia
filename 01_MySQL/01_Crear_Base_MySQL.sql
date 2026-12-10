-- Ejecutar una sola vez en una instancia nueva de MySQL.
CREATE DATABASE BD_TIENDA_TECNOLOGIA;
USE BD_TIENDA_TECNOLOGIA;

CREATE TABLE clientes (
 id_cliente INT AUTO_INCREMENT PRIMARY KEY,
 nombre VARCHAR(100) NOT NULL,
 apellido VARCHAR(100) NOT NULL,
 correo VARCHAR(100), telefono VARCHAR(20), provincia VARCHAR(50)
);
CREATE TABLE categorias (
 id_categoria INT AUTO_INCREMENT PRIMARY KEY,
 nombre_categoria VARCHAR(100) NOT NULL, descripcion VARCHAR(200)
);
CREATE TABLE productos (
 id_producto INT AUTO_INCREMENT PRIMARY KEY,
 nombre_producto VARCHAR(100) NOT NULL, marca VARCHAR(50),
 precio DECIMAL(12,2) NOT NULL, stock INT NOT NULL, id_categoria INT NOT NULL,
 FOREIGN KEY (id_categoria) REFERENCES categorias(id_categoria)
);
CREATE TABLE sucursales (
 id_sucursal INT AUTO_INCREMENT PRIMARY KEY,
 nombre_sucursal VARCHAR(100) NOT NULL, provincia VARCHAR(50), canton VARCHAR(50)
);
CREATE TABLE ventas (
 id_venta INT AUTO_INCREMENT PRIMARY KEY,
 fecha_venta DATE NOT NULL, id_cliente INT NOT NULL, id_sucursal INT NOT NULL,
 metodo_pago VARCHAR(50),
 FOREIGN KEY (id_cliente) REFERENCES clientes(id_cliente),
 FOREIGN KEY (id_sucursal) REFERENCES sucursales(id_sucursal)
);
CREATE TABLE detalle_ventas (
 id_detalle INT AUTO_INCREMENT PRIMARY KEY,
 id_venta INT NOT NULL, id_producto INT NOT NULL,
 cantidad INT NOT NULL, precio_unitario DECIMAL(12,2) NOT NULL,
 FOREIGN KEY (id_venta) REFERENCES ventas(id_venta),
 FOREIGN KEY (id_producto) REFERENCES productos(id_producto)
);
SHOW TABLES;
