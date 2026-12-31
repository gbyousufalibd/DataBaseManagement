select
first_name, last_name, email,hire_date    
from employees;

--Sibbistution Variable

SELECT employee_id, last_name, salary, department_id
FROM employees
WHERE employee_id = &employee_num or salary =&salary or first_name = '&Name' ;


--Define & Undefine Variable

define employee_num = 200 
SELECT employee_id, last_name, salary, department_id
FROM employees
WHERE employee_id = &employee_num;

UNDEFINE employee_num


--Using Function

--using upper &lower

SELECT UPPER(last_name) "Uppercase"
   FROM employees;

SELECT Lower(last_name) "Lowercase"
   FROM employees;


SELECT last_name FROM employees
where lower (last_name) LIKE 's%';



SELECT last_name FROM employees
where lower (last_name) LIKE '_a%';

SELECT last_name FROM employees
where lower (last_name) LIKE '__a%';

--usning concat

SELECT concat (last_name, first_name) FROM employees
where lower (last_name) LIKE 'a%';

SELECT concat (last_name, concat(' ',first_name) ) FROM employees
where lower (last_name) LIKE 'a%';


--usning SUBSTR

SELECT first_name, last_name, SUBSTR(last_name,2,3)
FROM employees;


--usning LENGTH

SELECT first_name, last_name, SUBSTR(last_name,2,3), length(first_name)
FROM employees;



--usning INSTR

SELECT first_name, last_name,
INSTR(lower(last_name), 'w')
FROM employees;


--Usning SUBSTR LENGTH INSTR

SELECT first_name, last_name,
SUBSTR(last_name,2,3),
LENGTH(first_name),
INSTR(Lower(last_name), 'W')
FROM employees;


--SIR CLASS CODE

SELECT employee_id, &Column_1,&Column_2, salary, department_id
FROM employees
WHERE employee_id = &employee_num  or salary = &Salary or First_name = '&Name';


DEFINE mridul = 105
SELECT employee_id, last_name, salary, department_id
FROM employees
WHERE employee_id = &mridul ;
UNDEFINE mridul

select initcap('sabbir') from employees;

select concat(last_name, concat(' ',First_name)) from employees
where lower(last_name) like 's%';


select 
first_name, 
Last_name, 
SUBSTR(Last_name, 2,3), 
length(First_name), 
INSTR(lower(last_name), 'w')
from employees;


