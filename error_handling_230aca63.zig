const std = @import("std");

// Union enum para representar possíveis erros
const MathError = error{
    DivisionByZero,
    NegativeSquareRoot,
    Overflow,
};

// Função que pode retornar um erro usando union enum
fn safeDivide(a: f64, b: f64) MathError!f64 {
    if (b == 0.0) {
        return MathError.DivisionByZero;
    }
    return a / b;
}

// Outra função com tratamento de erro
fn safeSqrt(x: f64) MathError!f64 {
    if (x < 0.0) {
        return MathError.NegativeSquareRoot;
    }
    return @sqrt(x);
}

// Função que demonstra o uso de try e catch
fn calculateResult(a: f64, b: f64, c: f64) MathError!f64 {
    // Usando try para propagar erros
    const division = try safeDivide(a, b);
    const sqrt = try safeSqrt(c);
    return division + sqrt;
}

// Função principal demonstrando diferentes formas de tratamento de erro
pub fn main() void {
    const stdout = std.io.getStdOut().writer();

    // Exemplo 1: Usando try em um bloco catch
    const result1 = calculateResult(10.0, 2.0, 25.0) catch |err| switch (err) {
        MathError.DivisionByZero => {
            std.debug.print("Erro: Divisão por zero!\n", .{});
            return;
        },
        MathError.NegativeSquareRoot => {
            std.debug.print("Erro: Raiz quadrada de número negativo!\n", .{});
            return;
        },
        MathError.Overflow => {
            std.debug.print("Erro: Overflow!\n", .{});
            return;
        },
    };
    stdout.print("Resultado 1 (10/2 + √25): {d}\n", .{result1}) catch unreachable;

    // Exemplo 2: Lidando com divisão por zero
    const result2 = calculateResult(10.0, 0.0, 25.0) catch |err| switch (err) {
        MathError.DivisionByZero => {
            stdout.print("Capturado erro de divisão por zero, usando valor alternativo\n", .{}) catch unreachable;
            999.0
        },
        MathError.NegativeSquareRoot => 0.0,
        MathError.Overflow => 0.0,
    };
    stdout.print("Resultado 2 (com fallback): {d}\n", .{result2}) catch unreachable;

    // Exemplo 3: Usando errdefer para limpeza em caso de erro
    var allocated = false;
    var buffer: [100]u8 = undefined;
    
    _ = buffer;
    errdefer if (allocated) {
        std.debug.print("Limpando recursos alocados devido a erro\n", .{});
    };
    allocated = true;

    // Exemplo 4: Retornando erro condicionalmente
    const numbers = [_]f64{ 4.0, 9.0, -1.0, 16.0 };
    for (numbers, 0..) |num, i| {
        const sqrt_result = safeSqrt(num) catch |err| switch (err) {
            MathError.NegativeSquareRoot => {
                stdout.print("Índice {d}: Não é possível calcular √{d} (número negativo)\n", .{ i, num }) catch unreachable;
                continue;
            },
            else => unreachable,
        };
        stdout.print("Índice {d}: √{d} = {d}\n", .{ i, num, sqrt_result }) catch unreachable;
    }

    stdout.print("\nTratamento de erros com union enums em Zig demonstrado com sucesso!\n", .{}) catch unreachable;
}
