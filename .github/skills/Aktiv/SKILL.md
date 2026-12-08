---
name: Aktiv
description: >-
  Startet eine Active-Recall-Übung (Aktives_Coden) zur aktuellen Lektion des gewählten Kurses.
  Verwende diesen Skill immer, wenn der Nutzer "Aktiv", "Aktives_Coden" oder "/aktiv" sagt.
---

# Skill: Aktiv (Aktives_Coden, Active Recall)

Dieser Skill funktioniert im Hauptordner des Repos und trainiert im passenden Kurs das Abrufen aus dem Gedächtnis.

## Vorgehensweise

1. **Kurs ermitteln:** Ein Kurs ist ein Unterordner des Repos mit einer `FORTSCHRITT.md`. Liegt das Arbeitsverzeichnis in einem Kursordner (oder nennt der Nutzer eine Datei dort), gilt dieser Kurs. Gibt es genau einen Kurs, nimm ihn. Gibt es mehrere, frage kurz, welcher gemeint ist. Gibt es noch keinen, verweise auf den Skill `neue_Kurs` (`/neue_kurs <Sprache>`).
2. **Kurs-Dateien lesen:**
   - `<Kurs>/FORTSCHRITT.md` → aktuelle Lektion.
   - Lehrer-Skill des Kurses: `<Kurs>/.claude/skills/<slug>-lehrer/SKILL.md` (der Ordner, der auf `-lehrer` endet) (Modus `Aktives_Coden`).
3. **Übung durchführen:**
   1. Ein kurzes, abgeschlossenes Konzept-Beispiel zeigen, das **nicht** mit der Lektionsaufgabe identisch ist, und jede Zeile kurz erklären.
   2. Den Schüler bitten, die Erklärung auszublenden.
   3. Eine kleine Transfer-Übung stellen, die er komplett aus dem Gedächtnis („From Scratch“) im aktuellen Ordner nachbaut.
   4. Bleibt er stecken, nur minimale Impulse geben (wie im Skill `Frage`).

## Regeln

- Die Lektionsaufgabe nicht vorwegnehmen und keine fertige Lösung in den Lektionsordner schreiben.
- `FORTSCHRITT.md` nicht ändern.
- Antworte auf Deutsch, freundlich und anfängergerecht.
