---
name: bash-run
description: >-
  Führt `bash aufgabe.sh` im aktuellen Lektionsordner eines Bash-Kurses aus und zeigt Ausgabe
  und Exit-Code, ohne zu bewerten. Verwende diesen Skill immer, wenn der Nutzer "bash-run",
  "/bash-run" oder "Skript ausführen" in einem Bash-Kurs sagt.
---

# Skill: bash-run (Aufgabe ausführen, nicht bewerten)

Dieser Skill funktioniert im Hauptordner des Repos und führt die Schüler-Datei in einem Bash-Kurs aus
(Kursordner mit `FORTSCHRITT.md`, dessen Lehrer-Skill `bash-lehrer` heißt, meist `bash/`).

## Vorgehensweise

1. Bash-Kurs ermitteln. Gibt es keinen, sage das und verweise auf `/neue_kurs bash`.
2. Lies `<Kurs>/FORTSCHRITT.md` und ermittle die Zeile `Aktuelle Lektion` (Ordner unter `<Kurs>/kurs/`).
3. Führe aus: `cd <Kurs>/kurs/<Lektionsordner> && bash aufgabe.sh <Argumente>` (Argumente nur, wenn der Nutzer welche nennt).
4. Zeige die Ausgabe und den Exit-Code.
5. Fehlt `aufgabe.sh`, nenne nur den erwarteten Pfad.

## Regeln

- Nicht bewerten, nichts ändern, keine Lösung verraten.
- Für die Abgabe und Bewertung gibt es den Skill `Loesung` bzw. `/loesung`.
- Gilt nur für Bash-Kurse.
