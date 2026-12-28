SELECT  LAST_NAME, SALARY, commission_pct FROM hr.employees
WHERE commission_pct is  null AND SALARY IN (5000,8000,9500) ;

SELECT  LAST_NAME, SALARY, commission_pct FROM hr.employees
WHERE commission_pct is NOT null AND SALARY IN (5000,8000,9500) ;

SELECT  LAST_NAME, SALARY, commission_pct FROM hr.employees
WHERE commission_pct <>0.25 ;

SELECT  LAST_NAME, SALARY, commission_pct FROM hr.employees
WHERE commission_pct NOT IN (0.25) ;

SELECT
    last_name, first_name, first_name || ' '|| last_name as "Name", salary, commission_pct
     FROM employees
     WHERE commission_pct is null;
     
--     OR
     
     SELECT
    last_name, first_name, first_name || ' '|| last_name as "Name", salary, commission_pct
     FROM employees
     WHERE commission_pct is not null;
     
     
     
     SELECT  LAST_NAME FROM employees
WHERE  last_name LIKE 'S%';
     
     --Using Disc Operator
     
          SELECT  LAST_NAME, salary FROM employees
WHERE  last_name LIKE '_o%'
order by last_name , salary desc;

SELECT  LAST_NAME, salary FROM employees
order by last_name , salary desc;
     
     
     SELECT  LAST_NAME, salary FROM employees
order by salary desc, last_name desc;

--OR

  SELECT  LAST_NAME, salary FROM employees
order by 2 desc, 1 desc;

 SELECT  LAST_NAME, salary FROM employees
order by LAST_NAME desc;

--Using Annual Operator

 SELECT  LAST_NAME, salary, salary  *12 AS annual_salary FROM employees
order by LAST_NAME desc;

--Using Annual Operator & Commission

 SELECT  LAST_NAME, salary, salary  *12 AS annual_salary, (salary*.10) FROM employees
order by LAST_NAME desc;


--USING BY OFFSET
     
   SELECT employee_id, first_name FROM employees  
     
  SELECT employee_id, first_name FROM employees
  ORDER BY employee_id desc
offset 5 ROW fetch next 5 ROWS ONLY;
     
--     USING SUM & TOTAL

     SELECT
            SUM(SALARY)
          FROM employees;
          
          SELECT
           'TOTAL=' ||  SUM(SALARY) AS "TOTAL"
          FROM employees;
          
          SELECT
           'TOTAL=' ||  SUM(SALARY)*12 AS "TOTAL"
          FROM employees;
     
     SELECT
           'TOTAL=' ||' '||  SUM(SALARY*12-SALARY) AS "TOTAL"
          FROM employees;
     
             SELECT  LAST_NAME FROM employees
WHERE  last_name LIKE 'S%';


SELECT  hire_date
FROM employees
ORDER BY hire_date DESC;



SELECT first_name, last_name, 
first_name || ' ' || last_name AS NAME, 
SALARY, SALARY*12,(SALARY*.10), hire_date
FROM employees
ORDER BY hire_date DESC;

     
     