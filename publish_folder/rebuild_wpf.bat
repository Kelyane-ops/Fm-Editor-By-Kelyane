@echo off
echo Rebuilding Fm Editor By Kelyane (WPF) - Self-contained...
cd /d "%~dp0.."
dotnet publish src/SquadEditor.App/SquadEditor.App.csproj -c Release -o publish_folder -r win-x64 --self-contained true
echo.
echo Done! Press any key to close...
pause >nul