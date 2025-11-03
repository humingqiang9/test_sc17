# Template em Nim para gerar código repetitivo
# Este template demonstra como usar macros para gerar código repetitivo

import macros

# Macro para gerar múltiplas funções de acesso a campos de um objeto
macro generateAccessors*(objName: untyped, fields: varargs[untyped]): untyped =
  result = newStmtList()
  
  for field in fields:
    let getterName = ident("get" & $field[0])
    let setterName = ident("set" & $field[0])
    
    # Gerar função getter
    let getter = quote do:
      proc `getterName`(obj: `objName`): untyped =
        return obj.`field[0]`
    
    # Gerar função setter
    let setter = quote do:
      proc `setterName`(obj: var `objName`, value: untyped) =
        obj.`field[0]` = value
    
    result.add(getter)
    result.add(setter)

# Exemplo de uso do template
type
  Pessoa = object
    nome*: string
    idade*: int
    email*: string

# Gerar automaticamente getters e setters
generateAccessors(Pessoa, (nome, string), (idade, int), (email, string))

# Template para gerar código de impressão de objetos
macro generatePrinter*(objName: untyped, fields: varargs[untyped]): untyped =
  result = newStmtList()
  
  var printStmt = newCall("stdout.write", newLit(""))
  printStmt.add(newLit($objName & ": "))
  
  for i, field in fields:
    if i > 0:
      printStmt.add(newLit(", "))
    printStmt.add(newLit($field[0] & "="))
    printStmt.add(newDotExpr(newIdentNode("obj"), field[0]))
  
  let printer = quote do:
    proc printObj(obj: `objName`) =
      import std/streams
      let s = `printStmt`
      echo s
  
  result.add(printer)

# Exemplo de uso do template de impressão
generatePrinter(Pessoa, (nome, string), (idade, int), (email, string))

# Template para criar funções de validação
macro generateValidators*(objName: untyped, fields: varargs[untyped]): untyped =
  result = newStmtList()
  
  for field in fields:
    let validatorName = ident("validate" & $field[0])
    
    # Criar função de validação genérica
    let validator = quote do:
      proc `validatorName`(value: untyped): bool =
        # Validação simples - pode ser expandida
        result = value != ""
    
    result.add(validator)

# Exemplo de uso do template de validação
generateValidators(Pessoa, (nome, string), (email, string))

when isMainModule:
  var pessoa1: Pessoa
  pessoa1.nome = "João"
  pessoa1.idade = 30
  pessoa1.email = "joao@example.com"
  
  echo "Nome: ", pessoa1.getnome()
  echo "Idade: ", pessoa1.getidade()
  pessoa1.setidade(35)
  echo "Nova idade: ", pessoa1.getidade()
  
  printObj(pessoa1)
  
  echo "Nome válido: ", validatenome(pessoa1.nome)
  echo "Email válido: ", validateemail(pessoa1.email)