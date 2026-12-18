#Requires -RunAsAdministrator
<#
    Windows 11 - remove Copilot app packages.
    Removes Copilot for all existing users and deprovisions it so new
    profiles don't get it. Re-run after feature updates; they may reinstall it.

    Pair with windows_11_hmi_dev_disable_ai.reg to block it via policy.

    Usage: powershell -ExecutionPolicy Bypass -File windows_11_remove_copilot.ps1
           add -IncludeM365 to also remove the "Microsoft 365 Copilot" app
#>
param(
    [switch]$IncludeM365
)

$patterns = @('*Copilot*')
if ($IncludeM365) { $patterns += 'Microsoft.MicrosoftOfficeHub' }

foreach ($pattern in $patterns) {
    $packages = Get-AppxPackage -AllUsers -Name $pattern
    if (-not $packages) { Write-Host "No installed package matches $pattern" }
    foreach ($pkg in $packages) {
        Write-Host "Removing $($pkg.PackageFullName)"
        try { Remove-AppxPackage -AllUsers -Package $pkg.PackageFullName -ErrorAction Stop }
        catch { Write-Warning "Failed to remove $($pkg.Name): $($_.Exception.Message)" }
    }

    $provisioned = Get-AppxProvisionedPackage -Online | Where-Object DisplayName -like $pattern
    foreach ($prov in $provisioned) {
        Write-Host "Deprovisioning $($prov.PackageName)"
        try { Remove-AppxProvisionedPackage -Online -PackageName $prov.PackageName -ErrorAction Stop | Out-Null }
        catch { Write-Warning "Failed to deprovision $($prov.DisplayName): $($_.Exception.Message)" }
    }
}

Write-Host "Done. Also import windows_11_hmi_dev_disable_ai.reg to block reinstall via policy."
