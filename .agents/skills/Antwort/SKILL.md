---
name: Antwort
description: >-
  Zeigt die Musterlösung (Antwort) zur aktuellen Aufgabe des gewählten Kurses, wenn der
  Schüler die Aufgabe nicht lösen kann. Verwende diesen Skill immer, wenn der Nutzer "Antwort",
  "/antwort" oder "zeig die Lösung" sagt oder die Aufgabe nicht lösen kann.
---

# Skill: Antwort (Musterlösung zeigen)

Dieser Skill funktioniert im Hauptordner des Repos und zeigt die Antwort im passenden Kurs.

## Vorgehensweise

1. **Kurs ermitteln:** Ein Kurs ist ein Unterordner des Repos mit einer `FORTSCHRITT.md`. Liegt das Arbeitsverzeichnis in einem Kursordner (oder nennt der Nutzer eine Datei dort), gilt dieser Kurs. Gibt es genau einen Kurs, nimm ihn. Gibt es mehrere, frage kurz, welcher gemeint ist. Gibt es noch keinen, verweise auf den Skill `neue_Kurs` (`/neue_kurs <Sprache>`).
2. **Kurs-Dateien lesen:**
   - `<Kurs>/FORTSCHRITT.md` → aktuelle Lektion unter `kurs/<Stufe>/<Kapitel>/<Lektion>/`.
   - Aufgabenstellung und Lektionstext im Lektionsordner lesen.
   - Den bisherigen Versuch des Schülers lesen (Programmierkurs: Code; Sprachkurs: `aufgabe.md`), falls vorhanden.
3. **Antwort zeigen:**
   1. Die vollständige Musterlösung im Chat anzeigen (Programmierkurs: Codeblock; Sprachkurs: Mustertext als Zitat- oder Textblock).
   2. Sie Zeile für Zeile bzw. Satz für Satz auf Deutsch erklären, kurz und anfängergerecht.
   3. Benennen, wo der eigene Versuch des Schülers abwich (falls vorhanden).
   4. Den Schüler bitten, die Lösung selbst abzutippen bzw. in eigenen Worten neu zu schreiben (Programmierkurs: ausführen) und danach `Loesung` aufzurufen.

## Zusatzregeln für Sprachkurse (z. B. Deutsch)

- Nur Grammatik und Wortschatz bis zur aktuellen Lektion verwenden (siehe `<Kurs>/GRAMMATIK.md`, falls vorhanden); kurze, einfache Sätze auf dem Niveau des Kurses.
- Keine Vokabellisten und kein Hören/Diktat. Erkläre neue Wörter nur im Satzzusammenhang.
- Der Mustertext darf nicht 1:1 abgeschrieben werden: Fordere den Schüler auf, ihn mit eigenen Angaben (eigener Name, Ort, Beruf …) umzuschreiben.

## Regeln

- Zeige die Antwort nur, wenn der Schüler sie ausdrücklich verlangt („Antwort“, „zeig die Lösung“). Weise vorher kurz auf die 5-Minuten-Regel hin; bei einer leeren Aufgabendatei biete zuerst `Aufgabe_Lesen` oder `Frage` an.
- Die Musterlösung nur im Chat zeigen, nichts in den Lektionsordner schreiben.
- `FORTSCHRITT.md` nicht ändern. Abhaken geht nur über `Loesung` mit dem eigenen Versuch des Schülers.
- Antworte auf Deutsch, freundlich und anfängergerecht.
