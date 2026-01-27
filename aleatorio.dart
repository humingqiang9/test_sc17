class Pessoa {
  String nome;
  int idade;

  // Construtor nomeado
  Pessoa.comNome(this.nome);

  // Construtor padrão
  Pessoa.defaultConstructor(this.nome, this.idade);
}

void main() {
  // Usando o construtor nomeado
  var pessoa1 = Pessoa.comNome('João');
  print('Nome: ${pessoa1.nome}');

  // Usando o construtor padrão
  var pessoa2 = Pessoa.defaultConstructor('Maria', 30);
  print('Nome: ${pessoa2.nome}, Idade: ${pessoa2.idade}');
}