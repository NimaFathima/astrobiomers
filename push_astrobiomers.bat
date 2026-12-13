@echo off
setlocal
rem Run this from inside the extracted astrobiomers-clean folder (the one that contains README.md).
if not exist README.md goto :wrongdir
if not exist backend\main.py goto :wrongdir
if exist .env goto :hasenv
if exist backend\.env goto :hasenv
if exist frontend\.env goto :hasenv
if exist .git rmdir /s /q .git
git init -b main
git config user.name "Nima Fathima"
git config user.email "174099822+NimaFathima@users.noreply.github.com"
git add -A
git --no-pager status --short | find /c /v ""
echo.
echo This will REPLACE everything in https://github.com/NimaFathima/astrobiomers with this clean version.
set /p OK=Type YES to push: 
if /i not "%OK%"=="YES" goto :cancel
git commit -m "AstroBiomers: clean version (backend, frontend, graph export, honest README)"
git remote add origin https://github.com/NimaFathima/astrobiomers.git
git push --force -u origin main
echo.
echo Done. Check https://github.com/NimaFathima/astrobiomers
goto :end
:wrongdir
echo Run this inside the astrobiomers-clean folder.
goto :end
:hasenv
echo A real .env file exists in this folder. Delete it first, then run again.
goto :end
:cancel
echo Cancelled. Nothing was pushed.
:end
pause
