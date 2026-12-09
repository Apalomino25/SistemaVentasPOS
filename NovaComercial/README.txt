NOVACOMERCIAL — PROYECTO DE DEMOSTRACION

Base de datos: novacomercial_demo
Motor: MySQL/MariaDB

Instalacion:
1. Copie la carpeta NovaComercial a la carpeta publica de su servidor local (por ejemplo htdocs en XAMPP).
2. Abra phpMyAdmin, seleccione Importar y ejecute database_schema_simple.sql. El script crea la base novacomercial_demo, las tablas y registros ficticios.
3. Revise config/conexion.php. Por defecto usa localhost, usuario root y contraseña vacia, comun en XAMPP. Puede configurar NOVACOMERCIAL_DB_HOST, NOVACOMERCIAL_DB_NAME, NOVACOMERCIAL_DB_USER y NOVACOMERCIAL_DB_PASSWORD como variables de entorno.
4. Abra http://localhost/NovaComercial/ en el navegador.

Acceso de demostracion:
Usuario: admin
Clave: NovaDemo2026!

Los nombres, documentos, telefonos, productos, compras y ventas del SQL son datos inventados. El software conserva internamente los nombres de tablas y campos que requiere su codigo, pero utiliza una base de datos independiente. No conecte esta demo a la base del proyecto original.
