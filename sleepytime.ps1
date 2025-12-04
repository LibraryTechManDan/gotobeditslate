# --- SELF-ELEVATE IF NOT ADMIN ---
If (-Not ([Security.Principal.WindowsPrincipal] `
    [Security.Principal.WindowsIdentity]::GetCurrent()
).IsInRole([Security.Principal.WindowsBuiltInRole]::Administrator)) {

    Start-Process powershell -ArgumentList "-ExecutionPolicy Bypass -File `"$PSCommandPath`"" -Verb RunAs
    Exit
}

# --- CREATE NIGHTLY SHUTDOWN TASK ---
$action = New-ScheduledTaskAction -Execute "shutdown.exe" -Argument "/s /f"
$trigger = New-ScheduledTaskTrigger -Daily -At 20:00

Register-ScheduledTask `
    -TaskName "DailyShutdown8PM" `
    -Action $action `
    -Trigger $trigger `
    -RunLevel Highest `
    -Force

Write-Host "Nightly 8 PM shutdown task created successfully."
