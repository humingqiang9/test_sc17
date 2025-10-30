# Programa Haskell: Leitura de Entrada e Gravação em Arquivo com Nome Aleatório

Este repositório contém um programa Haskell que lê entrada do usuário e salva em um arquivo com nome aleatório.

## Funcionalidades

- Lê entrada do usuário linha por linha até que uma linha vazia seja inserida
- Gera um nome de arquivo aleatório combinando:
  - Um número aleatório (até 5 dígitos)
  - Um timestamp no formato YYYYMMDD_HHMMSS
- Salva o conteúdo digitado em um arquivo com o nome gerado

## Como Executar

Para executar este programa, você precisa ter o Glasgow Haskell Compiler (GHC) instalado:

```bash
# Instale o GHC (no Debian/Ubuntu)
sudo apt-get install ghc

# Compile o programa
ghc random_file_writer.hs -o random_file_writer

# Execute o programa
./random_file_writer
```

Alternativamente, você pode usar o interpretador Haskell:

```bash
runhaskell random_file_writer.hs
```

## Exemplo de Uso

Após executar o programa:

```
Programa para salvar entrada do usuário em arquivo com nome aleatório
Digite seu texto (pressione Enter em uma linha vazia para finalizar):
Esta é uma linha de exemplo
Esta é outra linha
Aqui vai mais uma linha

Texto salvo no arquivo: random_output_12345_20231201_153022.txt
```

O programa criará um arquivo com um nome como `random_output_12345_20231201_153022.txt` contendo o texto digitado.

## Estrutura do Código

- `generateRandomFileName`: Função que gera um nome de arquivo aleatório
- `readUserInput`: Função que lê a entrada do usuário até uma linha vazia
- `main`: Função principal que coordena a execução do programa