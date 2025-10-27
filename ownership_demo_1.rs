// Rust Ownership Demonstration

fn main() {
    // Example 1: Basic ownership transfer
    println!("=== Example 1: Basic Ownership Transfer ===");
    let s1 = String::from("hello");
    let s2 = s1; // s1's ownership is moved to s2
    // println!("{}", s1); // This would cause a compile error: value borrowed here after move
    println!("s2 = {}", s2);

    // Example 2: Ownership with functions
    println!("\n=== Example 2: Ownership with Functions ===");
    let s3 = String::from("world");
    take_ownership(s3); // s3's ownership is moved to the function
    // println!("{}", s3); // This would cause a compile error
    let x = 5;
    make_copy(x); // x is copied (not moved) because it's an integer (Copy trait)
    println!("x still exists after function call: {}", x); // This works fine

    // Example 3: Returning values and scope
    println!("\n=== Example 3: Returning Values and Scope ===");
    let s4 = String::from("hello");
    let (s5, len) = calculate_length_with_return(s4);
    println!("The length of '{}' is {}.", s5, len);

    // Example 4: References (borrowing)
    println!("\n=== Example 4: References (Borrowing) ===");
    let s6 = String::from("hello");
    let len_ref = calculate_length_with_reference(&s6); // &s6 creates a reference
    println!("The length of '{}' is {}.", s6, len_ref); // s6 is still valid here

    // Example 5: Mutable references
    println!("\n=== Example 5: Mutable References ===");
    let mut s7 = String::from("hello");
    println!("Before modification: {}", s7);
    change(&mut s7); // Pass mutable reference
    println!("After modification: {}", s7);

    // Example 6: Preventing multiple mutable references
    println!("\n=== Example 6: Preventing Multiple Mutable References ===");
    let mut s8 = String::from("hello");
    
    {
        let r1 = &mut s8;
        println!("First mutable reference: {}", r1);
    } // r1 goes out of scope, so we can create a new reference
    
    let r2 = &mut s8;
    println!("New mutable reference: {}", r2);
}

// Function that takes ownership of a String
fn take_ownership(some_string: String) {
    println!("The string '{}' is now owned by this function", some_string);
} // some_string goes out of scope and is dropped

// Function that works with a copy (not move) because integers implement the Copy trait
fn make_copy(some_integer: i32) {
    println!("The integer value is: {}", some_integer);
} // some_integer goes out of scope, but nothing special happens

// Function that takes ownership and returns ownership
fn calculate_length_with_return(s: String) -> (String, usize) {
    let length = s.len(); // len() returns the length of a String
    (s, length) // Return both the String and its length
}

// Function that uses a reference (borrowing)
fn calculate_length_with_reference(s: &String) -> usize { // s is a reference to a String
    s.len() // We can use s just like a String
} // s goes out of scope, but since it doesn't have ownership of what it refers to, nothing happens

// Function that modifies a mutable reference
fn change(some_string: &mut String) {
    some_string.push_str(", world"); // push_str() appends a literal to a String
}