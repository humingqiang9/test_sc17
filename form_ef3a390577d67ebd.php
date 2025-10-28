<?php
// PHP script for form processing
// This script handles form submission and saves data to a file with a random name

// Function to generate a random filename
function generateRandomFilename($extension = 'txt') {
    $characters = '0123456789abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ';
    $randomString = '';
    for ($i = 0; $i < 10; $i++) {
        $randomString .= $characters[rand(0, strlen($characters) - 1)];
    }
    return $randomString . '.' . $extension;
}

// Check if the form was submitted
if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    // Collect form data
    $formData = [];
    
    // Process all form fields
    foreach ($_POST as $key => $value) {
        $formData[$key] = htmlspecialchars($value, ENT_QUOTES, 'UTF-8');
    }
    
    // Generate a random filename for saving the data
    $randomFileName = generateRandomFilename('txt');
    $filePath = __DIR__ . '/' . $randomFileName;
    
    // Prepare data to save
    $dataToSave = "Form Submission Data:\n";
    $dataToSave .= "Date: " . date('Y-m-d H:i:s') . "\n";
    $dataToSave .= "------------------------\n";
    
    foreach ($formData as $field => $value) {
        $dataToSave .= "$field: $value\n";
    }
    
    $dataToSave .= "\n";
    
    // Save form data to file with random name
    if (file_put_contents($filePath, $dataToSave)) {
        echo "<h2>Form submitted successfully!</h2>";
        echo "<p>Your data has been saved to: <strong>$randomFileName</strong></p>";
        echo "<p>Saved data:</p><pre>$dataToSave</pre>";
    } else {
        echo "<h2>Error saving form data!</h2>";
        echo "<p>Could not save the form data to a file.</p>";
    }
} else {
    // Display a simple form for testing
    echo '<!DOCTYPE html>
    <html>
    <head>
        <title>Form Processing Example</title>
    </head>
    <body>
        <h1>Sample Form</h1>
        <form method="post" action="">
            <p>
                <label for="name">Name:</label><br>
                <input type="text" id="name" name="name" required>
            </p>
            <p>
                <label for="email">Email:</label><br>
                <input type="email" id="email" name="email" required>
            </p>
            <p>
                <label for="message">Message:</label><br>
                <textarea id="message" name="message"></textarea>
            </p>
            <p>
                <input type="submit" value="Submit">
            </p>
        </form>
    </body>
    </html>';
}
?>