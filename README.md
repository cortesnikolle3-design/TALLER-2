# Marea Alta - Base de datos de donaciones

Base de datos en MariaDB/MySQL para gestionar el registro de hogares, sus necesidades, las donaciones recibidas y las entregas realizadas.

## Integrantes

- Valery Nikolle Torres Cortes
- Valentina Angulo Garcés

## Contenido del repositorio

- `script.sql`: script con la creación de la base de datos `mareaAlta` y sus tablas.

## Tablas

| Tabla | Descripción |
|-------|-------------|
| `Ubicacion` | Ubicaciones donde se encuentran los hogares (tipo y nombre). |
| `Hogares` | Hogares registrados (representante, identificación, número de integrantes, fecha de registro y ubicación). |
| `Reporte_Necesidad` | Necesidades reportadas por cada hogar, con cantidad, urgencia y fecha. |
| `Donacion` | Donaciones recibidas (fecha, representante y tipo de donación). |
| `Movimiento_inventario` | Entradas y salidas del inventario de donaciones. |
| `Entrega` | Entregas realizadas a los hogares, asociadas a un movimiento de inventario. |

## Requisitos

- MariaDB o MySQL instalado
- Acceso desde la terminal (cmd)

## Cómo ejecutar el script

1. Abre el cmd y entra a MariaDB:

   ```
   mysql -u root -p
   ```

2. Ejecuta el script:

   ```
   source ruta/al/archivo/script.sql
   ```

3. Verifica que se creó todo:

   ```sql
   USE mareaAlta;
   SHOW TABLES;
   ```

## Materia

Proyecto académico de Bases de Datos - Universidad del Valle.
