@echo off
setlocal
rem ============================================================
rem  Tor Control Panel - Improved Fork
rem  One-command build for Windows (Delphi 11.3 Community Edition)
rem
rem  Usage:  build.bat [Win32|Win64] [Release|Debug]
rem  Example: build.bat Win64 Release
rem ============================================================

set "PLATFORM=%~1"
if "%PLATFORM%"=="" set "PLATFORM=Win32"
set "CONFIG=%~2"
if "%CONFIG%"=="" set "CONFIG=Release"

if /i not "%PLATFORM%"=="Win32" (
  if /i not "%PLATFORM%"=="Win64" (
    echo ERROR: platform must be Win32 or Win64.
    exit /b 1
  )
)
if /i not "%CONFIG%"=="Release" (
  if /i not "%CONFIG%"=="Debug" (
    echo ERROR: configuration must be Release or Debug.
    exit /b 1
  )
)

rem --- Locate rsvars.bat (Delphi 11.3 CE is Studio 22.0) ---
set "RSVARS="
if exist "C:\Program Files (x86)\Embarcadero\Studio\22.0\bin\rsvars.bat" set "RSVARS=C:\Program Files (x86)\Embarcadero\Studio\22.0\bin\rsvars.bat"
if not defined RSVARS (
  if exist "C:\Program Files (x86)\Embarcadero\Studio\21.0\bin\rsvars.bat" set "RSVARS=C:\Program Files (x86)\Embarcadero\Studio\21.0\bin\rsvars.bat"
)
if not defined RSVARS (
  if exist "C:\Program Files (x86)\Embarcadero\Studio\20.0\bin\rsvars.bat" set "RSVARS=C:\Program Files (x86)\Embarcadero\Studio\20.0\bin\rsvars.bat"
)
if not defined RSVARS (
  echo ERROR: rsvars.bat was not found.
  echo        Install Delphi 11.3 CE, or edit this script and set RSVARS manually.
  exit /b 1
)

call "%RSVARS%"
if errorlevel 1 (
  echo ERROR: could not initialize the Delphi environment.
  exit /b 1
)

rem --- Optional Synapse search path (see README) ---
set "EXTRA="
if exist "%~dp0vendor\synapse" set "EXTRA=/p:DCC_UnitSearchPath=%~dp0vendor\synapse"

echo Building TorControlPanel.dproj ^(%PLATFORM% ^| %CONFIG%^)...
msbuild "%~dp0source\TorControlPanel.dproj" /t:Build /p:Config=%CONFIG% /p:Platform=%PLATFORM% /v:minimal /nologo %EXTRA%
if errorlevel 1 (
  echo.
  echo ERROR: build failed. Make sure Ararat Synapse is in the Delphi library path.
  exit /b 1
)

rem --- Locate and publish the output ---
set "EXE="
if exist "%~dp0source\%PLATFORM%\%CONFIG%\TorControlPanel.exe" set "EXE=%~dp0source\%PLATFORM%\%CONFIG%\TorControlPanel.exe"
if not defined EXE (
  if exist "%~dp0source\%CONFIG%\TorControlPanel.exe" set "EXE=%~dp0source\%CONFIG%\TorControlPanel.exe"
)
if not defined EXE (
  echo ERROR: build reported success but TorControlPanel.exe was not found.
  exit /b 1
)

copy /y "%EXE%" "%~dp0TorControlPanel-Improved-%PLATFORM%-%CONFIG%.exe" >nul
echo.
echo Done: %~dp0TorControlPanel-Improved-%PLATFORM%-%CONFIG%.exe
endlocal
