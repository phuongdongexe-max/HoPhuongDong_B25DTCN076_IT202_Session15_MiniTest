CREATE DATABASE StudentManagement;
USE StudentManagement;

CREATE TABLE students (
	student_id VARCHAR(5) PRIMARY KEY, -- Khóa chính
    full_name VARCHAR(50) NOT NULL, -- Tên sinh viên
    total_debt DECIMAL(10,2) DEFAULT 0 -- Tổng số tiền học phí sinh viên còn nợ
);

CREATE TABLE subjects (
	subject_id VARCHAR(5) PRIMARY KEY, 
    subject_name VARCHAR(50) NOT NULL,
    credits INT CHECK (credits > 0)
);

CREATE TABLE grades (
	student_id VARCHAR(5),
	subject_id VARCHAR(5),
	FOREIGN KEY (student_id) REFERENCES students(student_id),
	FOREIGN KEY (subject_id) REFERENCES subjects(subject_id),
    score DECIMAL(4,2) CHECK (score BETWEEN 0 AND 10)
);

CREATE TABLE grade_log (
	log_id INT PRIMARY KEY AUTO_INCREMENT,
    student_id VARCHAR(5),
    FOREIGN KEY (student_id) REFERENCES students(student_id),
    old_score DECIMAL(4,2) NOT NULL,
    new_score DECIMAL(4,2),
    change_date DATETIME DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO students (student_id, full_name, total_debt)
VALUES
	('S01', 'Nguyen A', 9999.00),
    ('S02', 'Nguyen B', 9999.00),
    ('S03', 'Nguyen C', 9999.00),
    ('S04', 'Nguyen D', 9999.00),
    ('S05', 'Nguyen E', 9999.00);
    
INSERT INTO subjects  (subject_id, subject_name, credits)
VALUES
	('SB01', 'Python', 9999.00),
    ('SB02', 'Java', 9999.00),
    ('SB03', 'C++', 9999.00),
    ('SB04', 'C#', 9999.00),
    ('SB05', 'SQL', 9999.00);
    
INSERT INTO grades (student_id, subject_id, score)
VALUES
	('S01', 'SB01', 9.00),
    ('S02', 'SB01', 9.00),
    ('S03', 'SB04', 9.00),
    ('S04', 'SB02', 9.00),
    ('S05', 'SB05', 9.00);
    
INSERT INTO grade_log (student_id, old_score, new_score)
VALUES
	('S01', 8.00, 9.00),
    ('S02', 7.00, 9.00),
    ('S03', 9.00, 9.00),
    ('S04', 5.00, 9.00),
    ('S05', 10.00, 9.00);

-- CÂU 1:
DELIMITER //
CREATE TRIGGER tg_check_score
BEFORE INSERT ON grades
FOR EACH ROW
BEGIN
	IF score < 0
		THEN UPDATE grades SET score = 0;
	ELSEIF score > 10
		THEN UPDATE grades SET score = 10;
	END IF;
END //
DELIMITER ;

-- CÂU 2:
START TRANSACTION;
INSERT INTO students (student_id, full_name)
VALUES ('SV02','Ha Bich Ngoc');
UPDATE students
SET total_debt = 5000000;
COMMIT;

-- CÂU 3:
DELIMITER //
CREATE TRIGGER tg_log_grade_update
AFTER UPDATE ON grades
FOR EACH ROW
BEGIN
	IF OLD.score <> NEW.score THEN
    INSERT INTO grade_log (student_id, old_score, new_score, change_date)
    VALUES (OLD.student_id, OLD.score, NEW.score, NOW());
    END IF;
END //
DELIMITER ;

-- CÂU 4:
DELIMITER //
CREATE PROCEDURE sp_pay_tuition ()
BEGIN
	START TRANSACTION;
    UPDATE students SET total_debt = total_debt - 2000000
    WHERE student_id = 'SV01';
    ROLLBACK;
END //
DELIMITER ;

-- CÂU 5:
DELIMITER //
CREATE TRIGGER tg_prevent_pass_update
BEFORE UPDATE ON grades
FOR EACH ROW
BEGIN

END //
DELIMITER ;





    

    

    

    