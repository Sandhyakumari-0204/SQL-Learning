--Create a Lab Inventory Schema Frame:

CREATE TABLE lab_inventory(
  item_id INT PRIMARY KEY,
  item_name VARCHAR(50),
  stock_qty INT,
  retail_price DECIMAL(6,2)
);

--Insert Baseline Rows: Inject two distinct product rows into your new table structure:

INSERT INTO 
  lab_inventory (item_id,item_name,stock_qty,retail_price)
VALUES
  (1,'Ergomic Keyborad',150,89.99),
  (2,'Bluetooth Mouse',300,24.99);

--Run an Isolated Price Update: Increase the price of the mouse without changing the keyboard row:

UPDATE lab_inventory
SET retail_price=20.99
where item_id=2;

--Clear out a Target Record: Safely remove the keyboard record from your live table space:

DELETE FROM lab_inventory
WHERE item_id=1;

SELECT*FROM lab_inventory;