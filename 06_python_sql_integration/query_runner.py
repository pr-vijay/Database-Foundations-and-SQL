import sqlite3
import pandas as pd
from pathlib import Path

DB_PATH = Path(__file__).parent.parent / 'retail_store.db'

def run_query(sql_query: str):
    """Executes a SQL query against retail_store.db and prints a formatted DataFrame."""
    try:
        conn = sqlite3.connect(DB_PATH)
        df = pd.read_sql_query(sql_query, conn)
        conn.close()
        print(f"\nQuery Executed: {sql_query.strip()}\n")
        print(f"Returned {len(df)} row(s):\n")
        print(df.to_string(index=False))
        return df
    except Exception as e:
        print(f"Error executing query: {e}")

if __name__ == '__main__':
    sample_sql = """
    SELECT 
        c.first_name || ' ' || c.last_name AS customer_name,
        c.city,
        COUNT(o.order_id) AS total_orders,
        COALESCE(SUM(o.total_amount), 0) AS total_spent
    FROM customers c
    LEFT JOIN orders o ON c.customer_id = o.customer_id
    GROUP BY c.customer_id
    ORDER BY total_spent DESC;
    """
    run_query(sample_sql)
