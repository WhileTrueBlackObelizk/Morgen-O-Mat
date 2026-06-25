@echo off
REM ============================================
REM  Morgen-O-Mat  ·  Morgenstart-Launcher (Windows)
REM  Doppelklick = Quest-Board + Portale auf einen Schlag.
REM  URLs unten frei anpassen.
REM ============================================

REM --- Quest-Board zuerst (dein Tagesmenue) ---
start "" "%~dp0..\dashboard\quest-board.html"

REM --- Portale im Standardbrowser ---
start "" "https://teams.microsoft.com"
start "" "https://github.com/notifications"
start "" "https://discord.com/app"
start "" "https://web.whatsapp.com"

REM --- Optional: Desktop-Apps statt Web (Zeilen entkommentieren) ---
REM start "" "ms-teams:"
REM start "" "discord:"

exit
