$ErrorActionPreference = 'Stop'
$url = 'https://raw.githubusercontent.com/tranquangthinh093-art/PS2EXE-Elaina-Style-Thinh.Susie/main/PS2EXE-Builder%20Elaina%20Edition.ps1'
$tempDir = Join-Path -Path $env:TEMP -ChildPath ('ps2exe_elaina_' + [Guid]::NewGuid().ToString('N'))
$tempScript = Join-Path -Path $tempDir -ChildPath 'PS2EXE-Builder Elaina Edition.ps1'

try {
    [Net.ServicePointManager]::SecurityProtocol = [Net.ServicePointManager]::SecurityProtocol -bor [Net.SecurityProtocolType]::Tls12
    [void](New-Item -Path $tempDir -ItemType Directory -Force)
    Invoke-RestMethod -Uri $url -OutFile $tempScript -ErrorAction Stop
    $psExe = Join-Path -Path $env:WINDIR -ChildPath 'System32\WindowsPowerShell\v1.0\powershell.exe'
    if (-not (Test-Path -LiteralPath $psExe -PathType Leaf)) { $psExe = 'powershell.exe' }
    Start-Process -FilePath $psExe -ArgumentList "-NoProfile -ExecutionPolicy Bypass -STA -WindowStyle Hidden -File `"$tempScript`"" -PassThru -Wait | Out-Null
} finally {
    if (Test-Path -LiteralPath $tempDir) {
        Remove-Item -LiteralPath $tempDir -Recurse -Force -ErrorAction SilentlyContinue
    }
}