// Rust Ownership Demo
// This program demonstrates the core concept of ownership in Rust

fn main() {
    // Example 1: Basic ownership transfer
    println!("=== Example 1: Basic Ownership Transfer ===");
    let s1 = String::from("hello");
    let s2 = s1; // s1's ownership is moved to s2
    // println!("{}", s1); // This would cause a compile error: value borrowed here after move
    println!("s2: {}", s2);

    // Example 2: Ownership with functions
    println!("\n=== Example 2: Ownership with Functions ===");
    let s3 = String::from("world");
    take_ownership(s3); // s3's ownership is moved to the function
    // println!("{}", s3); // This would cause a compile error
    
    let x = 5;
    make_copy(x); // x is copied (not moved) because it's an integer (Copy trait)
    println!("x is still accessible after make_copy: {}", x); // This works fine

    // Example 3: Functions that return values and transfer ownership
    println!("\n=== Example 3: Functions Returning Values ===");
    let s4 = String::from("hello");
    let s5 = take_and_give_back(s4); // s4 is moved to function, function returns ownership to s5
    println!("s5: {}", s5);

    // Example 4: References and borrowing
    println!("\n=== Example 4: References and Borrowing ===");
    let s6 = String::from("hello");
    let len = calculate_length(&s6); // &s6 creates a reference to s6 (no ownership transfer)
    println!("The length of '{}' is {}.", s6, len); // s6 is still valid here

    // Example 5: Mutable references
    println!("\n=== Example 5: Mutable References ===");
    let mut s7 = String::from("hello");
    println!("Before change: {}", s7);
    change(&mut s7); // Pass mutable reference
    println!("After change: {}", s7);

    // Example 6: Preventing multiple mutable references
    println!("\n=== Example 6: Borrowing Rules ===");
    let mut s8 = String::from("hello");
    
    {
        let r1 = &mut s8; // First mutable borrow
        println!("Inside scope with mutable borrow: {}", r1);
    } // r1 goes out of scope here
    
    let r2 = &s8; // Now we can create an immutable borrow
    let r3 = &s8; // Multiple immutable borrows are allowed
    println!("r2: {}, r3: {}", r2, r3);
}

// Function that takes ownership of a String
fn take_ownership(some_string: String) {
    println!("Received string: {}", some_string);
    // some_string goes out of scope here and is dropped
}

// Function that works with a copy (for types that implement Copy trait)
fn make_copy(some_integer: i32) {
    println!("Received integer: {}", some_integer);
    // some_integer goes out of scope, but since it's Copy, nothing special happens
}

// Function that takes ownership and returns it
fn take_and_give_back(a_string: String) -> String {
    a_string // Return ownership to the calling function
}

// Function that takes a reference (borrows the value)
fn calculate_length(s: &String) -> usize { // s is a reference to a String
    s.len() // We can use the reference just like the original value
} // s goes out of scope, but since it doesn't have ownership, nothing happens

// Function that takes a mutable reference
fn change(some_string: &mut String) {
    some_string.push_str(", world"); // Modify the original string through the reference
}