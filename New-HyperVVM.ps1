param(
    [Parameter(Mandatory=$true)]
    [string]$VMName,
    [int]$MemoryGB = 4,
    [int]$CPUCount = 2,
    [string]$SwitchName = "Default Switch",
    [string]$VHDPath = "C:\HyperV\$VMName.vhdx",
    [int]$VHDSizeGB = 60
)

if (-not (Get-Module -ListAvailable -Name Hyper-V)) {
    Write-Error "Hyper-V module not available. Enable Hyper-V feature first."
    return
}

Import-Module Hyper-V

$memory = $MemoryGB * 1GB
$vhdSize = $VHDSizeGB * 1GB

New-VHD -Path $VHDPath -SizeBytes $vhdSize -Dynamic | Out-Null

New-VM -Name $VMName `
       -MemoryStartupBytes $memory `
       -Generation 2 `
       -VHDPath $VHDPath `
       -SwitchName $SwitchName | Out-Null

Set-VMProcessor -VMName $VMName -Count $CPUCount
Set-VMMemory -VMName $VMName -DynamicMemoryEnabled $true -MinimumBytes (1GB) -MaximumBytes ($MemoryGB * 2GB)

Write-Host "VM $VMName created." -ForegroundColor Green
Write-Host "Attach an ISO and start the VM to begin installation."
