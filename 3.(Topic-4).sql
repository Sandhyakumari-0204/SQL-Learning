CREATE TABLE staff_directory(
  staff_id INT PRIMARY KEY,
  full_name VARCHAR(100) NOT NULL,
  coporate_email VARCHAR(150) UNIQUE,
  hourly_wage DECIMAL(6,2) NOT NULL
);

SELECT * FROM staff_directory;

INSERT INTO staff_directory VALUES
(1,'Elena Martinez','elena.martinez@corp.com',28.50),
(2,'James okafor','james.okafor@corp.com',24.00),
(3,'Priya Sharma','Priya.Sharma@corp.com',31.75),
(4,'Tom Bennett','tom.bennett@corp.com',22.50),
(5,'Grace Liu','grace.liu@corp.com',29.90);