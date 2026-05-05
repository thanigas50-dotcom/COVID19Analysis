#  COVID-19 Global Trend Analysis

## Overview
Analyzed global COVID-19 data covering 180+ countries using
Python and Oracle SQL to identify trends, hotspots, and patterns.

## Key Findings
- Americas had highest confirmed cases globally
- Global death rate was ~2.1%
- USA, Brazil, India were top 3 affected countries
- Low income countries had higher death rates
- Monthly new cases peaked in early 2021

## Tools Used
- Python (Pandas, Matplotlib, Seaborn, Plotly)
- Oracle SQL 10g (CTEs, Window Functions, ROWNUM)
- Jupyter Notebook
- Excel (KPI Summary Report)

## Analysis Performed
-  Global trend over time
-  Top 10 countries by confirmed cases
-  Top 10 countries by death rate
-  WHO Region comparison
-  Monthly growth analysis
-  Time series for top 5 countries
-  Correlation heatmap
-  KPI Summary Report

## SQL Techniques Used
- GROUP BY, ORDER BY
- Aggregate functions (SUM, ROUND, AVG)
- Subqueries
- CTE (Common Table Expressions)
- Window Functions (RANK, LAG)
- ROWNUM for top N filtering

## Dataset
[COVID-19 Dataset - Kaggle](https://www.kaggle.com/datasets/imdevskp/corona-virus-report)

## Project Structure
- `notebooks/` - Full Jupyter notebook
- `sql/` - All SQL queries
- `data/` - Dataset
- `outputs/` - Charts and Excel reports