# PowerShell script to add host entries to the Windows hosts file
# Run as Administrator

# Define the hosts file path
$hostsPath = "$env:SystemRoot\System32\drivers\etc\hosts"

# Define the host entries to add
$hostEntries = @(
    "127.0.0.1 p1-play.edge4k.com",
    "127.0.0.1 p2-play.edge4k.com",
    "127.0.0.1 p1-play.kgslb.com",
    "127.0.0.1 kyson.ad.daum.net",
    "127.0.0.1 display.ad.daum.net",
    "127.0.0.1 analytics.ad.daum.net"
)

# Check if running as administrator
if (-NOT ([Security.Principal.WindowsPrincipal] [Security.Principal.WindowsIdentity]::GetCurrent()).IsInRole([Security.Principal.WindowsBuiltInRole] "Administrator")) {
    Write-Host "Error: This script must be run as Administrator!" -ForegroundColor Red
    Write-Host "Please right-click PowerShell and select 'Run as Administrator'" -ForegroundColor Yellow
    exit 1
}

try {
    Write-Host "Adding host entries to $hostsPath..." -ForegroundColor Green
    
    # Read current hosts file content
    $currentHosts = Get-Content $hostsPath -ErrorAction Stop
    
    # Check which entries already exist and which need to be added
    $entriesToAdd = @()
    
    foreach ($entry in $hostEntries) {
        $hostname = ($entry -split '\s+')[1]  # Extract hostname from entry
        $existingEntry = $currentHosts | Where-Object { $_ -like "*$hostname*" -and $_ -notlike "#*" }
        
        if ($existingEntry) {
            Write-Host "Entry already exists: $hostname" -ForegroundColor Yellow
        } else {
            $entriesToAdd += $entry
            Write-Host "Will add: $entry" -ForegroundColor Cyan
        }
    }
    
    # Add new entries if any
    if ($entriesToAdd.Count -gt 0) {
        # Add a blank line and comment before new entries
        $newContent = $currentHosts + "" + "# Added by PowerShell script - $(Get-Date -Format 'yyyy-MM-dd HH:mm:ss')" + $entriesToAdd
        
        # Write to hosts file
        Set-Content -Path $hostsPath -Value $newContent -Force
        
        Write-Host "`nSuccessfully added $($entriesToAdd.Count) new host entries!" -ForegroundColor Green
    } else {
        Write-Host "`nAll host entries already exist. No changes made." -ForegroundColor Yellow
    }
    
    # Flush DNS cache
    Write-Host "`nFlushing DNS cache..." -ForegroundColor Green
    ipconfig /flushdns | Out-Null
    Write-Host "DNS cache flushed successfully!" -ForegroundColor Green
    
} catch {
    Write-Host "Error: $($_.Exception.Message)" -ForegroundColor Red
    exit 1
}

Write-Host "`nScript completed successfully!" -ForegroundColor Green
