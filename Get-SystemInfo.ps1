# Função PowerShell para obter informações do sistema e salvar em um arquivo com nome aleatório
function Get-SystemInfo {
    # Obtém várias informações do sistema
    $systemInfo = @{
        ComputerName = $env:COMPUTERNAME
        UserName = $env:USERNAME
        OS = (Get-CimInstance -ClassName Win32_OperatingSystem).Caption
        OSVersion = (Get-CimInstance -ClassName Win32_OperatingSystem).Version
        Architecture = $env:PROCESSOR_ARCHITECTURE
        TotalPhysicalMemory = (Get-CimInstance -ClassName Win32_ComputerSystem).TotalPhysicalMemory
        FreePhysicalMemory = (Get-CimInstance -ClassName Win32_OperatingSystem).FreePhysicalMemory
        TotalVirtualMemory = (Get-CimInstance -ClassName Win32_OperatingSystem).TotalVirtualMemorySize
        FreeVirtualMemory = (Get-CimInstance -ClassName Win32_OperatingSystem).FreeVirtualMemory
        Processor = (Get-CimInstance -ClassName Win32_Processor).Name
        LogicalProcessors = (Get-CimInstance -ClassName Win32_ComputerSystem).NumberOfLogicalProcessors
        LastBootTime = (Get-CimInstance -ClassName Win32_OperatingSystem).LastBootUpTime
        LocalTime = Get-Date
        DiskInfo = Get-CimInstance -ClassName Win32_LogicalDisk | Select-Object DeviceID, Size, FreeSpace
    }

    # Gera um nome de arquivo aleatório
    $randomFileName = "SystemInfo_" + (Get-Date -Format "yyyyMMdd_HHmmss") + "_" + (Get-Random -Maximum 9999) + ".txt"
    
    # Converte as informações para string e salva no arquivo
    $output = "Sistema Information Report`n"
    $output += "=" * 50 + "`n"
    $output += "Gerado em: $((Get-Date).ToString())`n`n"
    
    foreach ($key in $systemInfo.Keys) {
        if ($key -eq "DiskInfo") {
            $output += "$key:`n"
            foreach ($disk in $systemInfo[$key]) {
                $output += "  $($disk.DeviceID): Total Size: $([math]::Round($disk.Size / 1GB, 2)) GB, Free Space: $([math]::Round($disk.FreeSpace / 1GB, 2)) GB`n"
            }
        } else {
            $output += "$key`: $($systemInfo[$key])`n"
        }
    }
    
    # Salva o conteúdo no arquivo
    $output | Out-File -FilePath $randomFileName -Encoding UTF8
    
    Write-Host "Informações do sistema salvas em: $randomFileName"
    return $randomFileName
}

# Chama a função para testar
Get-SystemInfo