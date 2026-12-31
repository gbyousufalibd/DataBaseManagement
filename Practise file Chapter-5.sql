--   Chapter-5/Question-1

    SELECT 
            last_name,first_name, first_name || ' '|| last_name as "Name",
            concat ('$' || salary, concat(' monthly salary but wants $',salary*3))
    
         FROM employees;
         
 --   Chapter-5/Question-2
 
SELECT
    LAST_NAME,
    HIRE_DATE,
    
   NEXT_DAY (ADD_MONTHS (HIRE_DATE,6),
  'MONDAY'),'FMDay"the" FMDDth "of" FMMonth,YYYY) AS REVIEW
    FROM EMPLOYEES;
  
    SELECT
    LAST_NAME,
    HIRE_DATE,
    TO_CHAR(
        NEXT_DAY(ADD_MONTHS(HIRE_DATE, 6), 'MONDAY'),
        'FMDay "the" FMDDth "of" FMMonth, YYYY'
    ) AS REVIEW
FROM EMPLOYEES;


SELECT
    LAST_NAME,
    HIRE_DATE,
    TO_CHAR(
        NEXT_DAY(ADD_MONTHS(HIRE_DATE, 6), 'MONDAY'),
        'FMDay "the" FMDDth "of" FMMonth, YYYY'
    ) AS REVIEW
FROM EMPLOYEES;
