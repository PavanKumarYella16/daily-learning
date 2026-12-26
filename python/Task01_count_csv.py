files = ["customers.csv", "sales.csv", "products.csv", "notes.txt"]

count = 0
for file in files:
    if file.endswith(".csv"):
        count += 1

print(f"Number of csv files: {count}")




