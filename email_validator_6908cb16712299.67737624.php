<?php
/**
 * Validates an email address
 * 
 * @param string $email The email address to validate
 * @return bool True if the email is valid, false otherwise
 */
function validateEmail($email) {
    // Using PHP's built-in filter_var function with FILTER_VALIDATE_EMAIL
    return filter_var($email, FILTER_VALIDATE_EMAIL) !== false;
}

// Example usage:
// $email = "example@example.com";
// if (validateEmail($email)) {
//     echo "Valid email";
// } else {
//     echo "Invalid email";
// }
?>