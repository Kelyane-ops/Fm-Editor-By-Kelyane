@echo off
cd /d "%~dp0..\.."

echo ============================================
echo Nettoyage final + commit complet
echo ============================================
echo.

echo [1/4] Retrait de l'ancien publish2/ du tracking...
git rm -r --cached publish2/ 2>nul

echo [2/4] Ajout des vrais changements (code source + layouts)...
git add src/ layouts/fm27.json

echo [3/4] Commit...
git commit -m "feat: disable auto-update + rename exe + self-contained build

- Neutralize AppUpdater.CheckAsync() in WPF & Avalonia projects
- Change AssemblyName to 'Fm Editor By Kelyane' in WPF csproj
- rebuild_wpf.bat now publishes self-contained (includes .NET 10 runtime)
- Fix compilation errors in Avalonia ClubPage.cs
- Update .gitignore for publish folders & debug artifacts
- Remove legacy publish2/ from tracking"

echo [4/4] Verification...
git status

echo.
echo Done! Press any key to close...
pause >nul