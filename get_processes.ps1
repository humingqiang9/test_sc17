# PowerShell script to get list of processes and save to a file with random name

# Generate a random filename
$randomName = [System.IO.Path]::GetRandomFileName() -replace '\.', ''  # Remove extension to get pure random string
$fileName = "${randomName}.txt"
$outputPath = Join-Path $PSScriptRoot $fileName

# Get the list of processes and export to the file
Get-Process | Out-File -FilePath $outputPath

Write-Output "Process list saved to: $outputPath"