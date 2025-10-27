use std::fs::File;
use std::io::Write;
use serde::{Deserialize, Serialize};
use serde_json;
use std::time::{SystemTime, UNIX_EPOCH};

#[derive(Serialize, Deserialize, Debug)]
struct User {
    name: String,
    age: u32,
}

fn generate_random_filename() -> String {
    let now = SystemTime::now()
        .duration_since(UNIX_EPOCH)
        .expect("Time went backwards");
    format!("user_data_{}.json", now.as_nanos())
}

fn main() {
    let user = User {
        name: String::from("John Doe"),
        age: 30,
    };

    let random_filename = generate_random_filename();
    
    let user_json = serde_json::to_string(&user).expect("Serialization failed");
    let mut file = File::create(&random_filename).expect("File creation failed");
    file.write_all(user_json.as_bytes()).expect("Write failed");
    
    println!("User data saved to file: {}", random_filename);
}