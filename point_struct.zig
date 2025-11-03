const std = @import("std");
const print = std.debug.print;

// Структура для хранения информации о точке
const Point = struct {
    x: f32,
    y: f32,
};

pub fn main() !void {
    // Создаем экземпляр точки
    const point = Point{ .x = 3.5, .y = 7.2 };
    
    // Выводим информацию о точке
    print("Point coordinates: x = {}, y = {}\n", .{ point.x, point.y });
    
    // Сохраняем информацию в файл со случайным именем
    const random_name = try generateRandomFileName();
    const file = try std.fs.cwd().createFile(random_name, .{});
    defer file.close();
    
    try file.writeAll(try std.fmt.allocPrint(std.heap.page_allocator, "Point coordinates: x = {}, y = {}\n", .{ point.x, point.y }));
    
    print("Point data saved to file: {s}\n", .{random_name});
}

// Функция для генерации случайного имени файла
fn generateRandomFileName() ![]const u8 {
    const allocator = std.heap.page_allocator;
    var buf: [16]u8 = undefined;
    const random = std.crypto.random;
    
    for (&buf) |*b| {
        b.* = random.intRangeAtMost(u8, 'a', 'z');
    }
    
    return try std.fmt.allocPrint(allocator, "point_data_{}.txt", .{std.fmt.fmtSliceHexLower(&buf[0..8])});
}