CREATE TABLE department(
employee_id INT PRIMARY KEY,
name TEXT,
department_id INT,
manager_id INT,
salary INT
);


INSERT INTO department (employee_id,name,department_id,manager_id,salary)
VALUES
(1, "jhon",101,1000,75000),
(2,"doe",102,1001,70000),
(3,"alice",103,1002,60000),
(4,"bob",104,1003,98000),
(5,"charles",105,1004,73000);

SELECT * FROM department;
UPDATE department SET department_id=104 WHERE name ="charles";
SELECT COUNT(*) AS total_employees,department_id, SUM(salary) AS total_salary FROM department GROUP BY department_id;


SELECT COUNT(*) AS total_employees,department_id, SUM(salary) AS total_salary FROM department WHERE manager_id=1003 GROUP BY department_id;

SELECT COUNT(*) AS total_employees,department_id FROM department GROUP BY department_id HAVING COUNT(*)=2 ;