# PowerShell script to generate another PowerShell script that gets current user info

# Generate a random filename for the output script
$randomName = "UserInfo_" + (Get-Random -Maximum 9999) + ".ps1"

# Content for the generated script
$scriptContent = @'
# Generated script to get current user information
Write-Host "Getting current user information..."

# Get current user details
$userInfo = @{
    "UserName" = $env:USERNAME
    "UserDomain" = $env:USERDOMAIN
    "ComputerName" = $env:COMPUTERNAME
    "UserFullName" = (Get-WmiObject -Class Win32_UserAccount -Filter "Name='$env:USERNAME'").FullName
    "HomeDirectory" = $env:USERPROFILE
    "SID" = (Get-WmiObject -Class Win32_UserAccount -Filter "Name='$env:USERNAME'").SID
}

# Display user information
Write-Host "Current User Information:"
Write-Host "=========================="
Write-Host "Username: $($userInfo.UserName)"
Write-Host "Domain: $($userInfo.UserDomain)"
Write-Host "Computer: $($userInfo.ComputerName)"
Write-Host "Full Name: $($userInfo.UserFullName)"
Write-Host "Home Directory: $($userInfo.HomeDirectory)"
Write-Host "SID: $($userInfo.SID)"

# Save user information to a text file as well
$outputPath = "UserInfo_" + (Get-Date -Format "yyyyMMdd_HHmmss") + ".txt"
$userInfo | Out-File -FilePath $outputPath
Write-Host "User information also saved to: $outputPath"
'@

# Write the content to the randomly named file
$scriptContent | Out-File -FilePath $randomName -Encoding UTF8

Write-Host "Created PowerShell script: $randomName"
Write-Host "To run it, execute: .\$randomName"