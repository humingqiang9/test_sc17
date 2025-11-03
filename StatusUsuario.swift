enum StatusUsuario {
    case convidado(nome: String)
    case autenticado(id: Int, nome: String, email: String)
    case premium(id: Int, nome: String, email: String, nivel: Int)
    case suspenso(motivo: String, data: String)
}

// Exemplo de uso
let usuario1 = StatusUsuario.convidado(nome: "Ana")
let usuario2 = StatusUsuario.autenticado(id: 123, nome: "Carlos", email: "carlos@email.com")
let usuario3 = StatusUsuario.premium(id: 456, nome: "Mariana", email: "mariana@premium.com", nivel: 2)
let usuario4 = StatusUsuario.suspenso(motivo: "Violação de termos", data: "2023-06-15")

// Switch para lidar com os diferentes casos
func descreverStatus(usuario: StatusUsuario) -> String {
    switch usuario {
    case .convidado(let nome):
        return "Usuário convidado: \(nome)"
    case .autenticado(let id, let nome, _):
        return "Usuário autenticado: \(nome) (ID: \(id))"
    case .premium(let id, let nome, _, let nivel):
        return "Usuário premium: \(nome) (Nível: \(nivel), ID: \(id))"
    case .suspenso(let motivo, let data):
        return "Usuário suspenso: \(motivo) desde \(data)"
    }
}

print(descreverStatus(usuario: usuario1))
print(descreverStatus(usuario: usuario2))
print(descreverStatus(usuario: usuario3))
print(descreverStatus(usuario: usuario4))