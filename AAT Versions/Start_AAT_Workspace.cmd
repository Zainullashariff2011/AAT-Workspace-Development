@echo off
setlocal
cd /d "%~dp0"
powershell.exe -NoProfile -ExecutionPolicy Bypass -File "%~dp0Launch.ps1"
if errorlevel 1 (
    echo.
    echo To troubleshoot, open Data\launcher_error.log or Data\server_stderr.log.
    echo The original workspace and saved Data have not been deleted.
    pause
)
