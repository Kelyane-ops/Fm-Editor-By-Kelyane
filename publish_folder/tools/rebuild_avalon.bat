@echo off
echo Rebuilding SquadEditor (Avalonia) - Self-contained...
cd /d "%~dp0..\.."
dotnet publish src/SquadEditor.Avalonia/SquadEditor.Avalonia.csproj -c Release -o publish_folder -r win-x64 --self-contained true
echo.
echo Done! Press any key to close...
pause >nul