<#
.SYNOPSIS
  Runs a command and keeps its output out of the public build log.

.DESCRIPTION
  Build tools print file names and sometimes code lines. This repo is
  public, so the output goes to a temporary file. The log only shows the
  step name, how long it took and whether it passed. Set QUIET_TAIL=true to
  print the last 40 lines after a failure.
#>
param(
  [Parameter(Mandatory)][string]$Name,
  [Parameter(Mandatory)][scriptblock]$Run
)

$log = Join-Path $env:RUNNER_TEMP "quiet-$([guid]::NewGuid()).log"
$watch = [System.Diagnostics.Stopwatch]::StartNew()
$global:LASTEXITCODE = 0
$ErrorActionPreference = 'Continue'

try {
  & $Run *> $log
} catch {
  $_ | Out-String | Add-Content -Path $log
  $global:LASTEXITCODE = 1
}

$code = $global:LASTEXITCODE
$seconds = [int]$watch.Elapsed.TotalSeconds

if ($code -eq 0) {
  Write-Host "[ok] $Name ($seconds s)"
  Remove-Item $log -Force -ErrorAction SilentlyContinue
  return
}

Write-Host "::error::$Name failed (exit $code). Output is hidden on purpose: run the same command on your own PC."
if ($env:QUIET_TAIL -eq 'true') {
  Write-Host '--- last 40 lines ---'
  Get-Content $log -Tail 40
}
Remove-Item $log -Force -ErrorAction SilentlyContinue
throw "$Name failed"
