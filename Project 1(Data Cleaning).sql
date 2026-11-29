-- Data Cleaning


SELECT *
FROM layoffs;

CREATE TABLE layoffs_stagging
LIKE layoffs;


insert into layoffs_stagging
select *
FROM layoffs;


WITH cte_table AS
(SELECT *,
row_number() Over(partition by company,location,industry,total_laid_off, percentage_laid_off,
`date`,stage,country,funds_raised_millions) AS row_num
FROM layoffs_stagging
)
select *
FROM cte_table
WHERE row_num > 1
;


SELECT *
FROM layoffs_stagging
WHERE company = 'Hibob'
;


CREATE TABLE `layoffs_stagging2` (
  `company` text,
  `location` text,
  `industry` text,
  `total_laid_off` int DEFAULT NULL,
  `percentage_laid_off` text,
  `date` text,
  `stage` text,
  `country` text,
  `funds_raised_millions` int DEFAULT NULL,
  `row_num` int
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- Duplicates Removed
SELECT *
FROM layoffs_stagging2;

INSERT layoffs_stagging2
SELECT *,
row_number() Over(partition by company,location,industry,total_laid_off, percentage_laid_off,
`date`,stage,country,funds_raised_millions) AS row_num
FROM layoffs_stagging;

DELETE
FROM layoffs_stagging2
where row_num > 1
;

-- Standardizing Data

SELECT *
FROM layoffs_stagging2;

UPDATE layoffs_stagging2
SET company = TRIM(company);

SELECT DISTINCT industry
FROM layoffs_stagging2
order by 1
;

SELECT * 
FROM layoffs_stagging2
WHERE industry LIKE 'Crypto%'
;

UPDATE layoffs_stagging2
set industry = 'Crypto'
WHERE industry LIKE 'Crypto%'
;

SELECT DISTINCT country
FROM layoffs_stagging2
order by 1
;

SELECT *
FROM layoffs_stagging2
WHERE country like 'United States%'
;


UPDATE layoffs_stagging2
SET country = TRIM(TRAILING '.' FROM country)
WHERE country LIKE 'United State%'
;


SELECT `date`, str_to_date(`date`, '%m/%d/%Y') AS updated_date
FROM layoffs_stagging2;

UPDATE layoffs_stagging2
SET `date` = str_to_date(`date`, '%m/%d/%Y');

SELECT `date`
FROM layoffs_stagging2;

ALTER TABLE layoffs_stagging2
MODIFY COLUMN `date` DATE;

SELECT * 
FROM layoffs_stagging2;


ALTER TABLE layoffs_stagging2
DROP COLUMN row_num;

SELECT * 
FROM layoffs_stagging2
WHERE total_laid_off is NULL
AND percentage_laid_off is NULL;

DELETE
FROM layoffs_stagging2
WHERE total_laid_off is NULL
AND percentage_laid_off is NULL; 

SELECT *
FROM layoffs_stagging2
WHERE industry is NULL 
OR industry = '';

SELECT *
FROM layoffs_stagging2
WHERE company = 'Airbnb';


SELECT 
    t1.company, 
    t1.industry, 
    t2.company, 
    t2.industry
FROM layoffs_stagging2 t1
JOIN layoffs_stagging2 t2
    ON t1.company = t2.company
WHERE (t1.industry IS NULL OR t1.industry = '')
  AND (t2.industry IS NOT NULL AND t2.industry != '');
  
UPDATE layoffs_stagging2
set industry = NULL 
WHERE industry = '';
  
  
  
UPDATE layoffs_stagging2 t1
JOIN layoffs_stagging2 t2
    ON t1.company = t2.company
SET t1.industry = t2.industry
WHERE t1.industry IS NULL
AND t2.industry IS NOT NULL;

SELECT *
FROM layoffs_stagging2
;


-- DATA CLEANING
-- duplicate remove
-- standardization
-- columns and rows remove
-- Null and Blank Values