import pandas as pd
import random
import string
import os

# Create a sample DataFrame
data = {
    'Name': ['Alice', 'Bob', 'Charlie', 'Diana', 'Eve', 'Frank'],
    'Age': [25, 30, 35, 28, 32, 27],
    'City': ['New York', 'London', 'Paris', 'Tokyo', 'Sydney', 'Berlin'],
    'Salary': [50000, 60000, 70000, 55000, 65000, 58000]
}

df = pd.DataFrame(data)

# Filter the DataFrame - for example, filter for people older than 28
filtered_df = df[df['Age'] > 28]

print("Original DataFrame:")
print(df)
print("\nFiltered DataFrame (Age > 28):")
print(filtered_df)

# Generate a random filename for the Python script
def generate_random_filename():
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}.py"

# Save the filtered DataFrame to a new Python file with a random name
random_filename = generate_random_filename()

# Write the filtered DataFrame to the randomly named Python file
with open(random_filename, 'w') as f:
    f.write("# This file was generated with a filtered DataFrame\n")
    f.write("import pandas as pd\n\n")
    f.write("# Filtered DataFrame:\n")
    f.write(f"filtered_data = {filtered_df.to_dict(orient='list')}\n")
    f.write("df = pd.DataFrame(filtered_data)\n")
    f.write("print('Filtered DataFrame:')\n")
    f.write("print(df)\n")

print(f"\nFiltered DataFrame saved to: {random_filename}")
print(f"File exists: {os.path.exists(random_filename)}")