import os
import random
import string
import getpass
import pwd
import datetime

def get_current_user_info():
    """获取当前用户信息"""
    username = getpass.getuser()
    user_info = pwd.getpwnam(username)
    
    return {
        'username': username,
        'fullname': user_info.pw_gecos.split(',')[0] if user_info.pw_gecos else username,
        'uid': user_info.pw_uid,
        'gid': user_info.pw_gid,
        'home_dir': user_info.pw_dir,
        'shell': user_info.pw_shell,
        'login_time': datetime.datetime.now().strftime("%Y-%m-%d %H:%M:%S")
    }

def generate_powershell_script(user_info):
    """生成PowerShell脚本内容"""
    script_content = f'''# 当前用户信息
Write-Host "用户名: {user_info["username"]}"
Write-Host "全名: {user_info["fullname"]}"
Write-Host "用户ID: {user_info["uid"]}"
Write-Host "组ID: {user_info["gid"]}"
Write-Host "主目录: {user_info["home_dir"]}"
Write-Host "默认Shell: {user_info["shell"]}"
Write-Host "信息获取时间: {user_info["login_time"]}"

# 也可以使用环境变量获取用户名
Write-Host "当前登录用户名: $env:USERNAME"
Write-Host "用户域: $env:USERDOMAIN"
Write-Host "用户配置文件路径: $env:USERPROFILE"
'''
    return script_content

def generate_random_filename():
    """生成随机的.ps1文件名"""
    random_part = ''.join(random.choices(string.ascii_letters + string.digits, k=10))
    return f"UserInfo_{random_part}.ps1"

def main():
    # 获取当前用户信息
    user_info = get_current_user_info()
    
    # 生成PowerShell脚本内容
    script_content = generate_powershell_script(user_info)
    
    # 生成随机文件名
    random_filename = generate_random_filename()
    
    # 将内容保存到随机命名的.ps1文件中
    with open(random_filename, 'w', encoding='utf-8') as f:
        f.write(script_content)
    
    print(f"用户信息已保存到文件: {random_filename}")
    print(f"文件内容如下:\n{script_content}")

if __name__ == "__main__":
    main()