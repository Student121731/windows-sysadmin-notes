# Windows 11 Initial Setup Notes

## After clean install

1. Install all Windows Updates
2. Install chipset / GPU / network drivers from manufacturer
3. Join domain or enroll in Intune if required
4. Install standard software set
5. Configure power settings for desktop use
6. Enable BitLocker if policy requires it
7. Set up local admin account with strong password
8. Disable unnecessary startup programs

## Useful commands

```powershell
Get-WindowsOptionalFeature -Online | Where-Object State -eq Enabled
Get-AppxPackage | Select Name, PackageFullName
Get-Service | Where-Object Status -eq Running
```

## Common tweaks

- Show file extensions
- Show hidden files
- Disable widgets if not needed
- Set default apps
