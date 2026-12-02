param(
    [string]$OutputPath = ".\hardware-inventory.csv"
)

$cs = Get-CimInstance Win32_ComputerSystem
$bios = Get-CimInstance Win32_BIOS
$os = Get-CimInstance Win32_OperatingSystem
$cpu = Get-CimInstance Win32_Processor
$disks = Get-CimInstance Win32_LogicalDisk -Filter "DriveType=3"
$ram = [math]::Round($cs.TotalPhysicalMemory / 1GB, 2)

$diskInfo = ($disks | ForEach-Object { "$($_.DeviceID) $([math]::Round($_.Size/1GB,0))GB" }) -join "; "

[PSCustomObject]@{
    Hostname       = $env:COMPUTERNAME
    Manufacturer   = $cs.Manufacturer
    Model          = $cs.Model
    SerialNumber   = $bios.SerialNumber
    CPU            = $cpu.Name
    Cores          = $cpu.NumberOfCores
    RAM_GB         = $ram
    OS             = $os.Caption
    OSVersion      = $os.Version
    Disks          = $diskInfo
    LastBoot       = $os.LastBootUpTime
} | Export-Csv -Path $OutputPath -NoTypeInformation -Encoding UTF8

Write-Host "Inventory exported to $OutputPath"
