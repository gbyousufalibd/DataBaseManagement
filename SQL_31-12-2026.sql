--Using Group Function

SELECT 
        AVG(SALARY), MAX(SALARY),
        MIN(SALARY), SUM(SALARY)
FROM    EMPLOYEES
WHERE   JOB_ID LIKE '%REP%';


SELECT 
        AVG(SALARY), MAX(SALARY),
        MIN(SALARY), SUM(SALARY), COUNT(SALARY)
FROM    EMPLOYEES
WHERE   JOB_ID LIKE '%REP%';

SELECT  first_name, last_name, salary, JOB_ID
FROM    employees
WHERE   JOB_ID LIKE '%REP%';

SELECT  first_name, last_name, salary, JOB_ID
FROM    employees
WHERE   JOB_ID = 'SA_REP';


SELECT 
        AVG(SALARY), MAX(SALARY),
        MIN(SALARY), SUM(SALARY),COUNT(SALARY)
        FROM    employees
WHERE   DEPARTMENT_ID IN (50,90,100);

--USING GROUP BY ROWS

SELECT
        AVG(SALARY), MAX(SALARY),
        MIN(SALARY), SUM(SALARY),COUNT(SALARY)
        FROM    employees
GROUP BY department_id
ORDER BY DEPARTMENT_ID DESC;

SELECT 
        DEPARTMENT_ID,MAX (SALARY), MIN(salary)
FROM    employees
GROUP BY department_id
HAVING MAX(salary)>10000;

SELECT 
        DEPARTMENT_ID,MAX (SALARY), MIN(salary)
FROM    employees
GROUP BY department_id
HAVING MAX(salary)>10000
ORDER BY MAX (SALARY) DESC;







--SIR CLASS CODE

SELECT
    first_name,
    last_name, 
    salary,
    salary * .10 salay_per_annum,
    Salary * .5, 
    Employee_id,
    PHONE_NUMBER   
    from EMPLOYEES;
    
    
Select commission_pct, 12*salary*commission_pct from employees;
 
 
SELECT First_name ||' fdhg dh s '|| last_name, commission_pct comm
FROM employees;

select DISTINCT(first_name) from employees; 


SELECT first_name, last_name, job_id, salary*12
AS Yearly_Sal
FROM employees; 


 
 
