# Check if Azure CLI is installed
$azCliInstalled = Get-Command az -ErrorAction SilentlyContinue

if ($azCliInstalled) {
    Write-Host "Azure CLI is already installed. Version info:"
    az --version
} else {
    Write-Host "Azure CLI not found. Installing..."
    
    # Download and install Azure CLI MSI
    Invoke-WebRequest -Uri https://aka.ms/installazurecliwindows -OutFile .\AzureCLI.msi
    Start-Process msiexec.exe -Wait -ArgumentList '/I AzureCLI.msi /quiet'
    Remove-Item .\AzureCLI.msi

    Write-Host "Azure CLI installation complete."
}
