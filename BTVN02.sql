USE RikkeiClinicDB;


DELIMITER $$
CREATE PROCEDURE tranferbed(IN p_patient_id INT , IN p_new_bed_id INT)

BEGIN
	UPDATE Beds 
    SET patient_id = NULL 
    WHERE  patient_id = p_patient_id;
    
    UPDATE Beds
    SET patient_id = p_patient_id WHERE bed_id = p_new_bed_id;
    

END $$
DELIMITER ;

-- ở đoạn code này đang vi phamj tính chất nguyên tử tại vì nó không toàn vẹn hoàn toàn
-- tại vì không  có gì để đảm bảo khi gặp lỗi bất ngờ thì DB này không lỗi
-- cho nên để khắc phục thì ta phải thêm TRANSACTION để đảm bảo


-- lệnh drop procedure cũ

DROP PROCEDURE tranferbed

-- lệnh procedure mới an toàn đầy đủ và bảo mật hơn

DELIMITER $$
CREATE PROCEDURE tranferbed(IN p_patient_id INT , IN p_new_bed_id INT)

BEGIN
	START TRANSACTION;
	UPDATE Beds 
    SET patient_id = NULL 
    WHERE  patient_id = p_patient_id;
    
    UPDATE Beds
    SET patient_id = p_patient_id WHERE bed_id = p_new_bed_id;
    COMMIT;

END $$
DELIMITER ;