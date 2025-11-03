const std = @import("std");
const random = std.crypto.random;

// Структура для хранения информации о точке
const Point = struct {
    x: f32,
    y: f32,
    
    // Метод для создания новой точки
    pub fn init(x: f32, y: f32) Point {
        return Point{ .x = x, .y = y };
    }
    
    // Метод для преобразования точки в строку
    pub fn toString(self: Point, allocator: std.mem.Allocator) ![]u8 {
        return try std.fmt.allocPrint(allocator, "Point(x: {}, y: {})", .{ self.x, self.y });
    }
};

pub fn main() !void {
    // Создаем экземпляр точки
    const point = Point.init(5.7, 9.3);
    
    // Генерируем случайное имя файла
    const random_filename = try generateRandomFileName();
    
    // Открываем файл для записи
    const file = try std.fs.cwd().createFile(random_filename, .{});
    defer file.close();
    
    // Подготавливаем данные для записи
    const output = try point.toString(std.heap.page_allocator);
    defer std.heap.page_allocator.free(output);
    
    // Записываем информацию о точке в файл
    try file.writeAll(output);
    
    std.debug.print("Point data saved to file: {s}\n", .{random_filename});
    std.debug.print("Point data: {s}\n", .{output});
}

// Функция для генерации случайного имени файла
fn generateRandomFileName() ![]const u8 {
    const allocator = std.heap.page_allocator;
    
    // Генерируем случайные символы для имени файла
    var random_bytes: [8]u8 = undefined;
    random.bytes(&random_bytes);
    
    // Преобразуем байты в шестнадцатеричное представление
    const hex_string = try std.fmt.allocPrint(allocator, "{s}", .{std.fmt.fmtSliceHexLower(&random_bytes)});
    defer allocator.free(hex_string);
    
    // Формируем полное имя файла
    return try std.fmt.allocPrint(allocator, "point_{}.txt", .{hex_string});
}