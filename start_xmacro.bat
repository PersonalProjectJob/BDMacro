@echo off
setlocal
set "SYNC_SCRIPT=%~dp0Tools\Sync-GitHub.ps1"
set "XMACRO_PS=%SystemRoot%\System32\WindowsPowerShell\v1.0\powershell.exe"
if not exist "%SYNC_SCRIPT%" exit /b 1
if not exist "%XMACRO_PS%" exit /b 1
set "SYNC_MODE=-Once"
if /i "%~1"=="-Watch" set "SYNC_MODE=-Watch"
"%XMACRO_PS%" -NoLogo -NoProfile -ExecutionPolicy Bypass -File "%SYNC_SCRIPT%" %SYNC_MODE%
exit /b %errorlevel%
