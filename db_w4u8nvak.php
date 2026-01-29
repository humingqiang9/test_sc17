<?php
// MySQL Database Connection Script

$host = 'localhost';
$port = 3306;
$username = 'your_username';
$password = 'your_password';
$database = 'your_database';

// Create connection
$conn = new mysqli($host, $username, $password, $database, $port);

// Check connection
if ($conn->connect_error) {
    die("Connection failed: " . $conn->connect_error);
}

echo "Connected successfully to MySQL database: " . $database . "\n";

// Example: Query the database
$sql = "SELECT 1 as test";
$result = $conn->query($sql);

if ($result) {
    echo "Query executed successfully.\n";
}

// Close connection
$conn->close();
?>
