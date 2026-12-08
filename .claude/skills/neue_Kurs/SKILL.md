---
name: neue_Kurs
description: >-
  Legt einen neuen Kurs (Programmiersprache oder natürliche Sprache) als Unterordner im Repo an:
  kurs/L1-L3, FORTSCHRITT.md, ROADME.md, Lehrer-Skill, Commands und Prompts für Claude,
  Codex/agy und Copilot. Funktioniert auch im leeren Template ohne bestehenden Kurs.
  Verwende diesen Skill, wenn der Nutzer "neue_Kurs", "neuen Kurs", "neue Programmiersprache"
  oder "Kurs für <Sprache> anlegen" sagt.
---

# Skill `neue_Kurs`: Neuen Kurs anlegen

Jeder Kurs bekommt einen **eigenen Unterordner** im Repo-Hauptordner. Die Struktur ist in allen
Kursen gleich, nur die Inhalte unterscheiden sich. Die generischen Dateien kommen aus
[`vorlage/`](vorlage/) dieses Skills, es wird **kein** bestehender Kurs als Vorbild gebraucht.

## Zielstruktur `<Sprache>/`

```text
<Sprache>/
├── AGENTS.md  GEMINI.md  CLAUDE.md        # Lehrer-Regeln (Gemini/Claude zeigen auf AGENTS.md)
├── README.md  ROADME.md  plan.md          # Überblick, Lernpfad, Architektur
├── FORTSCHRITT.md                         # Zeile "Aktuelle Lektion" + Checkboxen
├── .gitignore
├── .claude/{skills,commands}/             # <slug>-lehrer + Ueberprüfen, /aufgabe /frage /loesung /aktiv /ueberpruefen
├── .agents/skills/                        # gleiche Skills für Codex / agy
├── .github/{copilot-instructions.md,prompts/,skills/}
└── kurs/
    ├── L1_Grundlagen/Kapitel_NN_<Thema>/Lektion_NN_<thema>/.gitkeep   # nur .gitkeep
    ├── L2_Fortgeschritten/...
    └── L3_Profi/...
```

## Ablauf

1. **Eingaben klären** (nur fragen, was fehlt):
   - Sprache (Anzeigename, z. B. `Rust`) → Ordner `Rust`, Slug `rust` (klein, ohne Leerzeichen).
   - Dateiendung der Aufgaben (`.rs`) und Ausführbefehl (`cargo run` / `rustc`). Sprachkurs ohne Code: `.md` und `-`.
   - Vorwissen des Schülers und Kursziel für L3 (ein Satz).
   - Existiert `<Sprache>/` schon, **abbrechen und nachfragen** – nichts überschreiben.
2. **Gerüst erzeugen** (deterministisch, vom Repo-Hauptordner aus):
   ```bash
   bash .claude/skills/neue_Kurs/scripts/scaffold.sh "<Sprache>" "<slug>" "<.endung>" "<ausführbefehl>" "<Kursziel>"
   ```
   Das Skript füllt die Platzhalter (`{{NAME}}`, `{{SLUG}}`, `{{EXT}}`, `{{RUN}}`, `{{ZIEL}}`) in
   `vorlage/` und legt Commands, Prompts, Lehrer-Skill, `Ueberprüfen`, AGENTS/CLAUDE/GEMINI,
   Copilot-Instruktionen und `kurs/L1…L3` (je mit `.gitkeep`) an. Am Ende listet es offene Platzhalter und TODOs.
3. **Sprachspezifische Inhalte selbst schreiben.** Gliederung nach
   [references/kursmodell.md](references/kursmodell.md), Inhalte an die Sprache anpassen:
   - `ROADME.md`: Lernpfad L1 (Grundlagen, **1 Konzept pro Lektion**), L2, L3 mit Kapiteln und Lektionen.
   - `FORTSCHRITT.md`: gleiche Kapitel/Lektionen als Checkboxen, `**Aktuelle Lektion:**` auf die erste setzen.
     Format, das `aktualisieren_kurs` versteht:
     ```markdown
     **Aktuelle Lektion:** `kurs/L1_Grundlagen/Kapitel_01_<Thema>/Lektion_01_<thema>`

     ## 🟢 L1 Grundlagen
     ### Kapitel 01: <Titel> (`Kapitel_01_<Thema>`)
     - [ ] `Lektion_01_<thema>` – <Beschreibung>
     ```
   - `kurs/`: für **alle** Lektionen aus `FORTSCHRITT.md` je einen Ordner
     `kurs/<Stufe>/Kapitel_NN_<Thema>/Lektion_NN_<thema>/` anlegen – ohne Lösungen. Weil Git leere
     Ordner nicht findet, kommt in jeden Lektionsordner eine leere `.gitkeep`. Am einfachsten:
     `bash .claude/skills/aktualisieren_kurs/scripts/aktualisieren.sh <Sprache>` (legt fehlende Ordner
     samt `.gitkeep` aus `FORTSCHRITT.md` an und rendert `KURS.html`).
   - `.claude/skills/<slug>-lehrer/references/bewertungs_kriterien.md`: das `TODO` durch Checklisten L1/L2/L3 mit den Tools der Sprache ersetzen (Linter, Formatter, Tests, Namenskonventionen).
   - `.gitignore`: Build-Artefakte der Sprache.
   - `README.md`, `plan.md`: Kurzfassung angepasst an Sprache und Ziel.
   - Im Haupt-`README.md` die Tabelle **Kurse** um eine Zeile für den neuen Kurs ergänzen.
4. **Spiegeln:** `.claude/skills/*` nach `.agents/skills/` und `.github/skills/` kopieren (macht auch `aktualisieren.sh`).
5. **Prüfen:** jede Lektion in `FORTSCHRITT.md` hat einen Ordner mit `.gitkeep`
   (`find <Sprache>/kurs -mindepth 3 -maxdepth 3 -type d -empty` ohne Treffer); `grep -rn "{{\|TODO(neue_Kurs)" <Sprache>` ohne Treffer.
6. **Zusammenfassen:** Ordner, Anzahl Kapitel/Lektionen, nächster Schritt (`/aufgabe` im neuen Ordner).
   Kein eigenes `git init`: das Repo ist ein Monolith für alle Kurse. Committen und pushen nur auf Wunsch.

## Regeln
- Lektionsordner enthalten nur `.gitkeep`; keine Lösungen vorgeben (Spoiler-Verbot gilt auch für den Kursaufbau).
- Pro Lektion **ein** Konzept, vom Einfachen zum Komplexen; Kapitel 3–8 Lektionen.
- Antworten und Kursinhalte auf **Deutsch**.
- Bestehende Kurse niemals verändern.
- Das `.gitignore` des Kurses nur für Build-Artefakte der Sprache; der Kurs-Ordner selbst wird nicht ignoriert.
