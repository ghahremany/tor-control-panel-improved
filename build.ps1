<#
  Tor Control Panel - Improved Fork
  One-command build for Windows (Delphi 11.3 Community Edition)

  Usage:  .\build.ps1 [-Platform Win32|Win64] [-Config Release|Debug]
  Example: .\build.ps1 -Platform Win64 -Config Release
#>
param(
    [ValidateSet('Win32', 'Win64')]
    [string]$Platform = 'Win32',

    [ValidateSet('Release', 'Debug')]
    [string]$Config = 'Release'
)

$ErrorActionPreference = 'Stop'
$root = $PSScriptRoot

# --- Locate rsvars.bat (Delphi 11.3 CE is Studio 22.0) ---
$rsvars = $null
$studioRoots = @(
    'C:\Program Files (x86)\Embarcadero\Studio\22.0\bin\rsvars.bat',
    'C:\Program Files (x86)\Embarcadero\Studio\21.0\bin\rsvars.bat',
    'C:\Program Files (x86)\Embarcadero\Studio\20.0\bin\rsvars.bat'
)
foreach ($candidate in $studioRoots) {
    if (Test-Path $candidate) { $rsvars = $candidate; break }
}
if (-not $rsvars) {
    throw 'rsvars.bat was not found. Install Delphi 11.3 CE or edit $PSCommandPath.'
}

Write-Host "Building TorControlPanel.dproj ($Platform | $Config)..." -ForegroundColor Cyan

# Initialize the Delphi/MSBuild environment.
cmd /c "`"$rsvars`" >nul 2>&1 && msbuild `"$root\source\TorControlPanel.dproj`" /t:Build /p:Config=$Config /p:Platform=$Platform /v:minimal /nologo"
if ($LASTEXITCODE -ne 0) {
    throw 'Build failed. Make sure Ararat Synapse is in the Delphi library path (see README).'
}

# --- Locate and publish the output ---
$candidates = @(
    "$root\source\$Platform\$Config\TorControlPanel.exe",
    "$root\source\$Config\TorControlPanel.exe"
)
$exe = $candidates | Where-Object { Test-Path $_ } | Select-Object -First 1
if (-not $exe) {
    throw 'Build reported success but TorControlPanel.exe was not found.'
}

$out = "$root\TorControlPanel-Improved-$Platform-$Config.exe"
Copy-Item $exe $out -Force
Write-Host ""
Write-Host "Done: $out" -ForegroundColor Green
