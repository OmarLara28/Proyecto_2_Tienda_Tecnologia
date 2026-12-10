# Evidencias del proyecto ETL

Selección de 21 capturas del desarrollo y las pruebas. Las capturas se recortaron para excluir elementos personales y se conservaron los resultados originales. La numeración corresponde al respaldo del proceso completo.

## Capturas

- [03 Insercion y Conteo Registros](03_Insercion_y_Conteo_Registros.png)
- [09 Creacion Data Warehouse](09_Creacion_Data_Warehouse.png)
- [12 Diagrama Modelo Estrella](12_Diagrama_Modelo_Estrella.png)
- [45 Conexion MySQL SSIS Exitosa](45_Conexion_MySQL_SSIS_Exitosa.png)
- [56 Conexion SQL Server SSIS Exitosa](56_Conexion_SQL_Server_SSIS_Exitosa.png)
- [73 Conexion ADO NET Exitosa](73_Conexion_ADO_NET_Exitosa.png)
- [84 Migracion DIM CLIENTE Exitosa](84_Migracion_DIM_CLIENTE_Exitosa.png)
- [92 Migracion DIM PRODUCTO Exitosa](92_Migracion_DIM_PRODUCTO_Exitosa.png)
- [100 Migracion DIM SUCURSAL Exitosa](100_Migracion_DIM_SUCURSAL_Exitosa.png)
- [116 Tipos Conversion Correctos](116_Tipos_Conversion_Correctos.png)
- [120 Migracion DIM FECHA Exitosa](120_Migracion_DIM_FECHA_Exitosa.png)
- [125 Conversion id fecha HECHO VENTAS](125_Conversion_id_fecha_HECHO_VENTAS.png)
- [131 Migracion HECHO VENTAS Exitosa](131_Migracion_HECHO_VENTAS_Exitosa.png)
- [133 Comparacion Final MySQL](133_Comparacion_Final_MySQL.png)
- [135 Flujo Control Secuencial](135_Flujo_Control_Secuencial.png)
- [138 Configuracion SQL Limpieza](138_Configuracion_SQL_Limpieza.png)
- [140 Respaldo Data Warehouse Exitoso](140_Respaldo_Data_Warehouse_Exitoso.png)
- [141 Ejecucion Completa ETL Parte 1](141_Ejecucion_Completa_ETL_Parte_1.png)
- [142 Ejecucion Completa ETL Parte 2](142_Ejecucion_Completa_ETL_Parte_2.png)
- [143 Validacion Definitiva ETL](143_Validacion_Definitiva_ETL.png)
- [144 Comprobacion Final Integridad](144_Comprobacion_Final_Integridad.png)

## Resultado comprobado

- 79 filas cargadas en cinco tablas del Data Warehouse.
- 30 detalles de ventas, 39 unidades y 5.405.000 de importe total tanto en MySQL como en SQL Server.
- Ejecución completa de las seis tareas del paquete.
- 0 importes de venta incorrectos según la consulta de comprobación.

Las advertencias de posible truncamiento no impidieron la ejecución. Los recuentos y totales no demuestran por sí solos la igualdad de todos los campos de texto.
