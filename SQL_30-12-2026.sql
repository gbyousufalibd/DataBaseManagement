--    Using NVL Fucntion
-- NVL Fucntion with null
select 

commission_pct, nvl(commission_pct,0)

from employees;

-- NVL Fucntion without null

select 

commission_pct, nvl(commission_pct,2)

from employees;

select 
salary,
commission_pct, salary* nvl(commission_pct,2) as monthly_commission
from employees;


select 
salary,
commission_pct, salary*commission_pct as monthly_commission
from employees;

SELECT
    last_name,
    first_name,
    salary,
    salary * 12 AS annual_salary,
    commission_pct,
    (salary * 12) + (salary * 12 * NVL(commission_pct, 0)) AS total_annual_income
FROM employees;


--    Using NVL2 Fucntion


select 
last_name,
salary, 
commission_pct,
NVL2(commission_pct, 'sal+comm','salary') income 
from employees;


SELECT last_name, 
first_name,
salary,
salary*12,
employee_id,
commission_pct,
nvl2(commission_pct, 'sal+com','salary') income_annual
from employees;



SELECT
    last_name,
    first_name,
    salary,
    salary * 12 AS annual_salary,
    commission_pct,
    (salary * 12) + (salary * 12 * NVL(commission_pct, 0)) AS total_annual_income
FROM employees;





--    Using NVL IF Fucntion

SELECT
    first_name, length(first_name)"exprl",
     last_name, length(last_name) "exprl2",
     NULLIF(length(first_name),length(last_name))
    salary
FROM employees;



--    Using coalesce Fucntion

select 
last_name,
salary, 
commission_pct,
coalesce((salary+(commission_pct*salary)), salary+10000)"New Salary"
from employees;



SELECT last_name, job_id, salary,
CASE job_id WHEN 'IT_PROG' THEN 1.10*salary
WHEN'ST_CLERK' THEN 1.15*salary
WHEN'SA_REP' THEN 1.20*salary
ELSE salary END as "REVISED_SALARY"
FROM employees;


select job_id, MAX(salary)
FROM employees
GROUP BY job_id
ORDER BY 2;

select job_id, MAX(salary),MIN(salary),AVG(salary), SUM(salary),COUNT(SALARY)
FROM employees
GROUP BY job_id
ORDER BY MAX(salary);


select distinct(job_id)
FROM employees;

--  Questions: 1. High Earners: Display the first name, last name,
--and salary of all employees who earn more than $10,000, sorted by salary in descending order.

SELECT FIRST_NAME, LAST_NAME, salary FROM employees
WHERE  SALARY >10000
order by 3 desc;

--  Questions:2. Department & Manager Filter: Find all employ-
--ees who work in department 50 or 80 and were hired after January 1, 2005.

SELECT * FROM EMPLOYEES
    WHERE  department_id IN (50,80) AND HIRE_DATE >'1-JAN-2005';
    
--  Questions:   3. Pattern Matching: List all employees whose first
--name starts with 's' and has 'n' as the third let-ter.
    
    
      SELECT  FIRST_NAME FROM employees
WHERE  FIRST_NAME LIKE 'S_n%';

--  Questions: Null Handling: Display the full name, salary, and commission percentage 
--of employees who do not earn a commission.

select 
salary,
commission_pct, salary*commission_pct as monthly_commission
from employees;


SELECT
    first_name,  last_name, first_name || ' '|| last_name as "Name", salary, commission_pct
     FROM employees
     WHERE commission_pct is null;
     
--   Questions:  DATE CALCULATIONS: Show the employee ID, Hire Date, and the total number of full year
--     each employee has worked with the company up to today
     
     SELECT
    employee_id,
    hire_date,
    SYSDATE,
    TRUNC((SYSDATE - hire_date) / 365) AS year
FROM employees;
     
    
 SELECT
    HIRE_DATE,
     SYSDATE,
   FLOOR (MONTHS_BETWEEN(SYSDATE,HIRE_DATE) / 12) AS YEAR
    FROM EMPLOYEES;
