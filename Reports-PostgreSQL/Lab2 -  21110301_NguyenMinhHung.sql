---- Nguyen Minh Hung - 21110301 - Ca 3
---- Bai tap thuc hanh so 2

---- 4 cau JOIN
-- Cau a
SELECT c.id, c.title, p.id, p.category, p.title
FROM categories c
CROSS JOIN post p;

-- Cau b
SELECT c.id, c.title, p.id, p.category, p.title
FROM categories c
JOIN posts p ON c.id = p.category;

-- Cau c
SELECT c.id, c.title, p.id, p.category, p.title
FROM categories c
JOIN posts p ON c.id = p.category
WHERE c.title = 'Database';

-- Cau d
SELECT c.*
FROM categories c
LEFT JOIN posts p ON c.id = p.category
WHERE p.category IS NULL;

----------------------------------

----Bai tap 6
-- Cau a
SELECT UPPER(LEFT(first_name, 3)) FROM employees;

-- Cau b
SELECT TRIM(first_name) FROM employees;

-- Cau c
SELECT first_name, last_name, LENGTH(first_name || last_name) FROM employees;

-- Cau d
SELECT first_name, last_name, ROUND(salary/12, 2) AS "monthly salary" FROM employees;

-- Cau e
SELECT first_name, last_name, salary FROM employees
WHERE salary >= 10000 AND salary <= 15000;

-- Cau f
SELECT first_name, last_name, department_id FROM employees
WHERE department_id = 3 OR department_id = 10
ORDER BY department_id ASC;

-- Cau g
SELECT first_name, last_name, department_id, salary FROM employees
WHERE (department_id = 3 OR department_id = 10) AND (salary < 10000 OR salary > 15000)

-- Cau h
SELECT first_name FROM employees
WHERE first_name ILIKE '%c%e%';

-- Cau i
SELECT last_name FROM employees
WHERE LENGTH(last_name) = 6;

-- Cau j
SELECT last_name FROM employees
WHERE SUBSTRING(last_name FROM 3 FOR 1) = 'e';

-- Cau k
SELECT CONCAT(first_name, ' ', last_name) AS "name" , salary, salary*0.15 AS "15% salary" FROM employees;

-- Cau l
SELECT SUM(salary) AS "total salary" FROM employees;

-- Cau m
SELECT MAX(salary) AS "max salary", MIN(salary) AS "min salary", 
ROUND(AVG(salary), 2) AS "avarage salary", 
COUNT(*) AS "total employees" 
FROM employees; 

-- Cau n
SELECT DISTINCT job_id, job_title FROM jobs
ORDER BY job_id;

-- Cau o
SELECT MAX(salary) AS "max salary" FROM employees
WHERE job_id  = (SELECT job_id FROM jobs WHERE job_title = 'Programmer');

-- Cau p
SELECT MAX(salary) - MIN(salary) AS "salary difference" FROM employees;

-- Cau q
SELECT employee_id, first_name, last_name FROM employees
WHERE employee_id IN 
	(SELECT DISTINCT manager_id FROM employees 
	WHERE manager_id IS NOT NULL);

-- Cau r
SELECT manager_id, MIN(salary) as "min salary" FROM employees
WHERE manager_id IS NOT NULL
GROUP BY manager_id;

-- Cau s
SELECT d.department_id, d.department_name, SUM(e.salary) AS "total salary"
FROM employees e 
JOIN departments d ON e.department_id = d.department_id 
GROUP BY d.department_id, d.department_name
HAVING SUM(e.salary) > 30000 
ORDER BY d.department_id ASC;

-- Cau t
SELECT e.first_name, e.last_name, j.job_title, e.salary 
FROM employees e 
JOIN jobs j ON e.job_id = j.job_id 
WHERE j.job_title NOT IN ('Programmer', 'Shipping Clerk') 
AND salary NOT IN (4500, 10000, 15000);

-- Cau u
SELECT department_id, ROUND(AVG(salary),2) AS "average salary" FROM employees
GROUP BY department_id
HAVING COUNT(*) >5;

-- Cau v
SELECT j.job_title, ROUND(AVG(e.salary), 2) AS "average salary"
FROM employees e
JOIN jobs j ON e.job_id = j.job_id
GROUP BY j.job_title;

-- Cau w
SELECT DISTINCT m.first_name, m.last_name, d.department_name, l.city
FROM employees e
JOIN employees m ON e.manager_id = m.employee_id
JOIN departments d ON m.department_id = d.department_id
JOIN locations l ON d.location_id = l.location_id 
ORDER BY l.city;

-- Cau x
SELECT j.job_title, e.first_name, e.last_name, e.salary, 
    e.salary - (SELECT MIN(salary) FROM employees) AS "salary difference"
FROM employees e
JOIN jobs j ON e.job_id = j.job_id
ORDER BY "salary difference" DESC
LIMIT 3;



