DELIMITER //

-- 1. Función para /estado (Pendiente, Confirmado o Cancelado)
CREATE FUNCTION estado_reserva(p_id INT) RETURNS VARCHAR(20)
BEGIN
    DECLARE v_cancel DATETIME;
    DECLARE v_conf DATETIME;

    SELECT fechaHoraCancelacion, fechaConfirmacion INTO v_cancel, v_conf
    FROM Reservas WHERE id = p_id;

    IF v_cancel IS NOT NULL THEN RETURN 'Cancelado';
    ELSEIF v_conf IS NOT NULL THEN RETURN 'Confirmado';
    ELSE RETURN 'Pendiente';
    END IF;
END //

-- 2. Función para /precioTotal (precioSala + suma de líneas)
CREATE FUNCTION precio_total_reserva(p_id INT) RETURNS DECIMAL(10, 2)
BEGIN
    DECLARE v_sala DECIMAL(10, 2);
    DECLARE v_lineas DECIMAL(10, 2);

    SELECT precioSala INTO v_sala FROM Reservas WHERE id = p_id;
    SELECT COALESCE(SUM(precioLineaAlquiler), 0) INTO v_lineas FROM LineasAlquiler WHERE reservaId = p_id;

    RETURN v_sala + v_lineas;
END //

-- R.N.01: Sin solapamiento de salas al insertar
CREATE TRIGGER rn01_sin_solapamiento BEFORE INSERT ON Reservas
FOR EACH ROW
BEGIN
    IF EXISTS (
        SELECT 1 FROM Reservas
        WHERE salaId = NEW.salaId
          AND fechaHoraCancelacion IS NULL
          AND NEW.fechaInicio < fechaFin
          AND NEW.fechaFin > fechaInicio
    ) THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'La sala ya está reservada en ese horario.';
    END IF;
END //

-- R.N.02: Límite de capacidad de la sala al insertar
CREATE TRIGGER rn02_limite_capacidad BEFORE INSERT ON Reservas
FOR EACH ROW
BEGIN
    DECLARE v_cap INT;
    SELECT capacidad INTO v_cap FROM Salas WHERE id = NEW.salaId;

    IF NEW.n_Persona > v_cap THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Se supera la capacidad máxima de la sala.';
    END IF;
END //

-- R.N.03 (No reactivable) y R.N.04 (Cancelación >= 24h) al actualizar
CREATE TRIGGER rn03_rn04_actualizar_reserva BEFORE UPDATE ON Reservas
FOR EACH ROW
BEGIN
    IF OLD.fechaHoraCancelacion IS NOT NULL AND NEW.fechaHoraCancelacion IS NULL THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Una reserva cancelada no se puede reactivar.';
    END IF;

    IF NEW.fechaHoraCancelacion IS NOT NULL AND TIMESTAMPDIFF(HOUR, NEW.fechaHoraCancelacion, NEW.fechaInicio) < 24 THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Solo se puede cancelar con al menos 24 horas de antelación.';
    END IF;
END //

-- R.N.04: Borrado permitido solo con >= 24h de antelación
CREATE TRIGGER rn04_borrar_reserva BEFORE DELETE ON Reservas
FOR EACH ROW
BEGIN
    IF TIMESTAMPDIFF(HOUR, NOW(), OLD.fechaInicio) < 24 THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'No se puede borrar una reserva con menos de 24 horas de antelación.';
    END IF;
END //

DELIMITER ;