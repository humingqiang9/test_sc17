import pymongo
import random
import string
from datetime import datetime

# Create a random filename
def generate_random_filename():
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}.py"

# Connect to MongoDB (assuming local MongoDB instance)
try:
    client = pymongo.MongoClient("mongodb://localhost:27017/")
    
    # Create/access database
    db = client["sample_database"]
    
    # Create/access collection
    collection = db["sample_collection"]
    
    # Document to insert
    sample_document = {
        "name": "John Doe",
        "email": "john.doe@example.com",
        "age": 30,
        "city": "New York",
        "timestamp": datetime.utcnow()
    }
    
    # Insert the document
    result = collection.insert_one(sample_document)
    print(f"Document inserted with ID: {result.inserted_id}")
    
    # Create the Python script content that inserts a document
    script_content = '''import pymongo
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
'''
    
    # Generate random filename and save the script
    random_filename = generate_random_filename()
    
    with open(random_filename, 'w') as file:
        file.write(script_content)
    
    print(f"Script saved to {random_filename}")
    
except pymongo.errors.ConnectionFailure:
    print("Could not connect to MongoDB. Please make sure MongoDB is running.")
    
    # Even if MongoDB connection fails, still create the random Python file
    # Create the Python script content that inserts a document
    script_content = '''import pymongo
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
'''

    # Generate random filename and save the script
    random_filename = generate_random_filename()
    
    with open(random_filename, 'w') as file:
        file.write(script_content)
    
    print(f"Script saved to {random_filename} (created despite MongoDB connection failure)")
except Exception as e:
    print(f"An error occurred: {e}")
    
    # Even if there's a general error, try to create the random Python file
    # Create the Python script content that inserts a document
    script_content = '''import pymongo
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
'''

    # Generate random filename and save the script
    random_filename = generate_random_filename()
    
    with open(random_filename, 'w') as file:
        file.write(script_content)
    
    print(f"Script saved to {random_filename} (created despite error)")