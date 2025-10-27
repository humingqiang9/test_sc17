import mysql.connector
import random
import string

def execute_mysql_select():
    """
    Connects to MySQL and executes a SELECT query
    """
    try:
        # Database connection parameters - these would need to be configured for your specific database
        config = {
            'user': 'your_username',
            'password': 'your_password',
            'host': 'localhost',  # or your MySQL server address
            'database': 'your_database',
            'raise_on_warnings': True
        }
        
        # Establish connection
        cnx = mysql.connector.connect(**config)
        cursor = cnx.cursor()
        
        # Example SELECT query - replace with your actual table and columns
        query = "SELECT * FROM your_table LIMIT 10;"
        cursor.execute(query)
        
        # Fetch all results
        results = cursor.fetchall()
        
        # Print results
        for row in results:
            print(row)
        
        # Get column names
        column_names = [i[0] for i in cursor.description]
        print(f"Columns: {column_names}")
        
        print(f"Total rows returned: {len(results)}")
        
    except mysql.connector.Error as err:
        print(f"Error: {err}")
        
    finally:
        # Close connections
        try:
            if cursor:
                cursor.close()
        except NameError:
            pass  # cursor was not defined due to connection error
        
        try:
            if cnx:
                cnx.close()
        except NameError:
            pass  # cnx was not defined due to connection error

def generate_random_filename():
    """Generate a random Python filename"""
    random_string = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"mysql_query_{random_string}.py"

if __name__ == "__main__":
    execute_mysql_select()
    
    # Generate a random filename and save this script with that name
    import os
    random_filename = generate_random_filename()
    
    # Read the current script
    with open(__file__, 'r') as f:
        script_content = f.read()
    
    # Write to new file with random name
    with open(random_filename, 'w') as f:
        f.write(script_content)
    
    print(f"Script also saved as: {random_filename}")