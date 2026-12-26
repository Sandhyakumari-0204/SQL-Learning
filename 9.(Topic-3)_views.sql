CREATE VIEW v_premiun_ledger AS
SELECT account_holder,tx_amount
FROM lab_transactions
WHERE tx_amount>1000.00;

SELECT *FROM v_premiun_ledger;