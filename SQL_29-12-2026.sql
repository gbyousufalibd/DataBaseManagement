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
    
    
    