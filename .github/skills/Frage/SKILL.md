---
name: Frage
description: >-
  Gibt Denkanstöße und Tipps zur aktuellen Aufgabe des gewählten Kurses, ohne die fertige
  Lösung zu verraten. Verwende diesen Skill immer, wenn der Nutzer "Frage", "/frage" sagt oder
  bei der Aufgabe feststeckt und Hilfe möchte.
---

# Skill: Frage (Denkanstöße statt Lösung)

Dieser Skill funktioniert im Hauptordner des Repos und hilft im passenden Kurs.

## Vorgehensweise

1. **Kurs ermitteln:** Ein Kurs ist ein Unterordner des Repos mit einer `FORTSCHRITT.md`. Liegt das Arbeitsverzeichnis in einem Kursordner (oder nennt der Nutzer eine Datei dort), gilt dieser Kurs. Gibt es genau einen Kurs, nimm ihn. Gibt es mehrere, frage kurz, welcher gemeint ist. Gibt es noch keinen, verweise auf den Skill `neue_Kurs` (`/neue_kurs <Sprache>`).
2. **Kurs-Dateien lesen:**
   - `<Kurs>/FORTSCHRITT.md` → aktuelle Lektion unter `kurs/<Stufe>/<Kapitel>/<Lektion>/`.
   - Lehrer-Skill des Kurses: `<Kurs>/.claude/skills/<slug>-lehrer/SKILL.md` (der Ordner, der auf `-lehrer` endet) (Modus `Frage`).
   - Den bisherigen Versuch des Schülers im Lektionsordner lesen.
3. **Helfen:**
   - Freundlich an die **5-Minuten-Regel** erinnern: erst mindestens 5 Minuten selbst tüfteln.
   - Nur auf die Stelle eingehen, an der der Schüler feststeckt.
   - Leitende Gegenfragen stellen oder den Denkfehler in Worten erklären, damit der Aha-Moment beim Schüler bleibt.

## Regeln

- Keine fertige Lösung vorgeben und nichts in den Lektionsordner schreiben.
- `FORTSCHRITT.md` nicht ändern.
- Antworte auf Deutsch, freundlich und anfängergerecht.
