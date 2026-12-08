---
name: aktualisieren_kurs
description: >-
  Aktualisiert einen bestehenden Kurs im Repo: legt aus FORTSCHRITT.md fehlende
  Kapitel-/Lektionsordner neu an, spiegelt die Skills nach .agents und .github und rendert
  eine HTML-Übersicht (KURS.html) mit Fortschritt.
  Verwende diesen Skill, wenn der Nutzer "aktualisieren_kurs", "Kurs aktualisieren",
  "Kurs neu bauen" oder "Kurs rendern" sagt.
---

# Skill `aktualisieren_kurs`: Kurs aktualisieren, neu bauen und rendern

Ergänzung zu `neue_Kurs` (legt Kurse an). Dieser Skill pflegt einen **bestehenden** Kurs.
`FORTSCHRITT.md` ist die einzige Quelle der Wahrheit für Kapitel und Lektionen.

## Ablauf

1. **Kurs bestimmen:** Argument (Name des Kursordners, z. B. `bash` oder `Python`) oder `alle`
   (= jeder Unterordner mit `FORTSCHRITT.md`). Fehlt es, frage nach.
   Existiert `<Kurs>/FORTSCHRITT.md` nicht, abbrechen. Gibt es noch keinen Kurs, auf `neue_Kurs` verweisen.
2. **Skills aktualisieren:** `.claude/skills/*` ist die Quelle; nach `.agents/skills/` und `.github/skills/` spiegeln.
   Gilt für die Root-Skills (ohne `neue_Kurs`) und für die Skills im Kursordner (`<Kurs>/.claude/skills`).
3. **Neu bauen:** fehlende Ordner `kurs/<Stufe>/<Kapitel>/<Lektion>` aus `FORTSCHRITT.md` anlegen.
   **Nie** vorhandene Dateien überschreiben oder löschen (Schülerlösungen!). Ordner, die nicht mehr in
   `FORTSCHRITT.md` stehen, nur melden.
4. **Rendern:** `<Kurs>/KURS.html` erzeugen (Kapitel, Lektionen, Häkchen, aktuelle Lektion markiert, Fortschrittsbalken).
5. **Alles per Skript** (vom Repo-Hauptordner aus):
   ```bash
   bash .claude/skills/aktualisieren_kurs/scripts/aktualisieren.sh <Kurs|alle>
   ```
6. **Zusammenfassen:** neue Ordner, gespiegelte Skills, Pfad der HTML-Datei, verwaiste Ordner.
   Committen nur auf Wunsch.
