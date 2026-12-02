<?php
// Conexión a la base de datos.
// En Railway usa las variables MYSQLHOST, MYSQLUSER, etc.
// En tu PC (XAMPP) usa los valores por defecto de abajo.
$host     = getenv('MYSQLHOST')     ?: 'localhost';
$user     = getenv('MYSQLUSER')     ?: 'root';
$password = getenv('MYSQLPASSWORD') ?: '';
$db       = getenv('MYSQLDATABASE') ?: 'academia';
$port     = (int)(getenv('MYSQLPORT') ?: 3306);

$con = mysqli_connect($host, $user, $password, $db, $port)
    or die("Problemas al conectar");
mysqli_set_charset($con, "utf8mb4");
