// Demonstração de tratamento de erros em Zig com union enums

// Definindo um tipo de erro personalizado
const MyError = error{
    FileNotFound,
    PermissionDenied,
    InvalidInput,
    NetworkError,
};

// Union enum para representar um resultado que pode ser sucesso ou erro
const Result = union(enum) {
    success: i32,
    error: MyError,
};

// Outra forma de representar um resultado é usando o tipo padrão error union (anyerror!T)
const StandardResult = MyError!i32;

// Função que demonstra diferentes tipos de retorno
fn divide(a: i32, b: i32) MyError!f32 {
    if (b == 0) {
        return MyError.InvalidInput;
    }
    return @as(f32, @floatFromInt(a)) / @as(f32, @floatFromInt(b));
}

// Função que retorna nosso union enum personalizado
fn calculate(x: i32, y: i32) Result {
    if (x < 0 or y < 0) {
        return Result{ .error = MyError.InvalidInput };
    }
    
    if (y == 0) {
        return Result{ .error = MyError.InvalidInput };
    }
    
    return Result{ .success = x * y };
}

// Função que demonstra o uso de try para propagar erros
fn processValue(value: i32) MyError!i32 {
    if (value < 0) {
        return MyError.InvalidInput;
    }
    
    const result = try divide(value, 2);
    return @as(i32, @intFromFloat(result));
}

pub fn main() void {
    std.debug.print("Demonstração de tratamento de erros em Zig\\n", .{});
    
    // Testando a função calculate com union enum personalizado
    const result1 = calculate(10, 5);
    switch (result1) {
        .success => |value| std.debug.print("Resultado: {d}\\n", .{value}),
        .error => |err| std.debug.print("Erro: {any}\\n", .{err}),
    }
    
    const result2 = calculate(-5, 10);
    switch (result2) {
        .success => |value| std.debug.print("Resultado: {d}\\n", .{value}),
        .error => |err| std.debug.print("Erro: {any}\\n", .{err}),
    }
    
    // Testando a função com error union
    const result3 = divide(10, 2) catch |err| {
        std.debug.print("Erro na divisão: {any}\\n", .{err});
        return;
    };
    std.debug.print("Divisão: {d}\\n", .{result3});
    
    const result4 = divide(10, 0) catch |err| {
        std.debug.print("Erro na divisão: {any}\\n", .{err});
    };
    
    // Testando a função processValue
    const result5 = processValue(20) catch |err| {
        std.debug.print("Erro no processamento: {any}\\n", .{err});
        return;
    };
    std.debug.print("Valor processado: {d}\\n", .{result5});
    
    const result6 = processValue(-5) catch |err| {
        std.debug.print("Erro no processamento: {any}\\n", .{err});
    };
}

const std = @import("std");