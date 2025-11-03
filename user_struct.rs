use std::fs::File;
use std::io::Write;

struct User {
    name: String,
    age: u32,
}

fn main() -> Result<(), Box<dyn std::error::Error>> {
    // Создаем экземпляр структуры User
    let user = User {
        name: String::from("Иван"),
        age: 30,
    };

    // Генерируем случайное имя файла
    let random_filename = format!("user_data_{}.txt", generate_random_string(8));
    
    // Сохраняем структуру в файл в простом текстовом формате
    let mut file = File::create(&random_filename)?;
    writeln!(file, "name: {}", user.name)?;
    writeln!(file, "age: {}", user.age)?;
    
    println!("Структура пользователя сохранена в файл: {}", random_filename);
    Ok(())
}

// Функция для генерации псевдослучайной строки на основе текущего времени
fn generate_random_string(length: usize) -> String {
    use std::time::{SystemTime, UNIX_EPOCH};
    
    let mut seed = SystemTime::now()
        .duration_since(UNIX_EPOCH)
        .unwrap()
        .as_nanos() as usize;
    
    const CHARSET: &[u8] = b"ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789";
    let charset_len = CHARSET.len();
    
    let mut result = String::new();
    
    for _ in 0..length {
        seed = (seed * 1103515245 + 12345) & 0x7fffffff; // простой линейный конгруэнтный генератор
        let idx = seed % charset_len;
        result.push(CHARSET[idx] as char);
    }
    
    result
}