<?php
require __DIR__ . '/config.php';

mysqli_query($con, "CREATE TABLE IF NOT EXISTS academia (
  id INT AUTO_INCREMENT PRIMARY KEY,
  usuario VARCHAR(50) NOT NULL,
  password VARCHAR(100) NOT NULL
)");
mysqli_query($con, "CREATE TABLE IF NOT EXISTS datos (
  nombres VARCHAR(100),
  direccion VARCHAR(150),
  correo VARCHAR(100),
  comentarios TEXT
)");

$n = mysqli_fetch_row(mysqli_query($con, "SELECT COUNT(*) FROM academia"))[0];
if ($n == 0) {
    mysqli_query($con, "INSERT INTO academia (usuario, password) VALUES ('admin', 'admin123')");
}
echo "Tablas listas";
