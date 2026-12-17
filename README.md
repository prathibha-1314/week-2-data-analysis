# Week 2 – Python and SQL for Data Analysis

This submission addresses both Week 2 course materials:
- Five Python/Pandas practice questions.
- SQL for Data Analysis topics and the top-customer / average-order-value assignment.

## Dataset
The supplied `SQL_Sales_Dataset_200_Rows.xlsx` was used. It contains **200 rows** and **10 columns**:
`order_id, customer_name, order_date, category, sub_category, product_name, quantity, unit_price, total_price, region`.

Data-quality checks found **0 exact duplicate rows** and **0 missing cells**.

## Python practice questions
1. Load a CSV file using Pandas and display basic information.
2. Check and handle missing values and duplicates.
3. Group by category and calculate total revenue.
4. Sort data by multiple columns.
5. Create a correlation matrix for numerical columns.

### Revenue by category
| Category | Revenue |
|---|---:|
| Furniture | 714,399 |
| Grocery | 672,147 |
| Electronics | 549,302 |
| Clothing | 484,259 |

## SQL assignment
The SQL script covers `SELECT`, `WHERE`, `GROUP BY`, `ORDER BY`, `SUM`, `AVG`, `COUNT`, JOINs, subqueries and CASE statements. It also identifies top customers and calculates average order value.

### Key results
- Total revenue: **2,420,107**
- Average order value: **12,100.54**
- Unique orders: **200**

## Project structure
- `data/`: supplied dataset converted to CSV
- `notebooks/`: step-by-step Python notebook
- `src/`: runnable Python script
- `sql/`: SQL exercises and assignment queries
- `outputs/`: cleaned data, results and charts

## Run locally
```bash
pip install -r requirements.txt
python src/week2_analysis.py
```
Open `notebooks/week2_python_for_data_analysis.ipynb` in Jupyter and run it from top to bottom.

## Tools
Python, Pandas, NumPy, Matplotlib and SQLite-compatible SQL.
