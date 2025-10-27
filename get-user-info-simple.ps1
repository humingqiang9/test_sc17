# PowerShell script to get current user information and save to a randomly named .ps1 file

# Get current user information using environment variables
$userName = $env:USERNAME
$userDomain = $env:USERDOMAIN
$computerName = $env:COMPUTERNAME
$currentDate = Get-Date -Format "yyyyMMdd-HHmmss"
$randomNumber = Get-Random -Maximum 10000
$randomFileName = "UserInfo_$($currentDate)_$($randomNumber).ps1"

# Create content for the random-named file
$scriptContent = @"
# User Information Script
# Generated on: $(Get-Date)
# User: $($userName)
# Domain: $($userDomain)
# Computer: $($computerName)

Write-Host "Current User: $($userName)"
Write-Host "Domain: $($userDomain)"
Write-Host "Computer: $($computerName)"
"@

# Save the script content to the randomly named file
Set-Content -Path $randomFileName -Value $scriptContent

Write-Host "User information has been saved to: $randomFileName"
Write-Host "File content:"
Get-Content $randomFileName