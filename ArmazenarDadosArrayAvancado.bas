Sub ArmazenarDadosEmArrayESalvarAvancado()
    ' Declaração de variáveis
    Dim dadosArray() As Variant
    Dim ultimaLinha As Long
    Dim ultimaColuna As Long
    Dim i As Long, j As Long
    Dim nomeArquivo As String
    Dim caminhoArquivo As String
    Dim formatoArquivo As String
    
    ' Definir a planilha ativa (pode ser alterado conforme necessário)
    Dim ws As Worksheet
    Set ws = ActiveSheet
    
    ' Encontrar a última linha e coluna com dados
    ultimaLinha = ws.Cells(ws.Rows.Count, "A").End(xlUp).Row
    ultimaColuna = ws.Cells(1, ws.Columns.Count).End(xlToLeft).Column
    
    ' Redimensionar o array para armazenar os dados
    ReDim dadosArray(1 To ultimaLinha, 1 To ultimaColuna)
    
    ' Preencher o array com os dados da planilha
    For i = 1 To ultimaLinha
        For j = 1 To ultimaColuna
            dadosArray(i, j) = ws.Cells(i, j).Value
        Next j
    Next i
    
    ' Permitir que o usuário escolha o formato do arquivo
    Dim resposta As Integer
    resposta = MsgBox("Escolha o formato para salvar os dados:" & vbCrLf & _
                     "Clique em SIM para TXT" & vbCrLf & _
                     "Clique em NÃO para CSV" & vbCrLf & _
                     "Clique em CANCELAR para salvar como DAT", _
                     vbYesNoCancel + vbQuestion, "Formato do Arquivo")
    
    ' Determinar formato com base na escolha do usuário
    Select Case resposta
        Case vbYes
            formatoArquivo = ".txt"
        Case vbNo
            formatoArquivo = ".csv"
        Case vbCancel
            formatoArquivo = ".dat"
    End Select
    
    ' Gerar nome aleatório para o arquivo
    Randomize
    nomeArquivo = "Dados_" & Format(Now, "ddmmyyyy_hhmmss") & "_" & Int(Rnd() * 10000) & formatoArquivo)
    caminhoArquivo = Environ("TEMP") & "\" & nomeArquivo  ' Salvar no diretório temporário
    
    ' Salvar os dados do array em um arquivo
    Dim fileNum As Integer
    fileNum = FreeFile
    
    Open caminhoArquivo For Output As #fileNum
    
    For i = 1 To UBound(dadosArray, 1)
        Dim linhaTexto As String
        linhaTexto = ""
        
        For j = 1 To UBound(dadosArray, 2)
            If j = 1 Then
                linhaTexto = dadosArray(i, j)
            Else
                ' Usar tab para .txt, vírgula para .csv e ponto-e-vírgula para .dat
                Select Case formatoArquivo
                    Case ".txt"
                        linhaTexto = linhaTexto & vbTab & dadosArray(i, j)
                    Case ".csv"
                        linhaTexto = linhaTexto & "," & dadosArray(i, j)
                    Case ".dat"
                        linhaTexto = linhaTexto & ";" & dadosArray(i, j)
                End Select
            End If
        Next j
        
        Print #fileNum, linhaTexto
    Next i
    
    Close #fileNum
    
    ' Mostrar mensagem de confirmação
    MsgBox "Dados armazenados no array e salvos com sucesso no arquivo: " & nomeArquivo & vbCrLf & _
           "Local: " & caminhoArquivo
End Sub

Sub ExemploUsoComRangeEspecifico()
    ' Exemplo de como usar a técnica com um range específico em vez da planilha inteira
    Dim dadosArray() As Variant
    Dim rng As Range
    Dim celula As Range
    Dim i As Long
    Dim nomeArquivo As String
    Dim caminhoArquivo As String
    
    ' Definir um range específico (pode ser alterado conforme necessário)
    Set rng = Selection ' Usa a seleção atual como exemplo
    
    ' Se nenhuma célula estiver selecionada, usar um range padrão
    If rng Is Nothing Or rng.Count = 1 And rng.Value = "" Then
        Set rng = Range("A1:C10") ' Range padrão
    End If
    
    ' Redimensionar o array
    ReDim dadosArray(1 To rng.Rows.Count, 1 To rng.Columns.Count)
    
    ' Preencher o array com os dados do range
    i = 1
    For Each celula In rng.Rows
        Dim j As Long
        j = 1
        Dim celulaColuna As Range
        For Each celulaColuna In celula.Columns
            dadosArray(i, j) = celulaColuna.Value
            j = j + 1
        Next celulaColuna
        i = i + 1
    Next celula
    
    ' Gerar nome aleatório para o arquivo
    Randomize
    nomeArquivo = "Dados_Range_" & Format(Now, "ddmmyyyy_hhmmss") & "_" & Int(Rnd() * 10000) & ".txt"
    caminhoArquivo = Environ("TEMP") & "\" & nomeArquivo
    
    ' Salvar os dados
    Dim fileNum As Integer
    fileNum = FreeFile
    
    Open caminhoArquivo For Output As #fileNum
    
    For i = 1 To UBound(dadosArray, 1)
        Dim linhaTexto As String
        linhaTexto = ""
        
        For j = 1 To UBound(dadosArray, 2)
            If j = 1 Then
                linhaTexto = dadosArray(i, j)
            Else
                linhaTexto = linhaTexto & vbTab & dadosArray(i, j)
            End If
        Next j
        
        Print #fileNum, linhaTexto
    Next i
    
    Close #fileNum
    
    MsgBox "Dados do range selecionado armazenados no array e salvos com sucesso no arquivo: " & nomeArquivo
End Sub