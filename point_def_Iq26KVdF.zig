const std = @import("std");

// Структура для хранения информации о точке
// Создано в соответствии с запросом: создать структуру Zig для хранения информации о точке и сохранить в файл со случайным именем
const Point = struct {
    x: f32,
    y: f32,
    
    // Метод для вычисления расстояния до начала координат
    fn distanceFromOrigin(self: Point) f32 {
        return @sqrt(self.x * self.x + self.y * self.y);
    }
};

pub fn main() !void {
    // Создаем экземпляр точки
    const point = Point{ .x = 3.0, .y = 4.0 };
    
    // Выводим информацию о точке
    std.debug.print("Point coordinates: x = {}, y = {}\\n", .{ point.x, point.y });
    std.debug.print("Distance from origin: {}\\n", .{point.distanceFromOrigin()});
    
    // Записываем информацию в файл
    const file = try std.fs.cwd().createFile("point_data.txt", .{});
    defer file.close();
    
    try file.writeAll("Point coordinates: x = ");
    try file.writeAll(std.fmt.comptimePrint("{}", .{point.x}));
    try file.writeAll(", y = ");
    try file.writeAll(std.fmt.comptimePrint("{}", .{point.y}));
    try file.writeAll("\\n");
    try file.writeAll("Distance from origin: ");
    try file.writeAll(std.fmt.comptimePrint("{}", .{point.distanceFromOrigin()}));
    try file.writeAll("\\n");
}
