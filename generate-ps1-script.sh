#!/bin/bash

# Bash脚本：生成PowerShell脚本以获取当前用户信息并保存到随机命名的.ps1文件中

# 生成PowerShell脚本内容
cat > get_current_user_info.ps1 << 'EOF'
# 获取当前用户信息
$userInfo = @{
    Username = $env:USERNAME
    UserDomain = $env:USERDOMAIN
    ComputerName = $env:COMPUTERNAME
    UserProfile = $env:USERPROFILE
    HomePath = $env:HOMEPATH
    AllUsersProfile = $env:ALLUSERSPROFILE
}

# 生成随机文件名
$randomFileName = [System.IO.Path]::GetRandomFileName() + ".ps1"

# 将用户信息保存到随机命名的.ps1文件
$content = @"
# 当前用户信息
`$userInfo = @{
    Username = "$($userInfo.Username)"
    UserDomain = "$($userInfo.UserDomain)"
    ComputerName = "$($userInfo.ComputerName)"
    UserProfile = "$($userInfo.UserProfile)"
    HomePath = "$($userInfo.HomePath)"
    AllUsersProfile = "$($userInfo.AllUsersProfile)"
}
"@

# 保存到随机命名的.ps1文件
$content | Out-File -FilePath $randomFileName -Encoding UTF8

Write-Host "用户信息已保存到文件: $randomFileName"

# 显示用户信息
Write-Host "当前用户信息："
$userInfo | Format-List
EOF

echo "PowerShell脚本已生成: get_current_user_info.ps1"