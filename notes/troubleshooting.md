# Common Windows Troubleshooting

## Slow performance
- Check Task Manager for high CPU/RAM/Disk
- Look at Startup apps
- Run `sfc /scannow`
- Check disk health with `Get-PhysicalDisk`

## Application won't start
- Check Event Viewer (Application log)
- Try running as administrator
- Reinstall the application
- Check for missing .NET or Visual C++ runtimes

## Printer problems
- Restart Print Spooler service
- Clear print queue
- Remove and re-add printer
- Update printer driver

## Blue screen
- Note the stop code
- Check recent driver or Windows updates
- Run memory diagnostic
- Review minidump if available
