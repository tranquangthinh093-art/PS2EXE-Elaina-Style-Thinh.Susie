$ErrorActionPreference = 'Stop'
$url = 'https://raw.githubusercontent.com/tranquangthinh093-art/PS2EXE-Elaina-Style-Thinh.Susie/main/PS2EXE-Builder%20Elaina%20Edition.ps1'
$tempDir = Join-Path -Path $env:TEMP -ChildPath ('ps2exe_elaina_' + [Guid]::NewGuid().ToString('N'))
$tempScript = Join-Path -Path $tempDir -ChildPath 'PS2EXE-Builder Elaina Edition.ps1'

function Get-PowerShellHost {
    $pf = if ($env:ProgramW6432) { $env:ProgramW6432 } else { [Environment]::GetFolderPath('ProgramFiles') }
    $pwshStandard = Join-Path -Path $pf -ChildPath 'PowerShell\7\pwsh.exe'
    if (Test-Path -LiteralPath $pwshStandard -PathType Leaf) {
        return $pwshStandard
    }

    $pwshCmd = Get-Command -Name 'pwsh.exe' -CommandType Application -ErrorAction SilentlyContinue | Select-Object -First 1
    if ($pwshCmd -and $pwshCmd.Source) {
        return $pwshCmd.Source
    }

    $winPs = Join-Path -Path $env:WINDIR -ChildPath 'System32\WindowsPowerShell\v1.0\powershell.exe'
    if (Test-Path -LiteralPath $winPs -PathType Leaf) {
        return $winPs
    }
    return 'powershell.exe'
}

try {
    [Net.ServicePointManager]::SecurityProtocol = [Net.ServicePointManager]::SecurityProtocol -bor [Net.SecurityProtocolType]::Tls12
    [void](New-Item -Path $tempDir -ItemType Directory -Force)
    Invoke-RestMethod -Uri $url -OutFile $tempScript -ErrorAction Stop
    $psExe = Get-PowerShellHost
    Start-Process -FilePath $psExe -ArgumentList "-NoProfile -ExecutionPolicy Bypass -STA -WindowStyle Hidden -File `"$tempScript`"" -PassThru -Wait | Out-Null
} finally {
    if (Test-Path -LiteralPath $tempDir) {
        Remove-Item -LiteralPath $tempDir -Recurse -Force -ErrorAction SilentlyContinue
    }
}