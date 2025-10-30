#!/usr/bin/env python3
"""
MySQL SELECT Query Script
This script connects to a MySQL database and executes a SELECT query.
"""

import mysql.connector
from mysql.connector import Error
import os
from dotenv import load_dotenv

# Load environment variables from .env file (if exists)
load_dotenv()

def connect_to_mysql():
    """
    Establish a connection to the MySQL database.
    You can configure connection parameters via environment variables or modify the function.
    """
    try:
        # You can modify these connection parameters as needed
        connection = mysql.connector.connect(
            host=os.getenv('DB_HOST', 'localhost'),
            database=os.getenv('DB_NAME', 'your_database_name'),
            user=os.getenv('DB_USER', 'your_username'),
            password=os.getenv('DB_PASSWORD', 'your_password'),
            port=os.getenv('DB_PORT', 3306)
        )
        
        if connection.is_connected():
            print("Successfully connected to MySQL database")
            return connection
    except Error as e:
        print(f"Error while connecting to MySQL: {e}")
        return None

def execute_select_query(connection, query):
    """
    Execute a SELECT query and return the results.
    """
    try:
        cursor = connection.cursor()
        cursor.execute(query)
        
        # Fetch all rows from the executed query
        records = cursor.fetchall()
        
        # Get column names
        column_names = [desc[0] for desc in cursor.description]
        
        print(f"Column names: {column_names}")
        print(f"Number of records: {len(records)}")
        
        # Print the results
        for row in records:
            print(row)
            
        return records, column_names
        
    except Error as e:
        print(f"Error while executing SELECT query: {e}")
        return None, None
    finally:
        if cursor:
            cursor.close()

def main():
    """
    Main function to connect to MySQL and execute a SELECT query.
    """
    connection = connect_to_mysql()
    
    if connection:
        try:
            # Example SELECT query - modify as needed
            select_query = "SELECT * FROM your_table_name LIMIT 10;"
            
            print(f"Executing query: {select_query}")
            records, columns = execute_select_query(connection, select_query)
            
            if records:
                print("\nQuery executed successfully!")
            else:
                print("\nNo records found or query failed.")
                
        finally:
            # Close the database connection
            if connection.is_connected():
                connection.close()
                print("MySQL connection is closed")

if __name__ == "__main__":
    main()