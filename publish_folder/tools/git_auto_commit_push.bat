@echo off
cd /d "%~dp0..\.."

echo ============================================
echo Commit ALL changes + Push to origin
echo ============================================
echo.

echo [1/4] Ajout de TOUS les changements (y compris nouveaux fichiers)...
git add -A

echo [2/4] Verification...
git status --short

echo.
set /p msg="Message de commit (Entree = 'chore: updates'): "
if "%msg%"=="" set msg=chore: updates

echo [3/4] Commit...
git commit -m "%msg%"

echo [4/4] Push vers origin...
git push origin master

echo.
echo Done! Press any key to close...
pause >nul