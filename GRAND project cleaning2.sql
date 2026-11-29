SELECT *
FROM employees_db.salaries
WHERE from_date > to_date 
   OR to_date > CURRENT_DATE();
   


SELECT * 
FROM employees_db.salaries 
WHERE to_date = 0000-00-00 OR CAST(to_date AS CHAR) = '0000-00-00';


UPDATE salaries
SET to_date = '9999-01-01'
WHERE to_date = '0000-00-00' OR CAST(to_date AS CHAR) = '0000-00-00';


DROP TEMPORARY TABLE IF EXISTS temp_clean_salaries;
CREATE TEMPORARY TABLE temp_clean_salaries
SELECT *
FROM salaries;

SELECT 
*,
CASE
	WHEN salary < 40000 THEN 'Low'
	WHEN salary >= 40000 AND salary <= 70000 THEN 'Medium'
    WHEN salary > 70000 THEN 'high'
END AS salaries_bracket
FROM temp_clean_salaries;

DELIMITER //

DROP PROCEDURE IF EXISTS sp_CleanSalesData //

CREATE PROCEDURE sp_CleanSalesData()
BEGIN
    -- Step 1: Data clean aur NULL update karein
    UPDATE retail_store_sales
    SET 
        transaction_id = NULLIF(TRIM(transaction_id), ''),
        customer_id = NULLIF(TRIM(customer_id), ''),
        category = NULLIF(TRIM(category), ''),
        item = NULLIF(TRIM(item), ''),
        location = NULLIF(TRIM(location), ''),
        payment_method = NULLIF(TRIM(payment_method), ''),
        discount_applied = NULLIF(TRIM(discount_applied), ''),
        
        -- Strict-safe Date handling
        transaction_date = CASE 
            WHEN TRIM(transaction_date) REGEXP '^[0-9]{4}-[0-9]{2}-[0-9]{2}$' 
                 AND TRIM(transaction_date) != '0000-00-00' 
            THEN STR_TO_DATE(TRIM(transaction_date), '%Y-%m-%d')
            ELSE NULL 
        END,
        
        price_per_unit = NULLIF(price_per_unit, 0),
        quantity = NULLIF(quantity, 0),
        total_spent = NULLIF(total_spent, 0);

    -- Step 2: Empty/Null transaction_id remove karein
    DELETE FROM retail_store_sales 
    WHERE transaction_id IS NULL;

    -- Step 3: Duplicate rows remove karein
    DELETE t1 FROM retail_store_sales t1
    INNER JOIN retail_store_sales t2 
    WHERE t1.transaction_id = t2.transaction_id 
      AND t1.transaction_date < t2.transaction_date;

END //

DELIMITER ;


SELECT transaction_date,transaction_id,customer_id,category,item,price_per_unit,quantity,total_spent,location,payment_method,discount_applied
FROM retail_store_sales;



UPDATE retail_store_sales
SET transaction_date is null,
	transaction_id = ''


WHERE (transaction_date = '' OR transaction_date = 0000-00-00)
    OR (transaction_id is null)
    OR (customer_id is null or customer_id = '')
    OR (category is null or category = '')
    OR (item is null or item = '')
    OR (price_per_unit is null)
    OR (quantity is null)
    OR (total_spent is null)
    OR (location is null or location = '')
    OR (payment_method is null or payment_method = '')
    OR (discount_applied is null or discount_applied = ''),
    

