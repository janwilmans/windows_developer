<#
    Windows 11 - install Brave browser via winget.
    Safe to re-run: does nothing if Brave is already installed.

    Making Brave the default browser can't be scripted on Windows 11;
    set it once in Settings > Apps > Default apps > Brave.

    Usage: powershell -ExecutionPolicy Bypass -File windows_11_install_brave.ps1
#>

if (-not (Get-Command winget -ErrorAction SilentlyContinue)) {
    throw "winget not found; install 'App Installer' from the Microsoft Store first."
}

winget list --id Brave.Brave --exact --accept-source-agreements | Out-Null
if ($LASTEXITCODE -eq 0) {
    Write-Host "Brave is already installed."
    return
}

winget install --id Brave.Brave --exact --silent --accept-package-agreements --accept-source-agreements
if ($LASTEXITCODE -ne 0) { throw "winget failed with exit code $LASTEXITCODE" }
Write-Host "Brave installed."
