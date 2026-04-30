CREATE DATABASE multiservicios_map;
USE multiservicios_map;

CREATE TABLE contratistas (
    id_carnet VARCHAR(50) PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    email VARCHAR(100),
    contacto VARCHAR(20),
    trabajo VARCHAR(100),
    estado ENUM('ACTIVO', 'INACTIVO') DEFAULT 'ACTIVO',
    rh VARCHAR(5),
    foto_url VARCHAR(255) DEFAULT 'https://via.placeholder.com/150'
);

CREATE TABLE resenas (
    id INT AUTO_INCREMENT PRIMARY KEY,
    id_carnet VARCHAR(50),
    comentario TEXT,
    estrellas INT,
    fecha TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (id_carnet) REFERENCES contratistas(id_carnet) ON DELETE CASCADE
);