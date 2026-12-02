-- Base de datos del proyecto (Academia Triunfadores)
-- En Railway la base ya viene creada (se llama "railway"): ejecuta desde la línea CREATE TABLE.
-- En XAMPP (phpMyAdmin) ejecuta todo el archivo.

CREATE DATABASE IF NOT EXISTS academia CHARACTER SET utf8mb4;
USE academia;

CREATE TABLE IF NOT EXISTS academia (
  id INT AUTO_INCREMENT PRIMARY KEY,
  usuario VARCHAR(50) NOT NULL,
  password VARCHAR(100) NOT NULL
);

CREATE TABLE IF NOT EXISTS datos (
  nombres VARCHAR(100),
  direccion VARCHAR(150),
  correo VARCHAR(100),
  comentarios TEXT
);

-- Usuario de prueba para el login (cámbialo)
INSERT INTO academia (usuario, password) VALUES ('admin', 'admin123');
