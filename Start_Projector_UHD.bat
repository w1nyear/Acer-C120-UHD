@echo off
setlocal
set "APP_DIR=%~dp0app"

reg add "HKCU\Software\Microsoft\Windows NT\CurrentVersion\AppCompatFlags\Layers" /v "%APP_DIR%\u320_dlusb.exe" /t REG_SZ /d "~ HIGHDPIAWARE" /f >nul 2>&1
reg add "HKCU\Software\Microsoft\Windows NT\CurrentVersion\AppCompatFlags\Layers" /v "%APP_DIR%\DXCapHost64.exe" /t REG_SZ /d "~ HIGHDPIAWARE" /f >nul 2>&1

start "" "%APP_DIR%\u320_dlusb.exe"
