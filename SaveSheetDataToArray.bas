Attribute VB_Name = "SaveSheetDataToArray"
Sub SaveSheetDataWithRandomName()
    ' Declaração de variáveis
    Dim ws As Worksheet
    Dim dadosArray() As Variant
    Dim ultimaLinha As Long
    Dim ultimaColuna As Long
    Dim i As Long, j As Long
    Dim caminhoArquivo As String
    Dim nomeArquivo As String
    
    ' Define a planilha ativa
    Set ws = ActiveSheet
    
    ' Encontra a última linha e coluna com dados
    ultimaLinha = ws.Cells(ws.Rows.Count, 1).End(xlUp).Row
    ultimaColuna = ws.Cells(1, ws.Columns.Count).End(xlToLeft).Column
    
    ' Redimensiona o array para armazenar os dados
    ReDim dadosArray(1 To ultimaLinha, 1 To ultimaColuna)
    
    ' Preenche o array com os dados da planilha
    For i = 1 To ultimaLinha
        For j = 1 To ultimaColuna
            dadosArray(i, j) = ws.Cells(i, j).Value
        Next j
    Next i
    
    ' Gera um nome de arquivo aleatório
    nomeArquivo = "DadosPlanilha_" & Format(Now, "yyyymmdd_hhmmss") & "_" & Int(Rnd() * 10000) & ".txt"
    caminhoArquivo = ThisWorkbook.Path & "\" & nomeArquivo
    
    ' Salva os dados do array em um arquivo de texto
    Dim fileNum As Integer
    fileNum = FreeFile
    
    Open caminhoArquivo For Output As #fileNum
    For i = 1 To ultimaLinha
        Dim linha As String
        linha = ""
        For j = 1 To ultimaColuna
            If j = 1 Then
                linha = dadosArray(i, j)
            Else
                linha = linha & vbTab & dadosArray(i, j)
            End If
        Next j
        Print #fileNum, linha
    Next i
    Close #fileNum
    
    ' Mostra mensagem de confirmação
    MsgBox "Dados salvos com sucesso em: " & caminhoArquivo
End Sub

Sub SaveSheetDataToCSVWithRandomName()
    ' Versão alternativa que salva em CSV
    Dim ws As Worksheet
    Dim dadosArray() As Variant
    Dim ultimaLinha As Long
    Dim ultimaColuna As Long
    Dim i As Long, j As Long
    Dim caminhoArquivo As String
    Dim nomeArquivo As String
    
    ' Define a planilha ativa
    Set ws = ActiveSheet
    
    ' Encontra a última linha e coluna com dados
    ultimaLinha = ws.Cells(ws.Rows.Count, 1).End(xlUp).Row
    ultimaColuna = ws.Cells(1, ws.Columns.Count).End(xlToLeft).Column
    
    ' Redimensiona o array para armazenar os dados
    ReDim dadosArray(1 To ultimaLinha, 1 To ultimaColuna)
    
    ' Preenche o array com os dados da planilha
    For i = 1 To ultimaLinha
        For j = 1 To ultimaColuna
            dadosArray(i, j) = ws.Cells(i, j).Value
        Next j
    Next i
    
    ' Gera um nome de arquivo aleatório
    nomeArquivo = "DadosPlanilha_" & Format(Now, "yyyymmdd_hhmmss") & "_" & Int(Rnd() * 10000) & ".csv"
    caminhoArquivo = ThisWorkbook.Path & "\" & nomeArquivo
    
    ' Salva os dados do array em um arquivo CSV
    Dim fileNum As Integer
    fileNum = FreeFile
    
    Open caminhoArquivo For Output As #fileNum
    For i = 1 To ultimaLinha
        Dim linha As String
        linha = ""
        For j = 1 To ultimaColuna
            If j > 1 Then linha = linha & ","
            ' Adiciona aspas ao redor de valores que contêm vírgula ou aspas
            Dim valor As String
            valor = CStr(dadosArray(i, j))
            If InStr(valor, ",") > 0 Or InStr(valor, """") > 0 Or InStr(valor, vbCrLf) > 0 Then
                valor = """" & Replace(valor, """", """""") & """"
            End If
            linha = linha & valor
        Next j
        Print #fileNum, linha
    Next i
    Close #fileNum
    
    ' Mostra mensagem de confirmação
    MsgBox "Dados CSV salvos com sucesso em: " & caminhoArquivo
End Sub