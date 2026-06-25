@echo off
setlocal
cd /d "%~dp0"
echo ============================================
echo  Morgen-O-Mat  -^>  GitHub push
echo  Repo: WhileTrueBlackObelizk/Morgen-O-Mat
echo ============================================
echo.
echo Pushe lokale Commits zum (bereits angelegten) Repo...
git remote remove origin 2>nul
git remote add origin https://github.com/WhileTrueBlackObelizk/Morgen-O-Mat.git
git branch -M main
git push -u origin main
echo.
echo Bei Erfolg ist alles online: https://github.com/WhileTrueBlackObelizk/Morgen-O-Mat
echo (Falls eine Anmeldung aufpoppt: einmal mit GitHub anmelden - das merkt sich Git.)
echo.
pause
