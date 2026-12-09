@echo off

setlocal

REM powershell
if not exist "%USERPROFILE%\Documents\WindowsPowerShell" md "%USERPROFILE%\Documents\WindowsPowerShell"
mklink "%USERPROFILE%\Documents\WindowsPowerShell\profile.ps1" "%~dp0win32\profile.ps1"

REM alacritty
mklink /D "%APPDATA%\alacritty" "%~dp0.config\alacritty"

REM vim
mklink /D "%USERPROFILE%\vimfiles" "%~dp0.config\vim"

REM nvim
mklink /D "%LOCALAPPDATA%\nvim" "%~dp0.config\nvim"

REM yazi
mklink /D "%APPDATA%\yazi\config" "%~dp0.config\yazi"

REM wtabs
set wtabsurl=https://github.com/leafOfTree/WindowTabs/releases/download/v2025.06.30/WindowTabs.exe
set shell.startup=%APPDATA%\Microsoft\Windows\Start Menu\Programs\Startup
curl -fLO "%wtabsurl%" --output-dir "%shell.startup%"


REM TODO
REM caps.reg
endlocal
