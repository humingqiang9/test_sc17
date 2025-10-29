' VBA function to calculate the sum of cells in a given range
Function SumCells(rng As Range) As Double
    Dim cell As Range
    Dim total As Double
    
    total = 0
    
    ' Loop through each cell in the range and add its value to the total
    For Each cell In rng
        If IsNumeric(cell.Value) Then
            total = total + cell.Value
        End If
    Next cell
    
    SumCells = total
End Function

' Alternative VBA function using the built-in SUM function
Function CalculateSum(rng As Range) As Double
    CalculateSum = Application.WorksheetFunction.Sum(rng)
End Function