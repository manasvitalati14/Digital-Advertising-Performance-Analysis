import pandas as pd
import matplotlib.pyplot as plt

# Read Data
df = pd.read_csv("campaign_data.csv")

# Calculate KPIs
df["CTR"] = ((df["Clicks"] / df["Impressions"]) * 100).round(2)
df["CPL"] = (df["Cost"] / df["Leads"]).round(2)
df["ROI"] = (((df["Revenue"] - df["Cost"]) / df["Cost"]) * 100).round(2)

print("Campaign Report")
print(df)

# Platform Summary
summary = df.groupby("Platform")[["Leads", "Revenue"]].sum()
print("\nPlatform Summary")
print(summary)

# Best Campaign
best_campaign = df.loc[df["ROI"].idxmax()]
print("\nBest Campaign Based on ROI")
print(best_campaign)

# Export Report
df.to_excel("campaign_report.xlsx", index=False)

# Chart
df.groupby("Platform")["Leads"].sum().plot(kind="bar")

plt.title("Leads by Platform")
plt.xlabel("Platform")
plt.ylabel("Leads")
plt.tight_layout()

plt.savefig("leads_chart.png")
plt.show()

# Revenue by Platform
revenue_summary = df.groupby("Platform")["Revenue"].sum()

print(revenue_summary)

# Create Bar Chart
plt.figure(figsize=(8,5))
plt.bar(revenue_summary.index, revenue_summary.values)

plt.title("Revenue by Platform")
plt.xlabel("Platform")
plt.ylabel("Revenue (₹)")

plt.tight_layout()

# Save Chart
plt.savefig("revenue_chart.png")

# Display Chart
plt.show()

print("\nReport Generated Successfully")

# ROI Chart
df["ROI"] = ((df["Revenue"] - df["Cost"]) / df["Cost"]) * 100

roi = df.groupby("Platform")["ROI"].mean()

plt.figure(figsize=(8,5))
plt.bar(roi.index, roi.values)

plt.title("Average ROI by Platform")
plt.xlabel("Platform")
plt.ylabel("ROI (%)")

plt.tight_layout()

plt.savefig("roi_chart.png")
plt.show()