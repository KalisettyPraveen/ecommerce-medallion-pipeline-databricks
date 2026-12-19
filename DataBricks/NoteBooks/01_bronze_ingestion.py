# Databricks notebook source

catalog = "workspace"  # Replace with your actual catalog
schema = "default"

base_path = f"/Volumes/{catalog}/{schema}/ecommerce_raw_files"

print(base_path)

# COMMAND ----------


tables = {
    "ecm_customers.csv": "bronze_customers",
    "ecm_orders.csv": "bronze_orders",
    "ecm_order_items.csv": "bronze_order_items",
    "ecm_products.csv": "bronze_products",
    "ecm_returns.csv": "bronze_returns"
}

for file_name, table_name in tables.items():

    file_path = f"{base_path}/{file_name}"

    df = (
        spark.read
        .format("csv")
        .option("header", "true")
        .option("inferSchema", "true")
        .load(file_path)
    )

    full_table_name = f"{catalog}.{schema}.{table_name}"

    df.write \
        .format("delta") \
        .mode("overwrite") \
        .option("overwriteSchema", "true") \
        .saveAsTable(full_table_name)

    print(f"Loaded {table_name}: {df.count()} records")