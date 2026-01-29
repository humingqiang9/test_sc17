<?php
// MySQL Database Connection Script

$host = 'localhost';
$dbname = 'your_database_name';
$username = 'your_username';
$password = 'your_password';

// Create connection
$conn = new mysqli($host, $username, $password, $dbname);

// Check connection
if ($conn->connect_error) {
    die("Connection failed: " . $conn->connect_error);
}

echo "Connected successfully to MySQL database";

// Example: Save data to database
// Prepare and bind (example with a users table)
$stmt = $conn->prepare("INSERT INTO users (name, email) VALUES (?, ?)");
$stmt->bind_param("ss", $name, $email);

// Set parameters and execute
$name = "John Doe";
$email = "john@example.com";
$stmt->execute();

echo "\nRecord inserted successfully";

$stmt->close();
$conn->close();
?>
