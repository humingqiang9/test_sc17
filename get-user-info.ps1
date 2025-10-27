# PowerShell脚本：获取当前用户信息并保存到随机命名的.ps1文件中

# 获取当前用户信息
$userInfo = Get-ComputerInfo | Select-Object WindowsProductName, WindowsVersion, CurrentTimeZone
$currentPrincipal = [System.Security.Principal.WindowsIdentity]::GetCurrent()
$username = $currentPrincipal.Name
$userSID = $currentPrincipal.User

# 创建包含用户信息的脚本内容
$scriptContent = @"
# 当前用户信息
`$userInfo = @{
    Username = "$username"
    SID = "$userSID"
    WindowsProductName = "$($userInfo.WindowsProductName)"
    WindowsVersion = "$($userInfo.WindowsVersion)"
    CurrentTimeZone = "$($userInfo.CurrentTimeZone)"
}

# 显示用户信息
Write-Host "当前用户信息："
`$userInfo | Format-List

# 也可以直接输出用户信息
`$userInfo
"@

# 生成随机文件名
$randomFileName = [System.IO.Path]::GetRandomFileName() + ".ps1"

# 保存到随机命名的.ps1文件
$scriptContent | Out-File -FilePath $randomFileName -Encoding UTF8

Write-Host "用户信息已保存到文件: $randomFileName"