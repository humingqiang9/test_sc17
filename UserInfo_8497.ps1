# PowerShell script to get current user information
Write-Host "Getting current user information..."

# Get current user details
$userInfo = @{
    "UserName" = $env:USERNAME
    "UserDomain" = $env:USERDOMAIN
    "ComputerName" = $env:COMPUTERNAME
    "HomeDirectory" = $env:USERPROFILE
}

# Display user information
Write-Host "Current User Information:"
Write-Host "=========================="
Write-Host "Username: $($userInfo.UserName)"
Write-Host "Domain: $($userInfo.UserDomain)"
Write-Host "Computer: $($userInfo.ComputerName)"
Write-Host "Home Directory: $($userInfo.HomeDirectory)"

# Optional: Try to get full name (may not work on all systems)
try {
    $fullName = (Get-WmiObject -Class Win32_UserAccount -Filter "Name='$env:USERNAME'").FullName
    if ($fullName) {
        Write-Host "Full Name: $fullName"
    }
}
catch {
    Write-Host "Could not retrieve full name"
}

# Save user information to a text file as well
$outputPath = "UserInfo_" + (Get-Date -Format "yyyyMMdd_HHmmss") + ".txt"
$userInfo | Out-File -FilePath $outputPath
Write-Host "User information also saved to: $outputPath"
