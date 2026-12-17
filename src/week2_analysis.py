"""Week 2 Python for Data Analysis. Run: python src/week2_analysis.py"""
from pathlib import Path
import pandas as pd

ROOT = Path(__file__).resolve().parents[1]
DATA = ROOT / "data" / "sales_data.csv"
OUT = ROOT / "outputs"
OUT.mkdir(exist_ok=True)

def main():
    df = pd.read_csv(DATA, parse_dates=["order_date"])
    print("1. LOAD CSV AND BASIC INFO")
    print("Shape:", df.shape)
    df.info()
    print(df.describe(include="all").T)

    print("\\n2. MISSING VALUES AND DUPLICATES")
    print("Duplicate rows:", df.duplicated().sum())
    print("Missing by column:\\n", df.isna().sum())
    df = df.drop_duplicates()
    df.to_csv(OUT / "cleaned_sales_data.csv", index=False)

    print("\\n3. CATEGORY-WISE REVENUE")
    revenue = df.groupby("category", as_index=False)["total_price"].sum().sort_values("total_price", ascending=False)
    print(revenue.to_string(index=False))
    revenue.to_csv(OUT / "revenue_by_category.csv", index=False)

    print("\\n4. MULTI-COLUMN SORT")
    sorted_df = df.sort_values(["region", "total_price"], ascending=[True, False])
    print(sorted_df[["region", "order_id", "customer_name", "total_price"]].head(20).to_string(index=False))

    print("\\n5. CORRELATION MATRIX")
    corr = df.select_dtypes(include="number").corr()
    print(corr.round(3))
    corr.to_csv(OUT / "correlation_matrix.csv")

if __name__ == "__main__":
    main()
