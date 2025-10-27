# Filtered DataFrame saved to this file
import pandas as pd

# Filtered DataFrame:
filtered_data = {'Name': {1: 'Bob', 2: 'Charlie', 4: 'Eve'}, 'Age': {1: 30, 2: 35, 4: 32}, 'City': {1: 'London', 2: 'Paris', 4: 'Sydney'}, 'Salary': {1: 60000, 2: 70000, 4: 65000}}

# Convert back to DataFrame
df = pd.DataFrame(filtered_data)
print('Filtered DataFrame:')
print(df)
