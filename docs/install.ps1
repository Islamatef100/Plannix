# Plannix for Windows x64. Run in PowerShell as your normal Windows user.
& {
    $ErrorActionPreference = 'Stop'
    $ProgressPreference = 'SilentlyContinue'
    if ($env:OS -ne 'Windows_NT' -or ![Environment]::Is64BitOperatingSystem) {
        throw 'Plannix requires 64-bit Windows.'
    }
    if (Get-Process -Name Plannix -ErrorAction SilentlyContinue) {
        throw 'Save your work, close Plannix and run this command again.'
    }

    $base = 'https://github.com/Islamatef100/Plannix/releases/latest/download'
    $folder = Join-Path ([IO.Path]::GetTempPath()) ('Plannix-' + [guid]::NewGuid().ToString('N'))
    $setup = Join-Path $folder 'Plannix-Setup.exe'
    $sums = Join-Path $folder 'SHA256SUMS.txt'
    New-Item -ItemType Directory -Path $folder | Out-Null
    try {
        Write-Host 'Downloading the latest Plannix installer...'
        Invoke-WebRequest -UseBasicParsing -Uri "$base/SHA256SUMS.txt" -OutFile $sums
        $entries = @(Get-Content -LiteralPath $sums | Where-Object { $_ -match '^[a-fA-F0-9]{64}\s+\*?Plannix-Setup\.exe\s*$' })
        if ($entries.Count -ne 1) { throw 'Missing or ambiguous installer checksum. Setup stopped.' }
        $expected = $entries[0].Substring(0,64)
        Invoke-WebRequest -UseBasicParsing -Uri "$base/Plannix-Setup.exe" -OutFile $setup
        if ((Get-FileHash -Algorithm SHA256 -LiteralPath $setup).Hash -ne $expected) {
            throw 'Installer checksum mismatch. Setup stopped. Please retry later.'
        }
        Write-Host 'SHA-256 verified. Installing Plannix...'
        $process = Start-Process -FilePath $setup -ArgumentList '/quiet' -Wait -PassThru
        if ($process.ExitCode -ne 0) { throw "Setup failed (exit code $($process.ExitCode)). Close Plannix and try the interactive installer." }
        Write-Host 'Plannix is installed. Open it from the Start menu.' -ForegroundColor Green
    } finally {
        foreach ($file in @($setup, $sums)) {
            if (Test-Path -LiteralPath $file) { Remove-Item -LiteralPath $file -Force }
        }
        [IO.Directory]::Delete($folder)
    }
}
