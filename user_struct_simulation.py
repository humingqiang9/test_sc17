import json
import random
import string
from datetime import datetime

# Определяем класс, аналогичный Rust-структуре User
class User:
    def __init__(self, name, age):
        self.name = name
        self.age = age

# Создаем экземпляр класса User
user = User("Иван", 30)

# Генерируем случайное имя файла
random_filename = f"user_data_{''.join(random.choices(string.ascii_letters + string.digits, k=8))}.json"

# Сохраняем данные в файл в формате JSON
with open(random_filename, 'w', encoding='utf-8') as file:
    json.dump({"name": user.name, "age": user.age}, file, ensure_ascii=False, indent=4)

print(f"Структура пользователя сохранена в файл: {random_filename}")