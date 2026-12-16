# Scheduled render for JijiManzai (run by Windows Task Scheduler).
# Renders video + short + thumbnail with tools/render_batch.py, then deletes its own scheduled task.
#
#   powershell -NoProfile -ExecutionPolicy Bypass -File tools\render_scheduled.ps1 -TaskName <name> -Names 0163_omisoka,0164_yatagarasu -Jobs 2
#
# - Waits while another repo's Godot render is running (render.py itself does not use Godot,
#   but heavy CPU load makes Godot Movie Maker freeze; see the parent CLAUDE.md).
# - Log: build/work/render_scheduled_<TaskName>.log (per-video logs: build/work/render_<name>.log)
# - This file must stay ASCII only (PowerShell 5.1 reads BOM-less UTF-8 as Shift-JIS).
param(
    [Parameter(Mandatory = $true)][string]$TaskName,
    [Parameter(Mandatory = $true)][string[]]$Names,
    [int]$Jobs = 2,
    [int]$MaxWaitMinutes = 360
)

# With -File, "a,b,c" arrives as one string: split it
$Names = @($Names | ForEach-Object { $_ -split ',' } | ForEach-Object { $_.Trim() } | Where-Object { $_ })

$root = Split-Path -Parent $PSScriptRoot
$py = 'C:\Users\tomihama\AppData\Local\Programs\Python\Python313\python.exe'
$work = Join-Path $root 'build\work'
New-Item -ItemType Directory -Force $work | Out-Null
$log = Join-Path $work "render_scheduled_$TaskName.log"
$out = Join-Path $work "render_scheduled_$TaskName.out.txt"
$err = Join-Path $work "render_scheduled_$TaskName.err.txt"

function Write-Log([string]$msg) {
    $line = (Get-Date -Format 'yyyy-MM-dd HH:mm:ss') + ' ' + $msg
    Add-Content -Path $log -Value $line -Encoding UTF8
}

Write-Log "start: $($Names.Count) videos, jobs=$Jobs"

# Wait while another repo's Godot render (Movie Maker, --write-movie) runs. A plain Godot editor does not block.
$waited = 0
while ($true) {
    $godot = @(Get-CimInstance Win32_Process -Filter "Name like 'Godot%'" | Where-Object { $_.CommandLine -like '*--write-movie*' })
    if ($godot.Count -eq 0) { break }
    if ($waited -ge $MaxWaitMinutes) { Write-Log "Godot render still running after $waited min; starting anyway"; break }
    Write-Log "Godot render is running (pid $($godot.ProcessId -join ',')); waiting 5 min"
    Start-Sleep -Seconds 300
    $waited += 5
}

$argList = @('-X', 'utf8', (Join-Path $root 'tools\render_batch.py')) + $Names + @('-j', "$Jobs")
$p = Start-Process -FilePath $py -ArgumentList $argList -WorkingDirectory $root -NoNewWindow -Wait -PassThru `
    -RedirectStandardOutput $out -RedirectStandardError $err
Write-Log "render_batch exit code: $($p.ExitCode) (results in $out)"

$missing = @($Names | Where-Object { -not (Test-Path (Join-Path $root "build\anim\$_.mp4")) })
if ($missing.Count -gt 0) { Write-Log "mp4 missing: $($missing -join ', ')" } else { Write-Log 'all mp4 present' }

# Delete this scheduled task (one-shot)
try {
    Unregister-ScheduledTask -TaskName $TaskName -Confirm:$false -ErrorAction Stop
    Write-Log "deleted scheduled task: $TaskName"
} catch {
    Write-Log "could not delete scheduled task: $($_.Exception.Message)"
}
Write-Log 'done'
