# PowerShell script to get list of processes and save to a file with random name

# Get the list of processes
$processes = Get-Process

# Generate a random filename
$randomName = "processes_" + (Get-Random -Maximum 99999) + ".txt"

# Save the processes to the file
$processes | Out-File -FilePath $randomName -Encoding UTF8

Write-Host "Process list saved to: $randomName"