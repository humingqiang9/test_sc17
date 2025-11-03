' VBA Code to fill Excel cells using loops
Sub FillCellsUsingLoops()
    Dim i As Integer
    Dim j As Integer
    
    ' Fill a 10x10 grid with numbers
    For i = 1 To 10
        For j = 1 To 10
            Cells(i, j).Value = "Row " & i & ", Col " & j
        Next j
    Next i
    
    ' Fill column A with sequential numbers
    For i = 1 To 20
        Cells(i, 1).Value = i
    Next i
    
    ' Fill row 1 with letters
    For i = 1 To 26
        Cells(1, i).Value = Chr(64 + i) ' A=65, B=66, etc.
    Next i
    
    ' Fill a diagonal with special markers
    For i = 2 To 11
        Cells(i, i).Value = "Diagonal " & (i - 1)
    Next i
    
    MsgBox "Cells filled successfully using loops!"
End Sub