@echo off
cd /d "%~dp0..\.."

echo ============================================
echo Commit des modifications Fm Editor By Kelyane
echo ============================================
echo.

echo [1/6] Mise a jour .gitignore...
echo # Build outputs >> .gitignore
echo publish_folder/ >> .gitignore
echo *.exe >> .gitignore

echo [2/6] git add des fichiers modifies...
git add src/SquadEditor.App/SquadEditor.App.csproj
git add src/SquadEditor.App/SquadEditor.App/Ui/AppUpdater.cs
git add src/SquadEditor.Avalonia/SquadEditor.App/Ui/AppUpdater.cs
git add src/SquadEditor.Avalonia/SquadEditor.App/Ui/ClubPage.cs
git add publish_folder/tools/rebuild_wpf.bat
git add publish_folder/tools/rebuild_avalon.bat
git add publish_folder/tools/git_commit_changes.bat
git add publish_folder/tools/git_final_cleanup.bat
git add publish_folder/tools/git_auto_commit_push.bat
git add .gitignore

echo [3/6] Verification des fichiers stages...
git status --short

echo.
echo [4/6] Commit...
git commit -m "chore: disable auto-update check + rename exe to 'Fm Editor By Kelyane'

- Neutralize AppUpdater.CheckAsync() in both WPF and Avalonia projects
- Change AssemblyName to 'Fm Editor By Kelyane' in WPF csproj
- Update rebuild_wpf.bat to publish self-contained (includes .NET 10 runtime)
- Fix compilation errors in Avalonia ClubPage.cs
- Update .gitignore for publish_folder"

echo.
echo [5/6] Commit termine.
echo.

echo [6/6] Push vers origin ? (y/n)
set /p choice=
if "%choice%"=="y" (
    git push origin master
) else (
    echo Push ignore. Faites-le plus tard avec: git push origin master
)

echo.
echo Done! Press any key to close...
pause >nul