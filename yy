import pandas as pd
import matplotlib.pyplot as plt

# ----------------------------
# Sample Data
# ----------------------------
data = {
    "Name": ["Alice", "Bob", "Charlie", "David", "Eva"],
    "Age": [23, 25, 22, 24, 26],
    "Salary": [50000, 60000, 55000, None, 65000],
    "Department": ["HR", "IT", "IT", "Finance", "HR"]
}

# Create DataFrame
df = pd.DataFrame(data)

# ----------------------------
# View Data
# ----------------------------
print("First 5 rows:")
print(df.head())

print("\nInformation:")
print(df.info())

print("\nStatistics:")
print(df.describe())

# ----------------------------
# Handle Missing Values
# ----------------------------
# Replace missing salary with average salary
df["Salary"] = df["Salary"].fillna(df["Salary"].mean())

# ----------------------------
# Filter Data
# ----------------------------
high_salary = df[df["Salary"] > 55000]

print("\nEmployees earning more than 55,000:")
print(high_salary)

# ----------------------------
# Group By
# ----------------------------
avg_salary = df.groupby("Department")["Salary"].mean()

print("\nAverage Salary by Department:")
print(avg_salary)

# ----------------------------
# Sorting
# ----------------------------
sorted_df = df.sort_values(by="Salary", ascending=False)

print("\nSorted by Salary:")
print(sorted_df)

# ----------------------------
# Visualization
# ----------------------------
avg_salary.plot(kind="bar")

plt.title("Average Salary by Department")
plt.xlabel("Department")
plt.ylabel("Salary")
plt.tight_layout()
plt.show()
