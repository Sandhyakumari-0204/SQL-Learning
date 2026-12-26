CREATE TABLE company_payroll (
    employee_id INT PRIMARY KEY,
    employee_name VARCHAR(100) NOT NULL,
    department VARCHAR(50) NOT NULL,
    salary NUMERIC(10, 2) NOT NULL
);

INSERT INTO company_payroll (employee_id, employee_name, department, salary)
VALUES
    (1, 'Aisha Khan', 'Engineering', 85000.00),
    (2, 'Rahul Mehta', 'Engineering', 92000.00),
    (3, 'John Thomas', 'Finance', 78000.00),
    (4, 'Maya Rao', 'Finance', 88000.00),
    (5, 'Priya Shah', 'HR', 65000.00);


-- Rank Salaries Within Each Department
SELECT 
     employee_name,
	 department,
	 salary,
	 RANK() OVER(
	   partition BY department 
	   ORDER BY salary DESC) AS dept_salary_rank
FROM company_payroll
ORDER BY department,dept_salary_rank,employee_name;


--Compare Each Employee's Salary with the Previous Salary in Their Department
SELECT 
  employee_name,
  department,
  salary,
  LAG(salary) OVER(
  PARTITION BY department 
  ORDER BY salary DESC,employee_id
  ) AS previous_salary_in_department,
  LEAD (salary) OVER(
         PARTITION BY department 
		 ORDER BY salary DESC,employee_id
  ) AS next_salary_in_department
FROM company_payroll
ORDER BY department,salary DESC,employee_id;
	