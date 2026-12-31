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
