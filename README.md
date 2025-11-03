# Macro VBA para Armazenar Dados de Planilha em Array e Salvar com Nome Aleatório

Este projeto contém uma macro em VBA (Visual Basic for Applications) que demonstra como:

1. Armazenar dados de uma planilha Excel em um array
2. Gerar um nome de arquivo aleatório
3. Salvar os dados em um arquivo de texto ou CSV

## Arquivos incluídos

- `SaveSheetDataToArray.bas`: Código VBA com duas macros:
  - `SaveSheetDataWithRandomName()`: Salva os dados em formato TXT
  - `SaveSheetDataToCSVWithRandomName()`: Salva os dados em formato CSV
- `exemplo_dados/dados_teste.csv`: Arquivo de exemplo com dados para teste

## Como usar

1. Abra o Excel e pressione `ALT + F11` para abrir o Editor do VBA
2. No Editor do VBA, vá para `Inserir > Módulo`
3. Cole o código contido no arquivo `SaveSheetDataToArray.bas` no módulo
4. Volte para a planilha Excel com os dados que deseja salvar
5. Pressione `ALT + F8`, selecione uma das macros e clique em Executar:
   - `SaveSheetDataWithRandomName` para salvar em formato TXT
   - `SaveSheetDataToCSVWithRandomName` para salvar em formato CSV

## Funcionalidades

- Lê todos os dados da planilha ativa (da célula A1 até a última célula com dados)
- Armazena os dados em um array bidimensional
- Gera um nome de arquivo aleatório baseado na data/hora e um número aleatório
- Salva os dados em um arquivo no mesmo diretório do arquivo Excel
- Exibe uma mensagem de confirmação com o caminho do arquivo salvo

## Formato do nome do arquivo

O nome do arquivo segue o padrão: `DadosPlanilha_yyyymmdd_hhmmss_nnnn.ext`
- `yyyymmdd`: Ano, mês e dia (ex: 20231225 para 25/12/2023)
- `hhmmss`: Hora, minuto e segundo (ex: 143055 para 14:30:55)
- `nnnn`: Número aleatório de até 4 dígitos
- `ext`: Extensão do arquivo (.txt ou .csv)