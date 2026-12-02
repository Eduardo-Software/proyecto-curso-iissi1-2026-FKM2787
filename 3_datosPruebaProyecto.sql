-- 1. Usuarios (gestor1 y cliente1)
INSERT INTO Usuarios (email, contrasena, telefono) VALUES
('admin@estudio.com', 'hash_password_1', '600111222'),
('laura@gmail.com', 'hash_password_2', '699888777');

INSERT INTO Gestores (usuarioId) VALUES (1);
INSERT INTO Clientes (usuarioId, nombre) VALUES (2, 'Laura Gómez');

-- 2. Sala e Instrumento (sala1 e instrumento1)
INSERT INTO Salas (nombre, capacidad, precioHora, gestorId) VALUES
('Sala Acústica A', 6, 20.00, 1);

INSERT INTO Instrumentos (nombre, categoria, precioInstrumento) VALUES
('Fender Stratocaster', 'Guitarra Eléctrica', 15.00);

-- 3. Reserva (reserva1)
INSERT INTO Reservas (
    fechaInicio, fechaFin, n_Persona, precioSala,
    fechaHoraCancelacion, fechaConfirmacion, clienteId, salaId
) VALUES (
    '2026-12-10 10:00:00', '2026-12-10 12:00:00', 4, 40.00,
    NULL, '2026-12-03 09:15:00', 2, 1
);

-- 4. Línea de alquiler y Pago (lineaAlquiler1 y pago1)
INSERT INTO LineasAlquiler (cantidad, precioLineaAlquiler, reservaId, instrumentoId) VALUES
(1, 15.00, 1, 1);

INSERT INTO Pagos (fecha, reservaId) VALUES
('2026-12-03 09:20:00', 1);

-- 5. Consulta de verificación (debe devolver estado = 'Confirmado' y precioTotal = 55.00)
SELECT
    id,
    estado_reserva(id) AS estado,
    precio_total_reserva(id) AS precioTotal
FROM Reservas;