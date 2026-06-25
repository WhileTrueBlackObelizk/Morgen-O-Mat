#!/usr/bin/env bash
# ============================================
#  Morgen-O-Mat  ·  Morgenstart-Launcher (macOS / Linux)
#  Ausfuehren: chmod +x morgenstart.sh && ./morgenstart.sh
#  URLs unten frei anpassen.
# ============================================

DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

# Plattform-unabhaengiger "oeffnen"-Befehl
if command -v open >/dev/null 2>&1; then OPEN="open"        # macOS
elif command -v xdg-open >/dev/null 2>&1; then OPEN="xdg-open"  # Linux
else echo "Kein open/xdg-open gefunden."; exit 1; fi

# Quest-Board zuerst
"$OPEN" "$DIR/../dashboard/quest-board.html"

# Portale
"$OPEN" "https://teams.microsoft.com"
"$OPEN" "https://github.com/notifications"
"$OPEN" "https://discord.com/app"
"$OPEN" "https://web.whatsapp.com"
