const std = @import("std");
const Point = struct {
    x: f32,
    y: f32,
};

pub fn main() !void {
    const point = Point{ .x = 3.5, .y = 7.2 };
    
    // Генерация случайного имени файла
    var prng = std.rand.DefaultPrng.init(@as(u64, @intFromPtr(&point)));
    var random = prng.random();
    
    var filename_buffer: [64]u8 = undefined;
    const filename = try std.fmt.bufPrint(&filename_buffer, "point_data_{}.txt", .{random.int(u32)});
    
    const file = try std.fs.cwd().createFile(filename, .{});
    defer file.close();
    
    // Запись информации о точке в файл
    try file.writer().print("Point coordinates: x={}, y={}\n", .{ point.x, point.y });
    
    std.debug.print("Point data saved to file: {s}\n", .{filename});
}