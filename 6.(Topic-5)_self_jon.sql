CREATE TABLE company_staff(
  employee_id INT PRIMARY KEY,
  employee_name VARCHAR(50),
  manager_id INT
);

INSERT INTO company_staff VALUES
(1,'Dana',Null),
(2,'Eli',1),
(3,'Farah',1),
(4,'Gus',2)

--self join
SELECT 
  emp.employee_name AS staff_member,
  mgr.employee_name AS direct_manager
FROM 
  company_staff AS emp
LEFT JOIN
  company_staff AS mgr
ON emp.manager_id=mgr.employee_id;