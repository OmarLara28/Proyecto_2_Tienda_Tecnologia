# Validación del proceso ETL

Se ejecutó el paquete SSIS completo con una carga de reemplazo sobre el Data Warehouse de prueba. Las seis tareas finalizaron correctamente. Después de la recarga, las consultas en SQL Server mostraron los siguientes resultados:

| Tabla de destino | Registros obtenidos |
|---|---:|
| DIM_CLIENTE | 10 |
| DIM_PRODUCTO | 15 |
| DIM_SUCURSAL | 4 |
| DIM_FECHA | 20 |
| HECHO_VENTAS | 30 |
| Total | 79 |

## Comparación de ventas

| Indicador | MySQL | SQL Server | Diferencia |
|---|---:|---:|---:|
| Detalles de ventas | 30 | 30 | 0 |
| Unidades vendidas | 39 | 39 | 0 |
| Total de ventas (CRC) | 5405000.00 | 5405000.00 | 0.00 |

La comprobación de importes incorrectos devolvió 0. No se observaron infracciones de restricciones en la salida mostrada de `DBCC CHECKCONSTRAINTS`.

## Observaciones

- Las advertencias de posible truncamiento no impidieron la ejecución. La igualdad de cantidades y totales no demuestra por sí sola que todos los textos sean idénticos entre origen y destino.
- Los scripts de esta carpeta son consultas de comprobación, no modifican los registros. Incluyen un recuento consolidado adicional para MySQL que permite repetir la comparación de las dimensiones.
- El paquete ETL realiza una limpieza previa de las tablas de destino; usar únicamente en el entorno de prueba y con respaldo. Cada integrante debe configurar sus conexiones locales y sus credenciales sin publicarlas.
