select 
first_name,
last_name,
UPPER(concat(TRIM(first_name),' ',TRIM(last_name))) as FULL_NAME
from employees
;

ALTER TABLE employees 
ADD COLUMN hiring_Age int;

UPDATE employees
SET full_name = UPPER(CONCAT(TRIM(first_name), ' ', TRIM(last_name)));

SELECT 
*
FROM employees
;

UPDATE employees
SET hiring_Age = TIMESTAMPDIFF(YEAR, birth_date, hire_date);