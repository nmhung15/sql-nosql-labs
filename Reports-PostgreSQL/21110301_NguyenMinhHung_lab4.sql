-- Nguyen Minh Hung - 21110301
-- Bai thuc hanh lab 04

-- Cau a
SELECT j.job_title, COUNT(e.employee_id) AS number_employees,
		ROUND(AVG(e.salary), 2) AS average_salary
FROM jobs j
JOIN employees e ON e.job_id = j.job_id
GROUP BY j.job_title;


-- Cau b
SELECT first_name, last_name, salary, 
       (SELECT SUM(salary) FROM employees) AS total_salary
FROM employees;


-- Cau c
SELECT first_name, last_name, salary, 
       ROUND(AVG(salary) OVER (), 2) AS avg_salary, 
       ABS(salary - ROUND(AVG(salary) OVER (), 2)) AS salary_difference
FROM employees;


-- Cau d
SELECT e.first_name, e.last_name, e.salary,
		ROUND(AVG(e.salary) OVER (PARTITION BY d.department_id), 2) AS avg_dept_salary,
		ABS(e.salary - ROUND(AVG(e.salary) OVER (PARTITION BY d.department_id), 2)) AS salary_difference
FROM employees e
JOIN departments d ON d.department_id = e.department_id
WHERE d.department_name = 'IT';


-- Cau e
SELECT first_name, last_name, salary,
		COUNT(employee_id) OVER() AS number_employee
FROM employees
WHERE salary > 7000
ORDER BY salary DESC;


-- Cau f
SELECT first_name, last_name, 
		EXTRACT(MONTH from hire_date) AS hire_month,
		COUNT(*) OVER(PARTITION BY EXTRACT(MONTH from hire_date)) AS number_employee
FROM employees;


-- Cau g
SELECT e.employee_id, e.first_name, e.last_name,
		EXTRACT(MONTH from e.hire_date) AS hire_month,
		e.salary, e.manager_id, m.first_name AS manager_name,
		MAX(e.salary) OVER(PARTITION BY e.manager_id, EXTRACT(MONTH from e.hire_date)) AS max_salary_in_group
FROM employees e
JOIN employees m ON e.manager_id = m.employee_id
ORDER BY e.manager_id, hire_month;


-- Cau h
SELECT e.employee_id, j.job_title, d.department_name,
		COUNT(*) OVER(PARTITION BY e.department_id, e.job_id) AS number_in_job,
		COUNT(*) OVER (PARTITION BY e.department_id) AS number_in_department
FROM employees e
JOIN jobs j ON e.job_id = j.job_id
JOIN departments d ON e.department_id = d.department_id;


-- Cau i
SELECT e.employee_id, e.salary, d.department_name,
		e.salary / SUM(e.salary) OVER (PARTITION BY e.department_id) AS ratio
FROM employees e
JOIN departments d ON e.department_id = d.department_id
ORDER BY d.department_name;


-- Cau j
WITH ranked_employees AS (
    SELECT employee_id, first_name, last_name, salary,
           ROW_NUMBER() OVER (ORDER BY salary DESC) AS salary_ranking,
           COUNT(*) OVER () AS total_employees
    FROM employees
)

SELECT employee_id, first_name, last_name, salary
FROM ranked_employees
WHERE salary_ranking <= total_employees * 0.2
ORDER BY salary DESC;


-- Cau k
SELECT l.city, d.department_name,
		COUNT(e.employee_id) AS num_employees,
		ROUND((COUNT(e.employee_id)*100)/SUM(COUNT(e.employee_id)) OVER(), 2) || '%' AS percentange
FROM employees e
JOIN departments d ON e.department_id = d.department_id
JOIN locations l ON d.location_id = l.location_id
WHERE l.city = 'Seattle'
GROUP BY l.city, d.department_name;


-- Cau l
SELECT e.first_name, e.last_name, d.department_name,
       DENSE_RANK() OVER (ORDER BY e.salary DESC) AS salary_rank,
       NTILE(3) OVER (ORDER BY e.salary DESC) AS salary_group
FROM employees e
JOIN departments d ON e.department_id = d.department_id;


-- Cau m
SELECT 
    c.country_name,
    COUNT(e.employee_id) AS num_emp,
    ROUND(SUM(e.salary), 2) AS sum_sal,
    ROUND(AVG(e.salary), 2) AS avg_sal,
    ROUND(AVG(e.salary) - LEAD(AVG(e.salary)) OVER (ORDER BY AVG(e.salary) DESC), 2) AS diff
FROM employees e
JOIN departments d ON e.department_id = d.department_id
JOIN locations l ON d.location_id = l.location_id
JOIN countries c ON l.country_id = c.country_id
GROUP BY c.country_name
ORDER BY avg_sal DESC;



