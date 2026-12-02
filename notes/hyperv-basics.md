# Hyper-V Basics

## Enabling Hyper-V

```powershell
Enable-WindowsOptionalFeature -Online -FeatureName Microsoft-Hyper-V -All
```

Requires Windows Pro/Enterprise or Windows Server.

## Useful cmdlets

- `Get-VM`
- `Start-VM` / `Stop-VM`
- `Checkpoint-VM`
- `Get-VMSwitch`
- `New-VMSwitch -Name "External" -NetAdapterName "Ethernet"`

## Notes

- Generation 2 VMs are preferred for modern OS
- Dynamic memory helps when running multiple VMs
- Keep VHDs on a fast drive
- External switch needed for VMs to access the network
