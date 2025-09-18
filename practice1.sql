CREATE TABLE FeePayments (
    payment_id INT PRIMARY KEY,
    student_name VARCHAR(100),
    amount DECIMAL(10,2) CHECK (amount > 0),  -- must be positive
    payment_date DATE
);
START TRANSACTION;

INSERT INTO FeePayments (payment_id, student_name, amount, payment_date)
VALUES
(1, 'Ashish', 5000.00, '2024-06-01'),
(2, 'Smaran', 4500.00, '2024-06-02'),
(3, 'Vaibhav', 5500.00, '2024-06-03');

COMMIT;

-- Check inserted rows
SELECT * FROM FeePayments;

START TRANSACTION;

-- Valid insert attempt
INSERT INTO FeePayments (payment_id, student_name, amount, payment_date)
VALUES (4, 'Kiran', 6000.00, '2024-06-04');

-- Invalid insert attempt (duplicate ID + negative amount)
INSERT INTO FeePayments (payment_id, student_name, amount, payment_date)
VALUES (1, 'Ashish', -2000.00, '2024-06-05');

-- This will fail → so rollback needed
ROLLBACK;
START TRANSACTION;

-- First insert (valid)
INSERT INTO FeePayments (payment_id, student_name, amount, payment_date)
VALUES (4, 'Kiran', 6000.00, '2024-06-04');

-- Second insert (invalid → NULL student_name violates NOT NULL)
INSERT INTO FeePayments (payment_id, student_name, amount, payment_date)
VALUES (5, NULL, 7000.00, '2024-06-05');

-- Since one insert fails, rollback everything
ROLLBACK;
-- Insert one more record
START TRANSACTION;
INSERT INTO FeePayments VALUES (5, 'Riya', 7000.00, '2024-06-05');
COMMIT;


