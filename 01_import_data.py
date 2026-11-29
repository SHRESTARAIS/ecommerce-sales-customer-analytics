
# Project: E-Commerce Sales & Customer Analytics
# Step 1.3: Import CSV files into MySQL

from pathlib import Path
from getpass import getpass
import time
import pandas as pd
from sqlalchemy import create_engine, text
from sqlalchemy.engine import URL

# 1. Database connection details
DB_USER = "root"
DB_PASSWORD = getpass("Enter your MySQL password: ")
DB_HOST = "localhost"
DB_PORT = 3306
DB_NAME = "olist_ecommerce"

# 2. Create database connection
url = URL.create(
    drivername="mysql+pymysql",
    username=DB_USER,
    password=DB_PASSWORD,
    host=DB_HOST,
    port=DB_PORT,
    database=DB_NAME,
    query={"charset": "utf8mb4"}
)

engine = create_engine(url)

# 3. Locate raw CSV files
DATA_PATH = Path(
    r"D:\ecommerce-sales-customer-analytics\data\raw"
)

# 4. Map CSV filenames to MySQL table names
files = {
    "olist_customers_dataset.csv": "customers",
    "olist_orders_dataset.csv": "orders",
    "olist_order_items_dataset.csv": "order_items",
    "olist_order_payments_dataset.csv": "order_payments",
    "olist_order_reviews_dataset.csv": "order_reviews",
    "olist_products_dataset.csv": "products",
    "olist_sellers_dataset.csv": "sellers",
    "olist_geolocation_dataset.csv": "geolocation",
    "product_category_name_translation.csv":
        "category_translation"
}

# 5. Verify all source files exist
for filename in files:
    if not (DATA_PATH / filename).is_file():
        raise FileNotFoundError(filename)

# 6. Test database connection
with engine.connect() as conn:
    database = conn.execute(
        text("SELECT DATABASE()")
    ).scalar()

print(f"\nConnected to database: {database}")

# 7. Import CSV files
total_records = 0
start_time = time.time()

try:
    for filename, table_name in files.items():

        print(f"\nImporting {table_name}...")

        row_count = 0
        first_chunk = True

        for chunk in pd.read_csv(
            DATA_PATH / filename,
            chunksize=10000,
            dtype=str,
            keep_default_na=False,
            encoding="utf-8-sig"
        ):

            chunk.to_sql(
                name=table_name,
                con=engine,
                if_exists=(
                    "replace" if first_chunk else "append"
                ),
                index=False,
                chunksize=1000,
                method="multi"
            )

            first_chunk = False
            row_count += len(chunk)

        total_records += row_count

        print(
            f"SUCCESS: {table_name} - "
            f"{row_count:,} records"
        )

    # 8. Display import summary
    print("\n" + "=" * 45)
    print("DATA IMPORT COMPLETED")
    print(f"Total tables imported: {len(files)}")
    print(f"Total records imported: {total_records:,}")
    print(
        f"Execution time: "
        f"{time.time() - start_time:.2f} seconds"
    )
    print("=" * 45)

except Exception as error:
    print(f"\nIMPORT FAILED: {error}")
    raise

finally:
    engine.dispose()
