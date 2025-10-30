Sub ArmazenarDadosEmArrayESalvar()
    ' Declaração de variáveis
    Dim dadosArray() As Variant
    Dim ultimaLinha As Long
    Dim ultimaColuna As Long
    Dim i As Long, j As Long
    Dim nomeArquivo As String
    Dim caminhoArquivo As String
    
    ' Obter os dados da planilha ativa
    With ActiveSheet
        ultimaLinha = .Cells(.Rows.Count, 1).End(xlUp).Row
        ultimaColuna = .Cells(1, .Columns.Count).End(xlToLeft).Column
        
        ' Carregar dados em um array
        ReDim dadosArray(1 To ultimaLinha, 1 To ultimaColuna)
        
        For i = 1 To ultimaLinha
            For j = 1 To ultimaColuna
                dadosArray(i, j) = .Cells(i, j).Value
            Next j
        Next i
    End With
    
    ' Gerar nome aleatório para o arquivo
    Randomize
    nomeArquivo = "dados_" & Format(Now, "yyyymmdd_hhmmss") & "_" & Int(Rnd() * 10000) & ".txt"
    caminhoArquivo = ThisWorkbook.Path & "\" & nomeArquivo
    
    ' Salvar os dados em um arquivo de texto
    Dim fileNum As Integer
    fileNum = FreeFile
    
    Open caminhoArquivo For Output As #fileNum
    For i = 1 To UBound(dadosArray, 1)
        Dim linha As String
        linha = ""
        For j = 1 To UBound(dadosArray, 2)
            If j = 1 Then
                linha = dadosArray(i, j)
            Else
                linha = linha & vbTab & dadosArray(i, j)
            End If
        Next j
        Print #fileNum, linha
    Next i
    Close #fileNum
    
    MsgBox "Dados salvos com sucesso em: " & caminhoArquivo
End Sub

Sub ExemploPreencherDadosTeste()
    ' Preenche a planilha com dados de teste para demonstração
    Dim i As Long, j As Long
    
    ' Limpar dados antigos
    Cells.Clear
    
    ' Cabeçalhos
    Cells(1, 1).Value = "Nome"
    Cells(1, 2).Value = "Idade"
    Cells(1, 3).Value = "Cidade"
    
    ' Dados de exemplo
    For i = 2 To 6
        Cells(i, 1).Value = "Pessoa " & (i - 1)
        Cells(i, 2).Value = 20 + (i * 3)
        Cells(i, 3).Value = "Cidade " & (i - 1)
    Next i
    
    MsgBox "Dados de teste preenchidos na planilha!"
End Sub