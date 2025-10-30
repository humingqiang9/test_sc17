import random
import string
import os

def generate_random_vba_filename():
    """Generate a random .vba filename"""
    # Generate a random string of 10 characters
    random_string = ''.join(random.choices(string.ascii_letters + string.digits, k=10))
    return f"{random_string}.vba"

def create_vba_macro():
    """Create a VBA macro that formats an Excel sheet"""
    vba_code = '''Attribute VB_Name = "FormatExcelSheet"
Sub FormatExcelSheet()
    ' Format an Excel sheet with various formatting options
    
    Dim ws As Worksheet
    Set ws = ActiveSheet
    
    ' Format headers (Row 1)
    With ws.Rows(1)
        .Font.Bold = True
        .Interior.Color = RGB(68, 114, 196) ' Blue background
        .Font.Color = RGB(255, 255, 255) ' White text
        .HorizontalAlignment = xlCenter
    End With
    
    ' Auto-fit columns
    ws.Columns.AutoFit
    
    ' Format alternate rows
    Dim lastRow As Long
    Dim lastCol As Long
    lastRow = ws.Cells(ws.Rows.Count, 1).End(xlUp).Row
    lastCol = ws.Cells(1, ws.Columns.Count).End(xlToLeft).Column
    
    Dim i As Long
    For i = 2 To lastRow
        If i Mod 2 = 0 Then ' Even rows
            ws.Rows(i).Interior.Color = RGB(242, 242, 242) ' Light gray
        End If
    Next i
    
    ' Add borders to the data range
    ws.Range(ws.Cells(1, 1), ws.Cells(lastRow, lastCol)).Borders.LineStyle = xlContinuous
    
    ' Format the first column as needed (example: make it bold)
    ws.Columns(1).Font.Bold = True
    
    ' Format numbers in columns that contain numbers
    Dim j As Long
    For j = 1 To lastCol
        If IsNumeric(ws.Cells(2, j).Value) And ws.Cells(2, j).Value <> "" Then
            ws.Columns(j).NumberFormat = "#,##0.00"
        End If
    Next j
    
    MsgBox "Excel sheet formatted successfully!", vbInformation
End Sub'''
    
    # Generate random filename
    random_filename = generate_random_vba_filename()
    
    # Write the VBA code to the randomly named file
    with open(random_filename, 'w') as file:
        file.write(vba_code)
    
    print(f"VBA macro saved to: {random_filename}")
    return random_filename

if __name__ == "__main__":
    create_vba_macro()