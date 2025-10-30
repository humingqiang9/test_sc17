# Armazenamento de Dados de Planilha em Array VBA

Este projeto contém códigos VBA para demonstrar como armazenar dados de uma planilha em um array e salvá-los em um arquivo com nome aleatório.

## Arquivos

1. **ArmazenarDadosArray.bas** - Código básico para armazenar dados em array e salvar em arquivo
2. **ArmazenarDadosArrayAvancado.bas** - Versão avançada com opções de formato e range específico

## Como usar

### Método básico:

1. Abra o Excel e pressione `ALT + F11` para abrir o editor VBA
2. No menu `Inserir`, selecione `Módulo`
3. Cole o conteúdo do arquivo `ArmazenarDadosArray.bas`
4. Execute a macro `ExemploPreencherPlanilha` para preencher a planilha com dados de exemplo
5. Execute a macro `ArmazenarDadosEmArrayESalvar` para armazenar os dados no array e salvá-los

### Método avançado:

1. Abra o Excel e pressione `ALT + F11` para abrir o editor VBA
2. No menu `Inserir`, selecione `Módulo`
3. Cole o conteúdo do arquivo `ArmazenarDadosArrayAvancado.bas`
4. Execute a macro `ArmazenarDadosEmArrayESalvarAvancado` para armazenar os dados com opções de formato
5. Ou execute `ExemploUsoComRangeEspecifico` após selecionar um range na planilha

## Funcionalidades

- Leitura de dados da planilha para um array bidimensional
- Geração de nome aleatório para o arquivo de saída (usando data/hora e número aleatório)
- Salvamento em diferentes formatos (TXT, CSV, DAT)
- Tratamento de diferentes tamanhos de planilha
- Opção de trabalhar com ranges específicos

## Observações

- O arquivo é salvo com um nome único baseado na data/hora e número aleatório
- O formato do arquivo pode ser escolhido na versão avançada
- O código funciona com qualquer tamanho de planilha dentro dos limites do Excel