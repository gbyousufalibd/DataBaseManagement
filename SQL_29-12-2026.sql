select
first_name, last_name, email, hire_date    
from employees;

--using LPAD

select
(first_name,10, '-'), last_name   
from employees;

--Using Nesting Fuction

SELECT 
    last_name, concat(SUBSTR(last_name,1,3),'_JEE')
     FROM  hr.employees;

SELECT 
    last_name, concat(SUBSTR(last_name,1,3),'_JEE')
     FROM  hr.employees;
     
SELECT last_name, SUBSTR(last_name, length(last_name)-2,3)
FROM employees;

--Number Function
--round
SELECT round(255.9285, 0)
FROM dual;

SELECT round(255.9285, -1)
FROM dual;

SELECT round(255.9285, 2)
FROM dual;

SELECT floor(255.9285)
FROM dual;

SELECT cell(555.20)
FROM dual;

SELECT MOD(11,4)
FROM dual;


--DATE FORMAT CURRENT_DATE

SELECT
    SESSIONTIMEZONE, CURRENT_DATE FROM DUAL;
    

SELECT 
    HIRE_DATE,
    SYSDATE - HIRE_DATE AS TOTAL_DAYS,

    FLOOR((SYSDATE - HIRE_DATE) / 365) AS YEAR,

    FLOOR(MOD((SYSDATE - HIRE_DATE), 365) / 30) AS MONTH,

    FLOOR(MOD(MOD((SYSDATE - HIRE_DATE), 365), 30)) AS DAYS

FROM EMPLOYEES;


SELECT
    HIRE_DATE,
    MONTHS_BETWEEN(SYSDATE,HIRE_DATE)
    FROM EMPLOYEES;
    
    SELECT
    HIRE_DATE,
    MONTHS_BETWEEN(SYSDATE,HIRE_DATE)
    FROM EMPLOYEES;
    
    
    
--    Using Conversion & Conditional Fucntion

--TO_CHAR, TO_NUMBER, & TO_DATE     
    
    
    select  
    last_name,
    TO_CHAR(hire_date,'fmDD Month YYYY')
    as hiredate
    from employees;
    
    select  
    last_name,
    TO_CHAR(hire_date,'fmDD Month YYYY DAY')
    as hiredate
    from employees;
    
    select  
    last_name,
    TO_CHAR(hire_date,'fmDD Month Year DAY')
    as hiredate
    from employees;
    
    select  
    last_name,
    TO_CHAR(hire_date,'fmYYYY Month DD, DAY')
    as hiredate
    from employees;
    
    select  
    last_name,
    TO_CHAR(hire_date,'fmYYYY, Month DD, DAY')
    as hiredate
    from employees;
    
    
    
    --SIR CLASS CODE
    
    
    select lpad(salary,10, '*' ), last_name from hr.employees;

select  last_name, concat(substr(last_name,1,3),'JEE') from hr.employees;

select  
    last_name, 
    substr(last_name,length(last_name)-2,3) 
from hr.employees;


select MOD(14,3)
from dual;


select round(255.9285,2) from dual;

SELECT SESSIONTIMEZONE, CURRENT_DATE FROM DUAL;

select hire_date, sysdate - hire_date, 
floor((sysdate - hire_date) / 365) as Year,
floor(mod((sysdate - hire_date) , 365)/30) as Month ,
floor(mod((sysdate - hire_date),30)) as Day 
from employees;


SELECT 
    hire_date,
    TRUNC(SYSDATE - hire_date) AS total_days,
    TRUNC(MONTHS_BETWEEN(SYSDATE, hire_date) / 12) AS years,
    TRUNC(MOD(MONTHS_BETWEEN(SYSDATE, hire_date), 12)) AS months,
    TRUNC(SYSDATE - ADD_MONTHS(hire_date, TRUNC(MONTHS_BETWEEN(SYSDATE, hire_date)))) AS days
FROM employees;



SELECT 
    hire_date,
    months_between(sysdate, Hire_date),    
    add_months(sysdate,5)    
    from Employees;
    
    
    select NEXT_DAY('29-Dec-26', 'Friday'), LAST_DAY('15-Feb-27')
    from Dual;


SELECT last_name,
TO_CHAR(hire_date, 'fmYY month DD, Day')
AS HIREDATE
FROM employees;








    
    
    