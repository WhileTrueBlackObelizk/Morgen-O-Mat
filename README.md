<div align="center">

<img src="assets/banner.svg" alt="Morgen-O-Mat — Dein Tag als Quests" width="100%">

<br/>

[![Typing](https://readme-typing-svg.demolab.com?font=Fira+Code&weight=600&size=23&pause=900&color=B69BFF&center=true&vCenter=true&width=720&height=46&lines=Dein+Tag+als+Quests.;Briefing+automatisch%2C+Board+lokal.;Level+up+your+day.)](https://github.com/WhileTrueBlackObelizk/Morgen-O-Mat)

<br/>

**Ein gamifiziertes Tages-Dashboard, das dein Morgen-Briefing in ein Quest-Log verwandelt.**
Ein Agent liest Kalender, Mails & Chats, priorisiert sie zu Quests — du hakst sie ab, sammelst XP und levelst deinen Tag.

<br/>

![HTML5](https://img.shields.io/badge/HTML5-offline-E34F26?style=for-the-badge&logo=html5&logoColor=white)
![Vanilla JS](https://img.shields.io/badge/JS-no_dependencies-F7DF1E?style=for-the-badge&logo=javascript&logoColor=black)
![Local First](https://img.shields.io/badge/local--first-no_cloud-46E0A0?style=for-the-badge)
![License](https://img.shields.io/badge/License-MIT-5CC8FF?style=for-the-badge)
![Status](https://img.shields.io/badge/status-early-FFC14D?style=for-the-badge)

<br/>

[**Setup**](docs/SETUP.md) · [**Quest-Board**](dashboard/quest-board.html) · [**Task-Vorlage**](scheduled-task/briefing-task.md) · [**Familie: Automation-O-Mat**](https://github.com/WhileTrueBlackObelizk/Automation-O-Mat)

</div>

---

## ⚡ TL;DR

> **Schmale Optik, fauler Kopf.**
> Doppelklick aufs Quest-Board → dein Tag steht als Abenteuer da. Optional erledigt ein
> geplanter Agent jeden Morgen die Vorarbeit: Quellen lesen, priorisieren, Board befüllen.
> **Alles bleibt lokal.** Kein Server, keine Cloud, kein Tracking.

---

## ✨ Features

- 🗡️ **Quest-Log statt To-do-Liste** — Hauptquests (heute zuerst), Nebenquests (kann warten), Gilde (Teams), Termine.
- 📊 **XP & Level** — abgehakte Quests füllen die Leiste; bei 100 % ist dein Tag „gemeistert".
- ✍️ **Eigene Quests** — Planner / WhatsApp / Discord direkt im Board nachtragen.
- 💾 **Fortschritt pro Tag** — gespeichert im Browser (`localStorage`), kein Konto nötig.
- 🤖 **Optionale Automatik** — geplanter Agent erzeugt Briefing + Board jeden Morgen.
- 🌐 **100 % offline & dependency-frei** — eine HTML-Datei, reines Vanilla JS.

---

## 🧭 Wie es funktioniert

```mermaid
flowchart LR
    SRC["📥 Quellen<br/>Kalender · Mail · Teams"] --> AGENT
    AGENT["🤖 Briefing-Agent<br/><i>liest · filtert · priorisiert</i>"] --> MD["🗞️ Markdown-Briefing<br/><i>tägliches Archiv</i>"]
    AGENT --> BOARD["⚔️ Quest-Board<br/><i>HTML, in-place aktualisiert</i>"]
    BOARD --> YOU(["🧑‍💻 Du: abhaken &<br/>XP sammeln"])

    style AGENT fill:#1a1530,stroke:#b69bff,color:#e7dcfb
    style BOARD fill:#11192a,stroke:#5cc8ff,color:#e7eef8
    style YOU fill:#10241f,stroke:#46e0a0,color:#a7f3d0
```

Drei lose gekoppelte Teile — jeder funktioniert auch allein:

| Teil | Datei | Zweck |
|------|-------|-------|
| **Quest-Board** | `dashboard/quest-board.html` | Lokales Dashboard, sofort nutzbar |
| **Launcher** | `launcher/morgenstart.*` | Board + Portale per Doppelklick öffnen |
| **Briefing-Agent** | `scheduled-task/briefing-task.md` | Vorlage für den täglichen Agenten |

---

## 🚀 Schnellstart

**Nur das Board (null Setup):**

```bash
git clone https://github.com/WhileTrueBlackObelizk/Morgen-O-Mat.git
```

Dann `dashboard/quest-board.html` im Browser öffnen — fertig. Es zeigt Beispieldaten,
bis der Agent es befüllt.

**Volle Automatik:** siehe [`docs/SETUP.md`](docs/SETUP.md) — Connector verbinden,
geplanten Task mit der [Prompt-Vorlage](scheduled-task/briefing-task.md) anlegen, einmal ausführen.

---

## 📂 Projektstruktur

```
Morgen-O-Mat/
├── dashboard/
│   └── quest-board.html      ⚔️ das gamifizierte Dashboard (offline)
├── launcher/
│   ├── morgenstart.bat       🪟 Windows-Launcher
│   └── morgenstart.sh        🍎 macOS / Linux-Launcher
├── scheduled-task/
│   └── briefing-task.md      🤖 Prompt-Vorlage für den täglichen Agenten
├── docs/
│   └── SETUP.md              📖 Einrichtung Schritt für Schritt
├── examples/
│   └── 2026-01-15-briefing.md   💡 Beispiel-Ausgabe
└── assets/
    └── banner.svg            🎨 animiertes Banner
```

---

## 🧩 Teil der Automation-O-Mat-Familie

Morgen-O-Mat ist ein Tochter-Projekt von **[Automation-O-Mat](https://github.com/WhileTrueBlackObelizk/Automation-O-Mat)** —
einem Agenten, der versteckte Prozesse im Alltag enttarnt. Morgen-O-Mat ist die konkrete,
greifbare Umsetzung eines dieser Prozesse: die tägliche Selbst-Übergabe.

---

## 🔒 Sicherheit & Privatsphäre

Alle Daten bleiben auf deinem Gerät. Das Board sendet nichts ins Netz. Secrets/Tokens
gehören nie ins Repo — die mitgelieferte `.gitignore` deckt die üblichen Fälle ab.

---

<div align="center">

**Lesen → abhaken → XP → Level up.**
_Mach deinen Tag zum Abenteuer._

<br/>

Lizenz: [MIT](LICENSE)

</div>
