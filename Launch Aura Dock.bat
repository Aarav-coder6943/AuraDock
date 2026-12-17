@echo off
cd /d "%~dp0"
set "EXE=build\windows\x64\runner\Release\aura_dock.exe"

if exist "%EXE%" (
    start "" "%EXE%"
    exit /b
)

echo.
echo Building Aura Dock for the first time...
echo This may take a few minutes.
echo.
call flutter build windows --release
if %errorlevel% neq 0 (
    echo.
    echo Build failed. Make sure Flutter is installed and Developer Mode is enabled.
    pause
    exit /b 1
)

start "" "%EXE%"
