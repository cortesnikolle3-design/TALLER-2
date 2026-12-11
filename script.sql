CREATE DATABASE IF NOT EXISTS mareaAlta;
USE mareaAlta;

CREATE TABLE Ubicacion (
    id_ubicacion INT PRIMARY KEY AUTO_INCREMENT,
    tipo_ubicacion VARCHAR(50),
    nombre_ubicacion VARCHAR(100) NOT NULL
);

CREATE TABLE Hogares (
    id_hogar INT PRIMARY KEY AUTO_INCREMENT,
    nombre_representante VARCHAR(150) NOT NULL,
    identificacion VARCHAR(20) NOT NULL,
    numero_integrantes INT NOT NULL,
    fecha_registro DATE NOT NULL,
    id_ubicacion INT,
    FOREIGN KEY (id_ubicacion) REFERENCES Ubicacion(id_ubicacion)
);

CREATE TABLE Reporte_Necesidad (
    id_reporte INT PRIMARY KEY AUTO_INCREMENT,
    id_hogar INT,
    cantidad_destinada INT,
    urgencia VARCHAR(50),
    fecha DATE,
    FOREIGN KEY (id_hogar) REFERENCES Hogares(id_hogar)
);

CREATE TABLE Donacion (
    id_donacion INT PRIMARY KEY AUTO_INCREMENT,
    fecha_donacion DATE,
    nombre_representante VARCHAR(150) NOT NULL,
    tipo_donacion VARCHAR(20)
);

CREATE TABLE Movimiento_inventario (
    id_movimiento INT PRIMARY KEY AUTO_INCREMENT,
    id_tipo_donacion INT,
    cantidad INT,
    entrada_salida_donacion VARCHAR(20),
    fecha_movimiento DATE
);

CREATE TABLE Entrega (
    id_entrega INT PRIMARY KEY AUTO_INCREMENT,
    id_hogar INT,
    id_movimiento INT,
    fecha_entrega DATE,
    fecha_registro DATE,
    usuario_representante VARCHAR(150) NOT NULL,
    FOREIGN KEY (id_hogar) REFERENCES Hogares(id_hogar),
    FOREIGN KEY (id_movimiento) REFERENCES Movimiento_inventario(id_movimiento)
);
