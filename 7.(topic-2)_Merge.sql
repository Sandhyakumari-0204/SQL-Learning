CREATE TABLE inventory_target(
  item_id INT PRIMARY KEY,
  item_name VARCHAR(50),
  stock_qty INT
);

INSERT INTO inventory_target VALUES
  (1,'Ergonomic Keyboard',150),
  (2,'Bluetooth Mouse',300),
  (3,'USB Hub',80);

CREATE TABLE inventory_source(
  item_id INT,
  item_name VARCHAR(50),
  stock_qty INT,
  discontined BOOLEAN DEFAULT FALSE
);

INSERT INTO inventory_source VALUES
  (2,'bluetooth Mouse',275,FALSE),
  (3,'USB Hub',0,TRUE),
  (4,'Wbcam',60,FALSE);
SELECT*FROM inventory_source;


MERGE INTO inventory_target AS t
USING inventory_source AS s
ON t.item_id=s.item_id
WHEN MATCHED AND s.discontined THEN 
DELETE
WHEN MATCHED THEN 
  UPDATE SET stock_qty=s.stock_qty
WHEN NOT MATCHED THEN
  INSERT (item_id,item_name,stock_qty)
  VALUES(s.item_id,s.item_name,s.stock_qty);


SELECT*FROM inventory_target ORDER BY item_id;