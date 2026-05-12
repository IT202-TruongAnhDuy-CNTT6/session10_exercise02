CREATE DATABASE ss10;
USE ss10;

CREATE TABLE Patients (
    Patient_ID INT AUTO_INCREMENT PRIMARY KEY,
    Full_Name VARCHAR(100),
    Phone VARCHAR(20),
    Age INT,
    Address VARCHAR(255)
);
DELIMITER //
CREATE PROCEDURE SeedPatients()
BEGIN
    DECLARE i INT DEFAULT 1;
    WHILE i <= 500000 DO
        INSERT INTO Patients (Full_Name, Phone, Age, Address)
        VALUES (
            CONCAT('Patient ', i),
            CONCAT('090', LPAD(i,7,'0')),
            FLOOR(RAND()*100),
            'Ho Chi Minh City'
        );
        SET i = i + 1;
    END WHILE;
END //
DELIMITER ;
CALL SeedPatients();
EXPLAIN
SELECT * 
FROM Patients
WHERE Phone = '0900000001';
CREATE INDEX idx_phone
ON Patients(Phone);
EXPLAIN
SELECT * 
FROM Patients
WHERE Phone = '0900000001';
DELIMITER //
CREATE PROCEDURE Insert1000Rows()
BEGIN
    DECLARE i INT DEFAULT 1;
    WHILE i <= 1000 DO
        INSERT INTO Patients (Full_Name, Phone, Age, Address)
        VALUES (
            CONCAT('New Patient ', i),
            CONCAT('091', LPAD(i,7,'0')),
            FLOOR(RAND()*100),
            'Ha Noi'
        );
        SET i = i + 1;
    END WHILE;
END //
DELIMITER ;
CALL Insert1000Rows();

/*
Có INDEX → SELECT theo Phone nhanh hơn rất nhiều.
Nhưng INSERT chậm hơn vì DB phải cập nhật thêm chỉ mục.
Đây là sự đánh đổi giữa tốc độ đọc (READ) và ghi (WRITE).
*/