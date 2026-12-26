CREATE TABLE lab_transactions (
    tx_id INT PRIMARY KEY,
    account_holder VARCHAR(50),
    tx_amount DECIMAL(8,2)
);

INSERT INTO lab_transactions VALUES
(2, 'Bob', 150.00),
(1, 'Alice', 1200.00),
(3, 'Charlie', 3100.00),
(4, 'David', 450.00);



SELECT account_holder,tx_amount
FROM lab_transactions
WHERE tx_amount>(
             SELECT AVG(tx_amount)
			 FROM lab_transactions
);