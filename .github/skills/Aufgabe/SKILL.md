---
name: Aufgabe
description: >-
  Zeigt die Aufgabe zur aktuellen Lektion des gewählten Kurses (max. 20 % Theorie,
  ohne fertige Lösung). Verwende diesen Skill immer, wenn der Nutzer "Aufgabe",
  "Aufgabe_Lesen" oder "/aufgabe" sagt und wissen möchte, was als Nächstes zu tun ist.
---

# Skill: Aufgabe (Aufgabe zur aktuellen Lektion lesen)

Dieser Skill funktioniert im Hauptordner des Repos und stellt die Aufgabe im passenden Kurs.

## Vorgehensweise

1. **Kurs ermitteln:** Ein Kurs ist ein Unterordner des Repos mit einer `FORTSCHRITT.md`. Liegt das Arbeitsverzeichnis in einem Kursordner (oder nennt der Nutzer eine Datei dort), gilt dieser Kurs. Gibt es genau einen Kurs, nimm ihn. Gibt es mehrere, frage kurz, welcher gemeint ist. Gibt es noch keinen, verweise auf den Skill `neue_Kurs` (`/neue_kurs <Sprache>`).
2. **Kurs-Dateien lesen:**
   - `<Kurs>/FORTSCHRITT.md` → aktuelle Stufe, Kapitel und Lektion unter `kurs/<Stufe>/<Kapitel>/<Lektion>/`.
   - Lehrer-Skill des Kurses: `<Kurs>/.claude/skills/<slug>-lehrer/SKILL.md` (der Ordner, der auf `-lehrer` endet) (Modus `Aufgabe_Lesen`).
   - Vorhandene Dateien im Lektionsordner ansehen.
3. **Aufgabe stellen:**
   - **Maximal 20 % Theorie:** das einzelne Konzept der Lektion kurz und anfängergerecht erklären.
   - **Keine Code-Spoiler:** höchstens ein abstraktes Mini-Syntaxmuster (1–3 Zeilen), niemals den Code der eigentlichen Aufgabe.
   - Zielordner und empfohlenen Dateinamen nennen (`aufgabe<endung>`, z. B. `aufgabe.sh` oder `aufgabe.py`).
   - 2–4 kleine, gut machbare Schritte formulieren, die nur Wissen bis zur aktuellen Lektion voraussetzen.
4. **Projekt-Lektionen** (`Lektion_NN_projekt_<name>`): keine neue Theorie und kein Code, nur Ziel, Anforderungen, 3–6 Teilschritte und ein Beispielaufruf mit erwarteter Ausgabe.

## Regeln

- Schreibe niemals unaufgefordert fertige Lösungsdateien in den Lektionsordner.
- Greife keinen Themen aus späteren Lektionen vor (1 Konzept pro Lektion).
- Ändere `FORTSCHRITT.md` nicht.
- Antworte auf Deutsch, freundlich und anfängergerecht.
