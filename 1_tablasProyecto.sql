DROP TABLE IF EXISTS LineasAlquiler;
DROP TABLE IF EXISTS Pagos;
DROP TABLE IF EXISTS Reservas;
DROP TABLE IF EXISTS Salas;
DROP TABLE IF EXISTS Instrumentos;
DROP TABLE IF EXISTS Clientes;
DROP TABLE IF EXISTS Gestores;
DROP TABLE IF EXISTS Usuarios;

CREATE TABLE Usuarios (
    id INT PRIMARY KEY AUTO_INCREMENT,
    email VARCHAR(255) UNIQUE NOT NULL,
    contrasena VARCHAR(255) NOT NULL,
    telefono VARCHAR(20) NOT NULL
);

CREATE TABLE Gestores (
    usuarioId INT PRIMARY KEY,
    FOREIGN KEY (usuarioId) REFERENCES Usuarios(id)
        ON DELETE CASCADE
        ON UPDATE CASCADE
);

CREATE TABLE Clientes (
    usuarioId INT PRIMARY KEY,
    nombre VARCHAR(255) NOT NULL,
    FOREIGN KEY (usuarioId) REFERENCES Usuarios(id)
        ON DELETE CASCADE
        ON UPDATE CASCADE
);

CREATE TABLE Salas (
    id INT PRIMARY KEY AUTO_INCREMENT,
    nombre VARCHAR(255) UNIQUE NOT NULL,
    capacidad INT NOT NULL CHECK (capacidad > 0),
    precioHora DECIMAL(10, 2) NOT NULL CHECK (precioHora >= 0),
    gestorId INT NOT NULL,
    FOREIGN KEY (gestorId) REFERENCES Gestores(usuarioId)
        ON DELETE RESTRICT
        ON UPDATE CASCADE
);

CREATE TABLE Reservas (
    id INT PRIMARY KEY AUTO_INCREMENT,
    fechaInicio DATETIME NOT NULL,
    fechaFin DATETIME NOT NULL,
    n_Persona INT NOT NULL CHECK (n_Persona > 0),
    precioSala DECIMAL(10, 2) NOT NULL CHECK (precioSala >= 0),
    fechaHoraCancelacion DATETIME,
    fechaConfirmacion DATETIME,
    clienteId INT NOT NULL,
    salaId INT NOT NULL,
    FOREIGN KEY (clienteId) REFERENCES Clientes(usuarioId)
        ON DELETE RESTRICT
        ON UPDATE CASCADE,
    FOREIGN KEY (salaId) REFERENCES Salas(id)
        ON DELETE RESTRICT
        ON UPDATE CASCADE,
    CHECK (fechaFin > fechaInicio),
    CHECK (NOT (fechaHoraCancelacion IS NOT NULL AND fechaConfirmacion IS NOT NULL))
);

CREATE TABLE Pagos (
    id INT PRIMARY KEY AUTO_INCREMENT,
    fecha DATETIME NOT NULL,
    reservaId INT NOT NULL UNIQUE,
    FOREIGN KEY (reservaId) REFERENCES Reservas(id)
        ON DELETE CASCADE
        ON UPDATE CASCADE
);

CREATE TABLE Instrumentos (
    id INT PRIMARY KEY AUTO_INCREMENT,
    nombre VARCHAR(255) NOT NULL,
    categoria VARCHAR(100) NOT NULL,
    precioInstrumento DECIMAL(10, 2) NOT NULL CHECK (precioInstrumento >= 0)
);

CREATE TABLE LineasAlquiler (
    id INT PRIMARY KEY AUTO_INCREMENT,
    cantidad INT NOT NULL CHECK (cantidad > 0),
    precioLineaAlquiler DECIMAL(10, 2) NOT NULL CHECK (precioLineaAlquiler >= 0),
    reservaId INT NOT NULL,
    instrumentoId INT NOT NULL,
    FOREIGN KEY (reservaId) REFERENCES Reservas(id)
        ON DELETE CASCADE
        ON UPDATE CASCADE,
    FOREIGN KEY (instrumentoId) REFERENCES Instrumentos(id)
        ON DELETE RESTRICT
        ON UPDATE CASCADE,
    UNIQUE (reservaId, instrumentoId)
);