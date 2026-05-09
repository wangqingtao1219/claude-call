# Support both named parameters and positional arguments
param(
    [string]$Title = "",
    [string]$Body = "",
    [string]$EventType = ""
)

# Fallback to positional args if named params are empty
if (-not $Title -and $args.Count -gt 0) { $Title = $args[0] }
if (-not $Body -and $args.Count -gt 1) { $Body = $args[1] }
if (-not $EventType -and $args.Count -gt 2) { $EventType = $args[2] }

# Defaults
if (-not $Title) { $Title = "Claude Code" }
if (-not $Body) { $Body = "Needs your attention" }
if (-not $EventType) { $EventType = "info" }

# Play system sound
[System.Media.SystemSounds]::Hand.Play()

# Send Toast notification using BurntToast module
Import-Module BurntToast -ErrorAction SilentlyContinue

if (Get-Module -Name BurntToast) {
    New-BurntToastNotification -Text $Title, $Body -Sound Default
} else {
    Add-Type -AssemblyName System.Windows.Forms
    [System.Windows.Forms.MessageBox]::Show($Body, $Title, 'OK', 'Information')
}
