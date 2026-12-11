@echo off
cd /d "%~dp0"
where py >nul 2>nul
if errorlevel 1 (
    "%LOCALAPPDATA%\Programs\Python\Launcher\py.exe" -3.12 lang_template.py --details
) else (
    py -3.12 lang_template.py --details
)
pause
