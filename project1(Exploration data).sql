SELECT *
FROM layoffs_stagging2;

SELECT MAX(total_laid_off),MIN(total_laid_off),AVG(total_laid_off),COUNT(total_laid_off)
FROM layoffs_stagging2;



SELECT company, total_laid_off
FROM layoffs_stagging2
GROUP BY company, total_laid_off
order by total_laid_off DESC
;

SELECT *
FROM layoffs_stagging2
WHERE percentage_laid_off = 1
ORDER BY funds_raised_millions DESC;

SELECT company, SUM(total_laid_off) AS sum_total
FROM layoffs_stagging2
GROUP BY company, total_laid_off
order by total_laid_off DESC
;

SELECT industry, SUM(total_laid_off) AS sum_total
FROM layoffs_stagging2
GROUP BY industry, total_laid_off
order by total_laid_off DESC
;

SELECT country, sum(total_laid_off)
FROM layoffs_stagging2
GROUP BY country
;


SELECT YEAR(`date`) AS `date`, SUM(total_laid_off) AS sum_laid_off
FROM layoffs_stagging2
WHERE total_laid_off is not null and `date` is not null
GROUP BY YEAR(`date`);

SELECT stage,SUM(total_laid_off) AS sum_total
FROM layoffs_stagging2
GROUP BY stage
ORDER BY 2 DESC
;


SELECT substring(`date`,1,7) AS `MONTH`, SUM(total_laid_off) AS sum_laid_off
FROM layoffs_stagging2
WHERE substring(`date`,1,7) is not null
GROUP BY `MONTH`
ORDER BY 1
;


WITH ROLLING_TOTAL AS
	(
	SELECT substring(`date`,1,7) AS `MONTH`, SUM(total_laid_off) AS sum_laid_off
	FROM layoffs_stagging2
	WHERE substring(`date`,1,7) is not null
	GROUP BY `MONTH`
	ORDER BY 1
	)
	SELECT `MONTH`,sum_laid_off, SUM(sum_laid_off) OVER(ORDER BY `MONTH`) as Rolling_total_off
	FROM ROLLING_TOTAL;
    
    
WITH Total_laid (company,`date`,Total_laid_off) AS
(
SELECT company, YEAR(`date`), SUM(total_laid_off)
FROM layoffs_stagging2
GROUP BY company,YEAR(`date`)
),
comp_year_rank AS(SELECT company , `date`, Total_laid_off,
DENSE_RANK() OVER(PARTITION BY `date` order by Total_laid_off DESC) AS RANKING
FROM Total_laid
WHERE `date` is not null
)
SELECT *
FROM comp_year_rank
WHERE RANKING <= 5;