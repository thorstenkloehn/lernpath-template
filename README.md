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

## Voraussetzungen

- Eines der oben genannten KI-Tools
- `bash` und `python3` (für die Skripte von `neue_Kurs` und `aktualisieren_kurs`)
- Je Kurs die passende Laufzeit
- Git: Das Repository enthält alle Kurse. Neue Kurse liegen automatisch darin und werden nur auf deinen Wunsch committet.
