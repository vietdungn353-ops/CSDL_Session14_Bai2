USE RikkeiClinicDB;

DELIMITER //
CREATE PROCEDURE TransferBed(IN p_patient_id INT, IN p_new_bed_id INT)
BEGIN
UPDATE Beds SET patient_id = NULL WHERE patient_id = p_patient_id;
UPDATE Beds SET patient_id = p_patient_id WHERE bed_id = p_new_bed_id;
END //
DELIMITER ;

DROP PROCEDURE TransferBed; 

/*
	Lỗi: vi phạm tính nguyên tử trong nguyên lý ACID
    Vì bệnh nhân sau khi chuyển giường thì bị mất dữu liệu khỏi hệ thống
*/

DELIMITER //
CREATE PROCEDURE TransferBed(IN p_patient_id INT, IN p_new_bed_id INT)
BEGIN 
	DECLARE EXIT HANDLER FOR SQLEXCEPTION -- cái để đánh dấu có lỗi trong đoạn bên dưới
    BEGIN
		ROLLBACK;
    END;
    START TRANSACTION;
		UPDATE Beds SET patient_id = NULL WHERE patient_id = p_patient_id;
		UPDATE Beds SET patient_id = p_patient_id WHERE bed_id = p_new_bed_id;
    COMMIT;
END //
DELIMITER ;