# MySQL Data Cleaning & Transformation Pipeline

## Project Overview
An end-to-end data preparation workflow built in **MySQL** designed to transform raw, messy datasets into clean, analysis-ready tables. The pipeline is structured into three modular SQL scripts covering deduplication, text/date standardization, missing-value handling, and analytical feature engineering.

## Repository Structure
1. **`01_data_cleaning_deduplication.sql`**: Creates staging tables to preserve raw data integrity and removes duplicate records using `ROW_NUMBER()` window functions and CTEs.
2. **`02_data_standardization_nulls.sql`**: Standardizes inconsistent text casing (`TRIM`, `UPPER`/`LOWER`), parses mixed date formats (`STR_TO_DATE`), and handles missing or blank entries using `COALESCE()` and `NULLIF()`.
3. **`03_data_transformation_views.sql`**: Applies business logic transformations, calculated columns, conditional categorizations (`CASE WHEN`), and structured analytical views for downstream BI reporting.

## Key SQL Techniques Used
* **Staging Architecture:** Isolated raw data from transformations using staging tables.
* **Window Functions & CTEs:** Identified and purged exact/partial duplicates safely.
* **String & Date Functions:** Cleaned whitespace, standardized categories, and converted text strings into valid SQL `DATE` types.
* **Null Handling:** Replaced blank strings with `NULL` and imputed missing values cleanly.

## How to Run
1. Execute the scripts sequentially (`01` $\rightarrow$ `02` $\rightarrow$ `03`) in **MySQL Workbench**.
2. Ensure your target schema is selected before running the staging table creation queries.
