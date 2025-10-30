// Demonstração de tratamento de erros em Zig com union enums
const std = @import("std");

// Definindo um union enum para representar resultados que podem ser sucesso ou erro
const Resultado = union(enum) {
    sucesso: i32,
    erro: ErroTipo,
};

// Definindo um enum para os tipos de erro
const ErroTipo = enum {
    divisao_por_zero,
    valor_invalido,
    overflow,
};

// Função que pode retornar sucesso ou erro
fn dividir(a: i32, b: i32) Resultado {
    if (b == 0) {
        return Resultado{ .erro = ErroTipo.divisao_por_zero };
    }
    
    if (a == std.math.minInt(i32) and b == -1) {
        return Resultado{ .erro = ErroTipo.overflow };
    }
    
    return Resultado{ .sucesso = @divTrunc(a, b) };
}

// Função que demonstra tratamento de erro
fn processarDivisao(a: i32, b: i32) void {
    const resultado = dividir(a, b);
    
    // Usando switch para tratar diferentes casos do union enum
    switch (resultado) {
        case (.sucesso) => |valor| {
            std.debug.print("Resultado da divisão: {d}\n", .{valor});
        },
        case (.erro) => |erro| {
            std.debug.print("Erro encontrado: {s}\n", .{@tagName(erro)});
            
            // Tratamento específico para cada tipo de erro
            switch (erro) {
                ErroTipo.divisao_por_zero => {
                    std.debug.print("  -> Não é possível dividir por zero!\n", .{});
                },
                ErroTipo.valor_invalido => {
                    std.debug.print("  -> Valor fornecido é inválido!\n", .{});
                },
                ErroTipo.overflow => {
                    std.debug.print("  -> Ocorreu um overflow na operação!\n", .{});
                },
            }
        },
    }
}

pub fn main() void {
    std.debug.print("Demonstração de tratamento de erros em Zig com union enums\n\n", .{});
    
    // Testando diferentes casos
    processarDivisao(10, 2);   // Deve funcionar
    processarDivisao(10, 0);   // Deve dar erro de divisão por zero
    processarDivisao(10, 3);   // Deve funcionar
    processarDivisao(std.math.minInt(i32), -1); // Deve dar erro de overflow
}