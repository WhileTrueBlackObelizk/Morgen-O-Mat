# Setup

Morgen-O-Mat besteht aus drei Teilen, die unabhängig funktionieren. Du kannst nur das
Quest-Board nutzen oder die volle Automatik einrichten.

## 1. Quest-Board (sofort, ohne Setup)

Öffne `dashboard/quest-board.html` per Doppelklick im Browser. Es läuft komplett offline,
speichert deinen Fortschritt lokal (`localStorage`) und zeigt Beispieldaten, bis der
Briefing-Agent es befüllt.

## 2. Morgenstart-Launcher

Öffnet Quest-Board + deine Portale auf einen Schlag.

- **Windows:** `launcher/morgenstart.bat` doppelklicken (oder verknüpfen).
- **macOS / Linux:** `chmod +x launcher/morgenstart.sh && ./launcher/morgenstart.sh`

Die geöffneten URLs oben in der Datei frei anpassen.

## 3. Täglicher Briefing-Agent (Automatik)

Der Agent liest deine Quellen, priorisiert und schreibt jeden Morgen das Briefing +
aktualisiert das Quest-Board.

### Voraussetzungen
- Ein Agent-Client mit geplanten Tasks (z. B. Claude Cowork / Claude Code).
- Ein verbundener Daten-Connector. Beispiel: **Microsoft 365** (Kalender, Outlook, Teams).
  - In Firmen-Tenants ist ggf. eine einmalige **Admin-Freigabe (Admin Consent)** nötig.

### Einrichten
1. Connector verbinden (z. B. Microsoft 365) und Zugriff bestätigen.
2. Einen **geplanten Task** anlegen, z. B. werktags 10:00 (`0 10 * * 1-5`).
3. Als Prompt den Inhalt aus [`../scheduled-task/briefing-task.md`](../scheduled-task/briefing-task.md)
   verwenden — die Platzhalter `<DASHBOARD>` und `<BRIEFINGS>` durch deine echten Pfade ersetzen.
4. Den Task einmal **manuell ausführen**, um die Connector-Zugriffe vorab freizugeben.

### Hinweise
- Geplante Tasks laufen, solange der Client geöffnet ist. Ist er zur Laufzeit zu, läuft der Task beim nächsten Start nach.
- Die Markdown-Briefings werden je Tag neu erzeugt (Archiv); das Quest-Board ist eine feste Datei, die in-place aktualisiert wird (immer „heute").

## Sicherheit
- Keine Secrets/Tokens committen — `.gitignore` deckt die üblichen Fälle ab.
- Alle Daten bleiben lokal; das Quest-Board sendet nichts ins Netz.
