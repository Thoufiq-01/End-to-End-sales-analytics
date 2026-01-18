import pandas as pd
import matplotlib.pyplot as plt
import os

# Load dataset
df = pd.read_csv("superstore_sales_project.csv")

# Create screenshots folder if not exists
os.makedirs("screenshots", exist_ok=True)

# Convert date
df['Order_Date'] = pd.to_datetime(df['Order_Date'])
df['Month'] = df['Order_Date'].dt.month

# 1️⃣ Monthly Sales Trend
plt.figure()
df.groupby('Month')['Sales'].sum().plot(kind='line', marker='o')
plt.title("Monthly Sales Trend")
plt.xlabel("Month")
plt.ylabel("Total Sales")
plt.grid(True)
plt.savefig("screenshots/monthly_sales_trend.png", dpi=300)
plt.show()

# 2️⃣ Region-wise Sales
plt.figure()
df.groupby('Region')['Sales'].sum().plot(kind='bar')
plt.title("Region-wise Sales")
plt.xlabel("Region")
plt.ylabel("Total Sales")
plt.savefig("screenshots/region_wise_sales.png", dpi=300)
plt.show()

# 3️⃣ Profit Distribution
plt.figure()
df['Profit'].plot(kind='hist', bins=20)
plt.title("Profit Distribution")
plt.xlabel("Profit")
plt.ylabel("Frequency")
plt.savefig("screenshots/profit_distribution.png", dpi=300)
plt.show()

print("✅ All plots saved successfully in Python/screenshots folder")
