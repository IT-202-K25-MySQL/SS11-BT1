CREATE DATABASE RikkeiClinicDB;
USE RikkeiClinicDB;

CREATE TABLE Appointments (
    appointment_id INT PRIMARY KEY,
    patient_name VARCHAR(100),
    appointment_date DATE,
    status VARCHAR(20)
);

INSERT INTO Appointments
VALUES
(1, 'Nguyen Van A', '2026-05-20', 'Pending'),
(2, 'Tran Thi B', '2026-05-21', 'Completed'),
(3, 'Le Van C', '2026-05-22', 'Pending');

DROP PROCEDURE IF EXISTS CancelAppointment;

DELIMITER //

CREATE PROCEDURE CancelAppointment(IN p_appointment_id INT)
BEGIN

    UPDATE Appointments
    SET status = 'Cancelled'
    WHERE appointment_id = p_appointment_id
          AND status = 'Pending';

END //

DELIMITER ;

CALL CancelAppointment(3);

SELECT * FROM Appointments;