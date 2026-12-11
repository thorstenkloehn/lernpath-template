# Lernpath – KI-gestützte Kurse (Vorlage)

Lernpath ist eine Vorlage für interaktive Kurse. Die **KI ist der Lehrer**, du bist der **Schüler**.
Du schreibst die Lösung selbst, die KI erklärt kurz, gibt Tipps und prüft deine Lösungen.
Fertige Lösungen verrät sie nicht (Spoiler-Verbot).

Dieses Repository ist **leer**: Es enthält noch keinen Kurs, nur die Skills, mit denen du Kurse
anlegst, pflegst und durcharbeitest. Jeder Kurs bekommt einen **eigenen Unterordner** mit identischem Aufbau.

## Schnellstart

1. Auf GitHub **„Use this template“** → eigenes Repository erzeugen (am besten privat) und klonen.
2. Optional den Commit-Hook aktivieren (rendert `KURS.html` bei jedem Commit):
   ```bash
   git config core.hooksPath .githooks
   ```
3. Im Hauptordner Claude Code starten und den ersten Kurs anlegen:
   ```text
   /neue_kurs Python
   ```
4. In den neuen Kursordner wechseln und loslegen: `/aufgabe`.

## Kurse

| Kurs | Ordner | Ziel |
| :--- | :--- | :--- |
| – | – | Noch kein Kurs. Lege den ersten mit `/neue_kurs <Sprache>` an. |

## Aufbau eines Kurses

Jeder Kurs ist in **Stufen → Kapitel → Einzel-Lektionen** gegliedert. Jede Lektion behandelt genau **ein Konzept**. Alle Lektionsordner starten leer.

```text
<Sprache>/
├── AGENTS.md  CLAUDE.md  GEMINI.md     # Lehrer-Regeln (AGENTS.md ist die Hauptdatei)
├── README.md  ROADME.md  plan.md       # Überblick, Lernpfad, Architektur
├── FORTSCHRITT.md                      # aktuelle Lektion + Checkboxen
├── KURS.html                           # gerenderte Fortschrittsübersicht
├── .claude/ .agents/ .github/          # Skills, Commands und Prompts pro KI-Tool
└── kurs/
    ├── L1_Grundlagen/                  # Kapitel_NN_… / Lektion_NN_…
    ├── L2_Fortgeschritten/
    └── L3_Profi/
```

### Der Lernablauf

| Befehl | Claude / Copilot | Wirkung |
| :--- | :--- | :--- |
| `Aufgabe_Lesen` | `/aufgabe` | Zeigt die aktuelle Lektion: höchstens 20 % Theorie, dann eine kleine Aufgabe, ohne Lösung |
| `Aktives_Coden` | `/aktiv` | Active Recall: Beispiel lesen, ausblenden, aus dem Gedächtnis nachbauen |
| `Frage` | `/frage` | Gezielter Tipp, wenn du nach mindestens 5 Minuten feststeckst |
| `Loesung` | `/loesung` | Prüft deine Lösung, gibt Feedback und hakt die Lektion in `FORTSCHRITT.md` ab |
| `Antwort` | `/antwort` | Zeigt die Musterlösung, wenn du wirklich nicht weiterkommst (nur auf ausdrücklichen Wunsch) |
| `Ueberprüfen` | `/ueberpruefen` | Korrigiert deutsche Texte auf Rechtschreibung, Grammatik und Zeichensetzung |
| `bash-run` | `/bash-run` | Nur Bash-Kurse: führt `aufgabe.sh` aus, ohne zu bewerten |

## Skills

Alle Skills liegen im Hauptordner und gelten für jeden Kurs. Sie finden den Kurs selbst
(Arbeitsverzeichnis oder Nachfrage) und lesen dessen `FORTSCHRITT.md` und Lehrer-Skill.

| Skill | Aufgabe |
| :--- | :--- |
| [`neue_Kurs`](./.claude/skills/neue_Kurs/SKILL.md) | Legt einen neuen Kurs als Unterordner an (Gerüst aus `vorlage/`, Lernpfad schreibt Claude) |
| [`aktualisieren_kurs`](./.claude/skills/aktualisieren_kurs/SKILL.md) | Spiegelt Skills, legt fehlende Lektionsordner aus `FORTSCHRITT.md` an, rendert `KURS.html` |
| [`Aufgabe`](./.claude/skills/Aufgabe/SKILL.md) | Aufgabe zur aktuellen Lektion |
| [`Aktiv`](./.claude/skills/Aktiv/SKILL.md) | Active-Recall-Übung |
| [`Frage`](./.claude/skills/Frage/SKILL.md) | Denkanstöße statt Lösung |
| [`Loesung`](./.claude/skills/Loesung/SKILL.md) | Lösung prüfen und abhaken |
| [`Antwort`](./.claude/skills/Antwort/SKILL.md) | Musterlösung zeigen |
| [`ueberpruefen`](./.claude/skills/ueberpruefen/SKILL.md) | Deutsche Texte korrigieren |
| [`bash-run`](./.claude/skills/bash-run/SKILL.md) | Bash-Aufgabe ausführen |

Zusätzlich bekommt jeder Kurs beim Anlegen einen eigenen Lehrer-Skill `<slug>-lehrer` mit Bewertungskriterien.

### Neuen Kurs anlegen

```text
/neue_kurs Rust
```

1. Der Skill fragt Sprache, Dateiendung, Ausführbefehl und Kursziel ab. Existiert der Ordner schon, bricht er ab.
2. `scripts/scaffold.sh` erzeugt das Gerüst aus `.claude/skills/neue_Kurs/vorlage/`.
3. Claude schreibt die sprachspezifischen Teile: `ROADME.md`, `FORTSCHRITT.md`, `README.md`, `plan.md`, `.gitignore` und Bewertungskriterien.
4. `aktualisieren_kurs` legt die leeren Lektionsordner an und rendert `KURS.html`.

### Kurs aktualisieren

```text
/aktualisieren_kurs Rust      # oder: alle
```

## Unterstützte KI-Tools

| Tool | Basis-Regeln | Skills |
| :--- | :--- | :--- |
| Claude Code | `CLAUDE.md` (verweist auf `AGENTS.md`) | `.claude/skills/` |
| Codex CLI / Antigravity (`agy`) | `AGENTS.md` / `GEMINI.md` | `.agents/skills/` |
| GitHub Copilot (VS Code) | `.github/copilot-instructions.md` (verweist auf `AGENTS.md`) | `.github/skills/` |

`.claude/skills/` ist die Quelle; `aktualisieren_kurs` spiegelt nach `.agents/` und `.github/` (`neue_Kurs` bleibt nur in `.claude/`).

### Empfohlene Sprachmodelle (Stand: Dezember 2026)

Damit der KI-Lehrer das Spoiler-Verbot zuverlässig einhält, präzises Feedback gibt und Kurse didaktisch sauber aufbaut, empfehlen sich folgende Modelle:

| Anbieter | Kurs anlegen & planen (`/neue_kurs`) | Tägliches Lernen (`/aufgabe`, `/frage`, `/loesung`) | Schnelle Aufgaben (`/aktiv`, `/ueberpruefen`, Skripte) |
| :--- | :--- | :--- | :--- |
| **Google Gemini** | **Gemini 4 Carbon** *(maximale Tiefe für Kursarchitektur & Lernpfade)* | **Gemini 4 Neon** *(optimale Balance aus Präzision & Tempo)* | **Gemini 4 Hydrogen** *(sehr schnell & effizient)* |
| **Anthropic Claude** | **Claude Opus 5.5** *(oder **Fable 5.2** für komplexe Spezialkurse)* | **Claude Sonnet 5.5** *(bester Allrounder für den Lernalltag)* | **Claude Haiku 5.5** *(kurze Latenz für schnelle Checks)* |

#### Welches Modell für welchen Skill?

| Skill / Befehl | Aufgabe | Gemini (Antigravity / CLI) | Claude Code |
| :--- | :--- | :--- | :--- |
| `neue_Kurs` (`/neue_kurs`) | Kompletten Kurs entwerfen (`ROADME.md`, `FORTSCHRITT.md`, Kriterien) | **Gemini 4 Carbon** *(oder Neon High)* | **Claude Opus 5.5** |
| `Loesung` (`/loesung`) | Schülercode nach Kriterien prüfen, Feedback geben & Lektion abhaken | **Gemini 4 Neon** *(Medium/High)* | **Claude Sonnet 5.5** *(L3-Profi: Opus 5.5)* |
| `Frage` (`/frage`) | Gezielte Denkanstöße geben (striktes Spoiler-Verbot) | **Gemini 4 Neon** | **Claude Sonnet 5.5** |
| `Aufgabe` (`/aufgabe`) | Lektion erklären (max. 20 % Theorie) & Aufgabe stellen | **Gemini 4 Neon** | **Claude Sonnet 5.5** |
| `Antwort` (`/antwort`) | Idiomatische Musterlösung mit kurzer Erklärung zeigen | **Gemini 4 Neon** | **Claude Sonnet 5.5** |
| `Aktiv` (`/aktiv`) | Active-Recall-Übung anleiten und aus dem Gedächtnis prüfen | **Gemini 4 Hydrogen** *(oder Neon)* | **Claude Sonnet 5.5** *(oder Haiku 5.5)* |
| `ueberpruefen` (`/ueberpruefen`) | Deutsche Texte auf Grammatik, Rechtschreibung & Interpunktion prüfen | **Gemini 4 Hydrogen** | **Claude Haiku 5.5** *(oder Sonnet 5.5)* |
| `aktualisieren_kurs` (`/aktualisieren_kurs`) | Skills spiegeln, Lektionsordner anlegen & `KURS.html` rendern | **Gemini 4 Hydrogen** | **Claude Haiku 5.5** |
| `bash-run` (`/bash-run`) | `aufgabe.sh` ausführen und Ausgabe/Exit-Code neutral anzeigen | **Gemini 4 Hydrogen** | **Claude Haiku 5.5** |

## Voraussetzungen

- Eines der oben genannten KI-Tools
- `bash` und `python3` (für die Skripte von `neue_Kurs` und `aktualisieren_kurs`)
- Je Kurs die passende Laufzeit
- Git: Das Repository enthält alle Kurse. Neue Kurse liegen automatisch darin und werden nur auf deinen Wunsch committet.
