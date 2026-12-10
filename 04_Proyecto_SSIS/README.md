# Proyecto SSIS – Tienda de tecnología

## Requisitos y configuración local
- Visual Studio 2022 con SQL Server Integration Services Projects.
- MySQL con la base `bd_tienda_tecnologia` y los datos de prueba del repositorio.
- MySQL Connector/ODBC Unicode de 64 bits y DSN de sistema `MYSQL_TIENDA_TECNOLOGIA`.
- SQL Server con la base `DW_TIENDA_TECNOLOGIA` y Microsoft OLE DB Driver 19.
- Abrir `ETL_TIENDA_TECNOLOGIA.sln` y ajustar las conexiones a la instalación local. Ingresar las credenciales propias en el entorno local; no guardarlas ni publicarlas. El proyecto y el paquete usan DontSaveSensitive.

## Ejecución
**Solo en la base de prueba y con respaldo previo.** El paquete empieza eliminando los registros de las cinco tablas del Data Warehouse antes de recargarlos. Si una carga posterior falla, el destino puede quedar incompleto. No ejecutar en una base de producción. Verificar el origen y el destino antes de iniciar.

Resultados esperados con los datos de prueba originales: 10 clientes, 15 productos, 4 sucursales, 20 fechas, 30 detalles de ventas; 39 unidades y 5 405 000 de importe total.

La copia para publicación fue revisada estáticamente; no se ha probado su ejecución en Visual Studio después de retirar los metadatos personales.
