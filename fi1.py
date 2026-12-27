import pandas as pd
orders = pd.read_csv("olist_orders_dataset.csv")
print(orders.shape)
print(orders.head())
orders.info()
print(orders.isnull().sum())

date_cols = [
    "order_purchase_timestamp",
    "order_approved_at",
    "order_delivered_carrier_date",
    "order_delivered_customer_date",
    "order_estimated_delivery_date",
]

for col in date_cols:
    orders[col] = pd.to_datetime(orders[col])

orders.info()
print(orders["order_status"].value_counts())
delivered = orders[orders["order_status"] == "delivered"]
delivered = delivered.dropna(subset=["order_delivered_customer_date"]).copy()

delivered["delivery_days"] = (
    delivered["order_delivered_customer_date"] - delivered["order_purchase_timestamp"]
).dt.days

delivered["is_late"] = (
    delivered["order_delivered_customer_date"].dt.normalize()
    > delivered["order_estimated_delivery_date"]
)

print("Average delivery days:", round(delivered["delivery_days"].mean(), 1))
print("Late orders %:", round(delivered["is_late"].mean() * 100, 1))