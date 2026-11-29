-- Task 1: Date & Time Transformation (retail_store_sales)
SELECT 
transaction_id,
transaction_date,
YEAR(transaction_date) AS year_of_transaction,
monthname(transaction_date) AS month_name,
dayname(transaction_date) AS day_name,
CASE
	WHEN date_format(transaction_date,'%m') >= 1 AND date_format(transaction_date,'%m') <= 3 THEN 'Q1'
    WHEN date_format(transaction_date,'%m') >= 4 AND date_format(transaction_date,'%m') <= 6 THEN 'Q2'
    WHEN date_format(transaction_date,'%m') >= 7 AND date_format(transaction_date,'%m') <= 9 THEN 'Q3'
    WHEN date_format(transaction_date,'%m') >= 10 AND date_format(transaction_date,'%m') <= 12 THEN 'Q4'
END AS quarter_of_year,
CASE
	WHEN dayofweek(transaction_date) IN (1,7) THEN 'Weekend'
	ELSE 
		'Weekday'
END AS is_weekend
FROM retail_store_sales; 

-- Task 2: Numeric Standardisation & Bucketing (salaries)

SELECT 
emp_no,
salary,
CASE
	WHEN salary <= 60000 THEN 'Entry-Level'
    WHEN salary > 60000 AND salary < 90000 THEN 'Mid-Level'
    ELSE
    'Senior-Level'
END AS salary_bracket,
NTILE(4) OVER(ORDER BY salary) AS quartile_salary
FROM salaries;

-- Task 3: Running Totals & CTE Aggregations (retail_store_sales Table)
WITH cte1 AS(
SELECT 
YEAR(transaction_date) AS year_num,
MONTH(transaction_date) AS month_num,
MONTHNAME(transaction_date) AS month_name,
SUM(total_spent) AS monthly_sales
FROM retail_store_sales
GROUP BY year_num,month_num,month_name
)
SELECT 
*,
SUM(monthly_sales) OVER(ORDER BY year_num,month_num) AS running_total_sales,
CONCAT(ROUND(CASE
	WHEN monthly_sales IS NOT NULL THEN ((monthly_sales - lag(monthly_sales) OVER(ORDER BY year_num,month_num)) / lag(monthly_sales) OVER(ORDER BY year_num,month_num)) * 100
    ELSE
		NULL
END,3),'%') mom_growth_pct
FROM cte1
ORDER BY year_num,month_num
;

-- Task 4: Categorical Pivot Transformation (departments + dept_emp + salaries)
SELECT 
dept_name,
COUNT(de_em.emp_no) AS total_employees,
SUM(salary) AS total_salary_expense,
AVG(salary) AS average_salary,
MAX(salary) AS max_salary
FROM departments AS depart
JOIN dept_emp AS de_em
	ON depart.dept_no = de_em.dept_no
JOIN salaries sal
	ON sal.emp_no = de_em.emp_no
GROUP BY dept_name
;

-- Task 5: Master Transformation Challenge (Complex CTE + Window Functions + Subquery)

WITH cte1 AS
(SELECT 
de_em.dept_no,
sal.emp_no,
salary ,
DENSE_RANK() OVER(PARTITION BY dept_no ORDER BY salary DESC) AS ranking,
ROUND(AVG(salary) OVER(PARTITION BY dept_no),2) AS avg_sal_dept
FROM departments AS depart
JOIN dept_emp AS de_em
	ON depart.dept_no = de_em.dept_no
JOIN salaries sal
	ON sal.emp_no = de_em.emp_no
ORDER BY de_em.dept_no,sal.emp_no
)
SELECT 
dept_no,
emp_no,
salary,
avg_sal_dept,
ROUND(CASE
	WHEN salary IS NOT NULL THEN ((salary - avg_sal_dept)/avg_sal_dept)*100
END,2) AS pct_diff_from_avg
FROM cte1
WHERE ranking = 1;