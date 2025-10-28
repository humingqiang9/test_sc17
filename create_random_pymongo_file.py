import random
import string
import os

# Define the PyMongo script content
pymongo_script = '''import pymongo
import random
import string

# Create a connection to MongoDB
client = pymongo.MongoClient("mongodb://localhost:27017/")

# Create or connect to a database
db = client["sample_database"]

# Create or connect to a collection
collection = db["sample_collection"]

# Create a sample document to insert
document = {
    "name": "John Doe",
    "age": 30,
    "email": "john.doe@example.com",
    "city": "New York"
}

# Insert the document into the collection
result = collection.insert_one(document)

print(f"Document inserted with ID: {result.inserted_id}")

# Verify the insertion by finding the document
retrieved_document = collection.find_one({"_id": result.inserted_id})
print(f"Retrieved document: {retrieved_document}")

# Close the connection
client.close()
'''

# Generate a random filename
random_filename = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10)) + '.py'

# Write the script to the randomly named file
with open(random_filename, 'w') as f:
    f.write(pymongo_script)

print(f"PyMongo script saved to: {random_filename}")