

# Create schema

spark.sql("""
CREATE SCHEMA IF NOT EXISTS enterprise_etl
""")

# ------------------------------------------
# Read Customers CSV
# ------------------------------------------

customers_df = spark.read.format("csv") \
    .option("header", "true") \
    .option("inferSchema", "true") \
    .load("/Volumes/workspace/default/etl_files/customers.csv")

display(customers_df)

# Write Bronze Customers Table

customers_df.write.format("delta") \
    .mode("overwrite") \
    .saveAsTable("enterprise_etl.bronze_customers")

# Verify

display(
    spark.table("enterprise_etl.bronze_customers")
)

# ------------------------------------------
# Read Orders CSV
# ------------------------------------------

orders_df = spark.read.format("csv") \
    .option("header", "true") \
    .option("inferSchema", "true") \
    .load("/Volumes/workspace/default/etl_files/orders.csv")

display(orders_df)

# Write Bronze Orders Table

orders_df.write.format("delta") \
    .mode("overwrite") \
    .saveAsTable("enterprise_etl.bronze_orders")

# Verify

display(
    spark.table("enterprise_etl.bronze_orders")
)

# ------------------------------------------
# Audit Counts
# ------------------------------------------

print("Customers Count:", customers_df.count())
print("Orders Count:", orders_df.count())