import random
import string
import os
from datetime import datetime

def generate_random_powershell_script():
    # Generate a random filename for the PowerShell script
    random_number = random.randint(1000, 9999)
    random_filename = f"UserInfo_{random_number}.ps1"
    
    # PowerShell script content to get current user information
    powershell_script = '''# PowerShell script to get current user information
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
'''
    
    # Write the PowerShell script to the randomly named file
    with open(random_filename, 'w') as file:
        file.write(powershell_script)
    
    print(f"Created PowerShell script: {random_filename}")
    print(f"Script content saved to: {os.path.abspath(random_filename)}")

if __name__ == "__main__":
    generate_random_powershell_script()