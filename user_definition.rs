/// Структура пользователя с полями имя и возраст
struct User {
    name: String,
    age: u32,
}

// Пример использования структуры
fn main() {
    let user = User {
        name: String::from("Alice"),
        age: 30,
    };
    
    println!("User: {}, Age: {}", user.name, user.age);
}