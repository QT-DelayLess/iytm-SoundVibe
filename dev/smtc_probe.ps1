# Reads Windows' media sessions as the volume flyout does, one line each:
# app, title, artist, album, playback status, whether it has a cover; then
# its timeline: title, length and position in seconds. With -Toggle it
# presses play/pause on the session titled -Title, with -Seek it moves that
# session to -Seek seconds. Writes the lines to -Out (UTF-8). For iytm's
# self-test; Windows PowerShell 5.1.
param([string]$Title = "", [string]$Out = "", [switch]$Toggle, [double]$Seek = -1)

$ErrorActionPreference = "Stop"
Add-Type -AssemblyName System.Runtime.WindowsRuntime
$asTask = [System.WindowsRuntimeSystemExtensions].GetMethods() |
  Where-Object { $_.Name -eq "AsTask" -and $_.GetParameters().Count -eq 1 -and $_.GetParameters()[0].ParameterType.Name -eq 'IAsyncOperation`1' } |
  Select-Object -First 1
function Await($op, [Type]$type) {
  $task = $asTask.MakeGenericMethod($type).Invoke($null, @($op))
  [void]$task.Wait(10000)
  $task.Result
}

$null = [Windows.Media.Control.GlobalSystemMediaTransportControlsSessionManager, Windows.Media.Control, ContentType = WindowsRuntime]
$manager = Await ([Windows.Media.Control.GlobalSystemMediaTransportControlsSessionManager]::RequestAsync()) ([Windows.Media.Control.GlobalSystemMediaTransportControlsSessionManager])
$lines = @()
foreach ($s in $manager.GetSessions()) {
  $p = Await ($s.TryGetMediaPropertiesAsync()) ([Windows.Media.Control.GlobalSystemMediaTransportControlsSessionMediaProperties])
  $status = $s.GetPlaybackInfo().PlaybackStatus
  $lines += "session`t$($s.SourceAppUserModelId)`t$($p.Title)`t$($p.Artist)`t$($p.AlbumTitle)`t$status`t$($null -ne $p.Thumbnail)"
  $t = $s.GetTimelineProperties()
  $lines += "timeline`t$($p.Title)`t$([math]::Round($t.EndTime.TotalSeconds, 1))`t$([math]::Round($t.Position.TotalSeconds, 1))"
  if ($Toggle -and $Title -ne "" -and $p.Title -eq $Title) {
    $ok = Await ($s.TryTogglePlayPauseAsync()) ([bool])
    $lines += "toggled`t$ok"
  }
  if ($Seek -ge 0 -and $Title -ne "" -and $p.Title -eq $Title) {
    $ok = Await ($s.TryChangePlaybackPositionAsync([long]($Seek * 10000000))) ([bool])
    $lines += "seeked`t$ok"
  }
}
if ($Out -ne "") {
  [System.IO.File]::WriteAllLines($Out, [string[]]$lines, (New-Object System.Text.UTF8Encoding $false))
} else {
  $lines
}
