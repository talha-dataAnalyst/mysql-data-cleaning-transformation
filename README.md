# MySQL Data Cleaning, Transformation & Exploratory Data Analysis (EDA)

## Project Overview
An end-to-end data preparation and exploratory analysis portfolio built in **MySQL**. This repository demonstrates complete SQL data workflows—from raw data staging, deduplication, and null/date standardization to feature transformation and exploratory data analysis (EDA) for business insights.

## Repository Structure

### Part 1: Data Cleaning & Transformation Pipeline
1. **`GRAND project cleaning1.sql`**: Creates staging tables to protect raw data integrity and removes duplicate records using `ROW_NUMBER()` window functions and CTEs.
2. **`GRAND project cleaning2.sql`**: Standardizes inconsistent text formatting (`TRIM`, `UPPER`/`LOWER`), parses mixed date strings (`STR_TO_DATE`), and handles blank or missing values using `COALESCE()` and `NULLIF()`.
3. **`Grand project Transformation.sql`**: Applies business logic transformations, calculated metrics, conditional categorizations (`CASE WHEN`), and structured views for downstream reporting.

### Part 2: Exploratory Data Analysis & Data Cleaning Case Study
4. **`Project 1(Data Cleaning).sql`**: End-to-end cleaning script addressing duplicates, inconsistent industry/location labels, and missing values in a real-world dataset.
5. **`project1(Exploration data).sql`**: Exploratory Data Analysis (EDA) script analyzing trends, company-level aggregations, rolling monthly totals, and yearly rankings using CTEs and window functions.

## Key SQL Techniques Used
* **Staging & Data Integrity:** Isolated raw datasets from transformations using staging tables.
* **Window Functions & CTEs:** Applied `ROW_NUMBER()`, `DENSE_RANK()`, and rolling aggregations for deduplication and trend analysis.
* **String & Date Standardization:** Cleaned whitespace, unified text categories, and converted text strings into valid SQL `DATE` formats.
* **Null & Anomaly Handling:** Replaced blank entries with `NULL` and resolved missing values systematically.

## How to Run
1. Open **MySQL Workbench** (or any compatible SQL client) and select your target schema.
2. Run the cleaning and transformation scripts sequentially (`cleaning1` $\rightarrow$ `cleaning2` $\rightarrow$ `Transformation`), or execute the `Project 1` cleaning script followed by `Exploration data` to reproduce the EDA outputs.
