import pymongo
from datetime import datetime

# Connect to MongoDB
client = pymongo.MongoClient("mongodb://localhost:27017/")

# Access database and collection
db = client["sample_database"]
collection = db["sample_collection"]

# Sample document to insert
document_to_insert = {
    "name": "Jane Smith",
    "email": "jane.smith@example.com",
    "age": 25,
    "city": "San Francisco",
    "created_at": datetime.utcnow()
}

# Insert document
result = collection.insert_one(document_to_insert)
print(f"Document inserted with ID: {{result.inserted_id}}")
