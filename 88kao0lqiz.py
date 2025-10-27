import mysql.connector
import random
import string

def execute_select_query():
    """
    Executes a SELECT query on MySQL database
    """
    try:
        # Database connection parameters - update these with your actual database credentials
        connection = mysql.connector.connect(
            host='localhost',  # Change to your MySQL host
            database='your_database',  # Change to your database name
            user='your_username',  # Change to your MySQL username
            password='your_password'  # Change to your MySQL password
        )
        
        if connection.is_connected():
            cursor = connection.cursor()
            
            # Example SELECT query - modify this query as needed
            select_query = "SELECT * FROM your_table LIMIT 10;"  # Change to your actual table
            cursor.execute(select_query)
            
            # Fetch all records
            records = cursor.fetchall()
            
            print(f"Total number of records: {cursor.rowcount}")
            print("Records:")
            for row in records:
                print(row)
                
    except mysql.connector.Error as error:
        print(f"Error while connecting to MySQL: {error}")
        
    finally:
        # Close the database connection
        if connection.is_connected():
            cursor.close()
            connection.close()
            print("MySQL connection is closed")

def generate_random_filename():
    """Generate a random filename with .py extension"""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}.py"

if __name__ == "__main__":
    print("Executing MySQL SELECT query...")
    execute_select_query()
    
    # Generate random filename
    random_filename = generate_random_filename()
    print(f"Random filename generated: {random_filename}")