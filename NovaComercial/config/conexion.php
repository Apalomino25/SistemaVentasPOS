<?php
$host = getenv('NOVACOMERCIAL_DB_HOST') ?: 'localhost';
$dbname = getenv('NOVACOMERCIAL_DB_NAME') ?: 'novacomercial_demo';
$user = getenv('NOVACOMERCIAL_DB_USER') ?: 'root';
$password = getenv('NOVACOMERCIAL_DB_PASSWORD') ?: ''; // En XAMPP local, root suele no tener contraseña.

try {
    $conn = new PDO(
        "mysql:host=$host;dbname=$dbname;charset=utf8mb4",
        $user,
        $password,
        [PDO::ATTR_ERRMODE => PDO::ERRMODE_EXCEPTION]
    );
} catch (PDOException $e) {
    http_response_code(500);
    exit('No se pudo conectar a la base novacomercial_demo. Revise config/conexion.php y ejecute database_schema_simple.sql.');
}
?>
