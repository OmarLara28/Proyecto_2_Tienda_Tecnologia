-- Datos ficticios. Ejecutar una sola vez sobre las tablas vacias.
USE BD_TIENDA_TECNOLOGIA;
INSERT INTO clientes (nombre,apellido,correo,telefono,provincia) VALUES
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
INSERT INTO categorias (nombre_categoria,descripcion) VALUES
('Celulares','Telefonos inteligentes'),('Computadoras','Computadoras portatiles'),
('Accesorios','Accesorios tecnologicos'),('Audio','Audifonos y parlantes'),
('Monitores','Pantallas para computadoras');
INSERT INTO productos (nombre_producto,marca,precio,stock,id_categoria) VALUES
('iPhone 16','Apple',450000,25,1),('Galaxy S25','Samsung',420000,30,1),
('Redmi Note 14','Xiaomi',125000,40,1),('Laptop Pavilion','HP',350000,20,2),
('Laptop IdeaPad','Lenovo',290000,18,2),('MacBook Air','Apple',650000,10,2),
('Mouse inalambrico','Logitech',15000,50,3),('Teclado mecanico','Redragon',35000,35,3),
('Cargador USB-C','Samsung',18000,45,3),('AirPods','Apple',95000,25,4),
('Parlante Bluetooth','JBL',45000,30,4),('Audifonos Gamer','HyperX',55000,20,4),
('Monitor 24 pulgadas','LG',85000,15,5),('Monitor 27 pulgadas','Samsung',120000,12,5),
('Monitor Gamer','ASUS',180000,10,5);
INSERT INTO sucursales (nombre_sucursal,provincia,canton) VALUES
('Sucursal Liberia','Guanacaste','Liberia'),('Sucursal Santa Cruz','Guanacaste','Santa Cruz'),
('Sucursal Nicoya','Guanacaste','Nicoya'),('Sucursal San Jose','San Jose','San Jose');
INSERT INTO ventas (fecha_venta,id_cliente,id_sucursal,metodo_pago) VALUES
('2026-01-10',1,1,'Tarjeta'),('2026-01-15',2,4,'Efectivo'),
('2026-02-05',3,2,'SINPE'),('2026-02-18',4,3,'Tarjeta'),
('2026-03-08',5,1,'Efectivo'),('2026-03-20',6,2,'SINPE'),
('2026-04-10',7,4,'Tarjeta'),('2026-04-25',8,3,'Efectivo'),
('2026-05-12',9,1,'Tarjeta'),('2026-05-22',10,2,'SINPE'),
('2026-06-05',1,3,'Tarjeta'),('2026-06-18',2,4,'Efectivo'),
('2026-07-03',3,1,'SINPE'),('2026-07-21',4,2,'Tarjeta'),
('2026-08-09',5,3,'Efectivo'),('2026-08-24',6,4,'Tarjeta'),
('2026-09-15',7,1,'SINPE'),('2026-10-10',8,2,'Tarjeta'),
('2026-11-20',9,3,'Efectivo'),('2026-12-05',10,4,'Tarjeta');
INSERT INTO detalle_ventas (id_venta,id_producto,cantidad,precio_unitario) VALUES
(1,1,1,450000),(1,9,1,18000),(2,2,1,420000),(2,10,1,95000),
(3,3,2,125000),(4,4,1,350000),(4,7,1,15000),(5,5,1,290000),
(6,6,1,650000),(6,8,1,35000),(7,7,3,15000),(8,8,2,35000),
(8,12,1,55000),(9,9,2,18000),(10,10,1,95000),(10,11,1,45000),
(11,11,2,45000),(12,12,1,55000),(12,7,2,15000),(13,13,1,85000),
(14,14,1,120000),(14,8,1,35000),(15,15,1,180000),(16,1,1,450000),
(16,10,1,95000),(17,2,1,420000),(18,3,2,125000),(18,9,2,18000),
(19,4,1,350000),(20,5,1,290000);
SELECT 'Clientes' AS Tabla, COUNT(*) AS Registros FROM clientes
UNION ALL SELECT 'Categorias', COUNT(*) FROM categorias
UNION ALL SELECT 'Productos', COUNT(*) FROM productos
UNION ALL SELECT 'Sucursales', COUNT(*) FROM sucursales
UNION ALL SELECT 'Ventas', COUNT(*) FROM ventas
UNION ALL SELECT 'Detalle ventas', COUNT(*) FROM detalle_ventas;
