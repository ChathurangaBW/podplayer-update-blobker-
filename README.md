# Hosts File Management Script

A PowerShell script to safely add host entries to your Windows hosts file with duplicate prevention and error handling.

## Overview

This script adds specified domain entries to your Windows hosts file, redirecting them to localhost (127.0.0.1). This is commonly used for:
- Ad blocking
- Preventing access to specific websites
- Local development testing
- Network security measures

## Features

- ✅ **Administrator privilege checking** - Ensures proper permissions before execution
- ✅ **Duplicate prevention** - Checks existing entries to avoid conflicts
- ✅ **Safe file handling** - Reads current hosts file before making changes
- ✅ **Automatic DNS cache flush** - Clears DNS cache after modifications
- ✅ **Detailed logging** - Shows what entries are added and current status
- ✅ **Timestamped comments** - Adds date/time stamp for tracking changes

## Host Entries Added

The script adds these domains to redirect to localhost:

```
127.0.0.1 p1-play.edge4k.com
127.0.0.1 p2-play.edge4k.com
127.0.0.1 p1-play.kgslb.com
127.0.0.1 kyson.ad.daum.net
127.0.0.1 display.ad.daum.net
127.0.0.1 analytics.ad.daum.net
```

## Prerequisites

- Windows operating system
- PowerShell 5.0 or later
- Administrator privileges

## Installation & Usage

### Step 1: Download the Script
Save the PowerShell script as `add-hosts.ps1` to your desired location.

### Step 2: Run as Administrator
1. Right-click on **PowerShell** or **Windows Terminal**
2. Select **"Run as Administrator"**
3. Navigate to the script location:
   ```powershell
   cd C:\path\to\your\script
   ```

### Step 3: Execute the Script
```powershell
.\add-hosts.ps1
```

### Alternative: One-line execution
```powershell
PowerShell -ExecutionPolicy Bypass -File "C:\path\to\add-hosts.ps1"
```

## What the Script Does

1. **Validates Administrator Rights**: Checks if running with elevated privileges
2. **Reads Current Hosts File**: Safely loads existing `C:\Windows\System32\drivers\etc\hosts`
3. **Checks for Duplicates**: Scans for existing entries to prevent conflicts
4. **Adds New Entries**: Appends only new host entries with timestamp comment
5. **Flushes DNS Cache**: Runs `ipconfig /flushdns` to apply changes immediately
6. **Reports Results**: Shows success/failure status and entry counts

## Output Examples

### Successful Execution
```
Adding host entries to C:\Windows\System32\drivers\etc\hosts...
Will add: 127.0.0.1 p1-play.edge4k.com
Will add: 127.0.0.1 p2-play.edge4k.com
Entry already exists: kyson.ad.daum.net
Will add: 127.0.0.1 display.ad.daum.net

Successfully added 3 new host entries!

Flushing DNS cache...
DNS cache flushed successfully!

Script completed successfully!
```

### Permission Error
```
Error: This script must be run as Administrator!
Please right-click PowerShell and select 'Run as Administrator'
```

## Important Notes

⚠️ **Warning**: These entries will make the specified domains inaccessible from your computer by redirecting them to localhost.

🔒 **Security**: Modifying the hosts file requires administrator privileges for system security.

🌐 **DNS**: Changes take effect immediately after DNS cache is flushed.

📝 **Backup**: Consider backing up your original hosts file before making changes:
```powershell
copy C:\Windows\System32\drivers\etc\hosts C:\Windows\System32\drivers\etc\hosts.backup
```

## Troubleshooting

### Common Issues

**Issue**: "Execution Policy" error
**Solution**: 
```powershell
Set-ExecutionPolicy -ExecutionPolicy RemoteSigned -Scope CurrentUser
```

**Issue**: "Access Denied" error
**Solution**: Ensure you're running PowerShell as Administrator

**Issue**: Antivirus blocking the script
**Solution**: Temporarily disable real-time protection or add script to exclusions

### Verification

To verify the entries were added successfully:
```powershell
Get-Content C:\Windows\System32\drivers\etc\hosts | Select-String "edge4k|daum"
```

### Removing Entries

To remove the added entries, manually edit the hosts file:
1. Open Notepad as Administrator
2. Open `C:\Windows\System32\drivers\etc\hosts`
3. Delete the lines containing the unwanted entries
4. Save the file
5. Run `ipconfig /flushdns` in Command Prompt

## File Location

The Windows hosts file is located at:
```
C:\Windows\System32\drivers\etc\hosts
```

## License

This script is provided as-is for educational and administrative purposes. Use at your own discretion and ensure you understand the implications of modifying your hosts file.
