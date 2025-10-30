# Template em Nim para gerar código repetitivo
# Este exemplo demonstra como usar templates para gerar código de forma genérica

import std/macros

# Template para criar funções de acesso a campos de um tipo
template createGetter(T: type, fieldName: untyped): untyped =
  proc `get fieldName`(obj: T): typeof(obj.fieldName) =
    return obj.fieldName

# Template para criar funções de impressão para diferentes tipos
template printFields(obj: untyped) =
  for key, value in obj.fields:
    echo key, ": ", value

# Template para criar estruturas com métodos básicos
template createBasicStruct(name: untyped, fields: untyped) =
  type
    name = object
      fields
  proc init(): name =
    result = name()
  proc toString(obj: name): string =
    result = $obj

# Exemplo de uso do template para criar uma estrutura de Pessoa
type
  Pessoa = object
    nome: string
    idade: int
    email: string

# Usando o template para criar getters
createGetter(Pessoa, nome)
createGetter(Pessoa, idade)
createGetter(Pessoa, email)

# Template para criar validações repetitivas
template validateField(obj: untyped, field: untyped, condition: untyped, errorMsg: string) =
  if not condition:
    raise newException(ValueError, errorMsg)

# Exemplo de uso
proc validarPessoa(p: Pessoa) =
  validateField(p, p.nome, p.nome.len > 0, "Nome não pode ser vazio")
  validateField(p, p.idade, p.idade >= 0, "Idade deve ser positiva")
  validateField(p, p.email, p.email.contains("@"), "Email inválido")

# Template para criar funções de teste
template criarTeste(nomeTeste: string, corpoTeste: untyped) =
  proc `run nomeTeste`() =
    echo "Executando teste: ", nomeTeste
    corpoTeste
    echo "Teste ", nomeTeste, " passou!"

# Exemplo de uso dos templates
when isMainModule:
  var pessoa1: Pessoa
  pessoa1.nome = "João"
  pessoa1.idade = 30
  pessoa1.email = "joao@example.com"
  
  echo "Nome: ", pessoa1.getnome()
  echo "Idade: ", pessoa1.getidade()
  echo "Email: ", pessoa1.getemail()
  
  validarPessoa(pessoa1)
  echo "Pessoa válida!"
  
  # Usando template de teste
  criarTeste("ValidarNome", 
    let p = Pessoa(nome: "Maria", idade: 25, email: "maria@example.com")
    assert p.getnome() == "Maria"
  )
  
  runValidarNome()