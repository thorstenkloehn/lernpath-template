---
name: Loesung
description: >-
  Prüft die Lösung des Schülers im aktuellen Lektionsordner des gewählten Kurses,
  gibt Feedback und hakt die Lektion bei Erfolg in FORTSCHRITT.md ab.
  Verwende diesen Skill immer, wenn der Nutzer "Loesung", "Lösung" oder "/loesung" sagt
  und seine Aufgabe prüfen lassen möchte.
---

# Skill: Loesung (Lösung prüfen)

Dieser Skill funktioniert im Hauptordner des Repos und prüft die Lösung im passenden Kurs.

## Vorgehensweise

1. **Kurs ermitteln:** Ein Kurs ist ein Unterordner des Repos mit einer `FORTSCHRITT.md`. Liegt das Arbeitsverzeichnis in einem Kursordner (oder nennt der Nutzer eine Datei dort), gilt dieser Kurs. Gibt es genau einen Kurs, nimm ihn. Gibt es mehrere, frage kurz, welcher gemeint ist. Gibt es noch keinen, verweise auf den Skill `neue_Kurs` (`/neue_kurs <Sprache>`).
2. **Kurs-Dateien lesen:**
   - `<Kurs>/FORTSCHRITT.md` → aktuelle Stufe, Kapitel und Lektion unter `kurs/<Stufe>/<Kapitel>/<Lektion>/`.
   - Lehrer-Skill des Kurses: `<Kurs>/.claude/skills/<slug>-lehrer/SKILL.md` (der Ordner, der auf `-lehrer` endet) (Modus `Loesung`).
   - Bewertungskriterien: `references/bewertungs_kriterien.md` im Lehrer-Skill.
3. **Lösung prüfen und ausführen:**
   - Mit dem Ausführbefehl und den Werkzeugen des Kurses (siehe Bewertungskriterien), z. B. Bash: `bash <datei>.sh`, ab L2 zusätzlich `shellcheck`; Python: Skript bzw. Tests der Lektion.
   - Sprachkurse ohne Code (z. B. Deutsch): den Text in `aufgabe.md` nach den Kriterien prüfen.
   - Bei Projekt-Lektionen (`Lektion_NN_projekt_<name>`) zusätzlich die Projekt-Checkliste anwenden.
4. **Strukturiertes Feedback:**
   1. Was gut gelungen ist.
   2. Fehler und Verbesserungspotenzial als gezielte Hinweise, ohne die fertige Lösung zu verraten.
   3. Wenn alle Kriterien erfüllt sind: gratulieren, optional ein kurzer Profi-Tipp, die Lektion in `FORTSCHRITT.md` abhaken und die nächste Lektion als aktiv setzen.

## Regeln

- Schreibe niemals unaufgefordert fertige Lösungsdateien in den Lektionsordner.
- Ändere `FORTSCHRITT.md` nur, wenn die Lektion wirklich bestanden ist.
- Gib das Feedback auf Deutsch, freundlich und anfängergerecht.
