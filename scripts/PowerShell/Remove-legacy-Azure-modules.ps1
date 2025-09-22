Write-Host "Starting cleanup of legacy Azure PowerShell modules..."

# Remove all AzureRM.* modules
Get-Module -ListAvailable | Where-Object { $_.Name -like "AzureRM.*" } | ForEach-Object {
    Write-Host "Removing module: $($_.Name)"
    Uninstall-Module -Name $_.Name -AllVersions -Force
}

# Remove AzureRM root module
if (Get-Module -ListAvailable -Name AzureRM) {
    Write-Host "Removing module: AzureRM"
    Uninstall-Module -Name AzureRM -AllVersions -Force
}

# Remove all Azure.* modules
Get-Module -ListAvailable | Where-Object { $_.Name -like "Azure.*" } | ForEach-Object {
    Write-Host "Removing module: $($_.Name)"
    Uninstall-Module -Name $_.Name -AllVersions -Force
}

# Remove Azure root module
if (Get-Module -ListAvailable -Name Azure) {
    Write-Host "Removing module: Azure"
    Uninstall-Module -Name Azure -AllVersions -Force
}

Write-Host "Legacy Azure PowerShell modules cleanup complete."
