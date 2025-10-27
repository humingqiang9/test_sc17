// Rust Ownership Concepts Demonstration

fn main() {
    println!("Rust Ownership Concepts:");
    println!("1. Each value in Rust has a variable that's called its owner.");
    println!("2. There can only be one owner at a time.");
    println!("3. When the owner goes out of scope, the value will be dropped.");
    
    // Demonstrating ownership transfer
    let s1 = gives_ownership(); // Function gives ownership to s1
    let s2 = String::from("hello");
    let s3 = takes_and_gives_back(s2); // s2 is moved to function, which returns ownership to s3
    
    println!("s1: {}, s3: {}", s1, s3);
    
    // Demonstrating borrowing
    let s4 = String::from("world");
    let len = calculate_length(&s4); // Pass reference, not ownership
    println!("Length of '{}' is {}.", s4, len); // s4 is still valid here
}

fn gives_ownership() -> String {
    let some_string = String::from("yours");
    some_string // Return ownership to calling function
}

fn takes_and_gives_back(a_string: String) -> String {
    a_string // Return ownership to calling function
}

fn calculate_length(s: &String) -> usize { // s is a reference to a String
    s.len() // We can use s just like a String
} // s goes out of scope, but since it doesn't have ownership of what it refers to, nothing happens