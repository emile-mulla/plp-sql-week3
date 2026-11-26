CREATE TABLE student (
    id INT PRIMARY KEY,
    fullName VARCHAR(100),
    age INT
);
INSERT INTO student (id, fullName, age)
VALUES
    (1, 'Amina Wanjiku', 19),
    (2, 'Brian Otieno', 22),
    (3, 'Claire Kamau', 21);
    UPDATE student
SET age = 20
WHERE id = 2;
START TRANSACTION;

UPDATE student
SET age = 20
WHERE id = 2;

-- Inspect the updated row before committing
SELECT * FROM student WHERE id = 2;

-- Permanently save the change (or use ROLLBACK; to undo it)
COMMIT;