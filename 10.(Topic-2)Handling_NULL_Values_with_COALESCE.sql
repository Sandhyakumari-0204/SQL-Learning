SET search_path TO module9;

SELECT
    order_id,
    customer_id,
    order_amount,
    COALESCE(promo_code, 'NO_PROMO') AS cleaned_promo_code
FROM orders;


--Active Learning Walkthrough & Sandbox Challenge
CREATE TABLE customer_accounts (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(50) NOT NULL,
    customer_notes TEXT
);

INSERT INTO customer_accounts (customer_id, customer_name, customer_notes)
VALUES
    (1, 'Alice', 'Requested a billing update'),
    (2, 'Bob', NULL),
    (3, 'Charlie', 'Follow up next month'),
    (4, 'Diana', NULL),
    (5, 'Ethan', 'Prefers email communication');



SELECT 
  customer_id,
  customer_name,
  customer_notes,
  COALESCE(customer_notes,'General Account Review Required') AS audit_status
FROM customer_accounts
ORDER BY customer_id;