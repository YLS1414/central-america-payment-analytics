# Central America Payment Analytics — guía v1.0

Proyecto de portafolio profesional con 100.000 transacciones sintéticas, cinco países de Centroamérica y cuatro páginas de análisis. No contiene datos de clientes ni de empleadores; los objetivos son ficticios.

## Explorar el proyecto

- [Resumen y capturas](README.md)
- [Informe Power BI](power-bi/README.md)
- [Requerimientos y reglas](docs/02-requirements-and-rules.md)
- [Diccionario KPI](docs/04-kpi-dictionary.md)
- [Reconstrucción SQL](sql/README.md)
- [36 medidas DAX](dax/measures.md)
- [Validación SQL y DAX](qa/sql-dax-export-review.md)

Para abrir el informe usa Power BI Desktop. Para actualizar los datos, crea una base de laboratorio vacía y ejecuta los scripts de reconstrucción siguiendo el README de SQL. Los archivos reproducen los registros sintéticos exactos, no el generador aleatorio original.

La reconstrucción y la auditoría fueron ejecutadas por el propietario en SQL Server 2025: 100.000 IDs únicos, 0 filas inválidas, 4 objetivos activos. Las pruebas funcionales y la actualización de datos fueron confirmadas por el propietario. No se midió formalmente el tiempo de respuesta interactivo ni se verificó exhaustivamente cada caso límite en ejecución.
