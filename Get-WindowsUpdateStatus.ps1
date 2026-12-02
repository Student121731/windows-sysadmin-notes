$session = New-Object -ComObject Microsoft.Update.Session
$searcher = $session.CreateUpdateSearcher()
$result = $searcher.Search("IsInstalled=0")

Write-Host "Pending updates: $($result.Updates.Count)" -ForegroundColor Cyan

foreach ($update in $result.Updates) {
    [PSCustomObject]@{
        Title       = $update.Title
        SizeMB      = [math]::Round($update.MaxDownloadSize / 1MB, 1)
        IsDownloaded = $update.IsDownloaded
        Categories  = ($update.Categories | ForEach-Object { $_.Name }) -join ", "
    }
}
