@echo off
setlocal
cd /d "%~dp0"
if exist "%~dp0interface\QiFieldHD\native-speed.jx3dat" (
    python -X utf8 "%~dp0interface\QiFieldHD\Tools\native_speed.py" --queued
)
if exist "%~dp0interface\xMacro\start_xmacro.bat" (
    call "%~dp0interface\xMacro\start_xmacro.bat" -Once
)
start "" "%~dp0gamelauncher.exe" %*
