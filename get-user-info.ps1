# PowerShell script to get current user information and save to a randomly named .ps1 file

# Get current user information
$userInfo = Get-ComputerInfo | Select-Object WindowsProductName, WindowsVersion, CsUserName, CsDomain
$currentDate = Get-Date -Format "yyyyMMdd-HHmmss"
$randomNumber = Get-Random -Maximum 10000
$randomFileName = "UserInfo_$($currentDate)_$($randomNumber).ps1"

# Create content for the random-named file
$scriptContent = @"
# User Information Script
# Generated on: $(Get-Date)
# User: $($userInfo.CsUserName)
# Domain: $($userInfo.CsDomain)
# Windows Product: $($userInfo.WindowsProductName)
# Windows Version: $($userInfo.WindowsVersion)

Write-Host "Current User: $($userInfo.CsUserName)"
Write-Host "Domain: $($userInfo.CsDomain)"
Write-Host "Windows Version: $($userInfo.WindowsProductName) $($userInfo.WindowsVersion)"
"@

# Save the script content to the randomly named file
Set-Content -Path $randomFileName -Value $scriptContent

Write-Host "User information has been saved to: $randomFileName"
Write-Host "File content:"
Get-Content $randomFileName