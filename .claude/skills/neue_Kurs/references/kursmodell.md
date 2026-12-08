# Kursmodell für jede Sprache

Gemeinsames Gerüst für `ROADME.md`, `FORTSCHRITT.md` und `kurs/`. Kapitel und Lektionen an die Sprache
anpassen: Nicht passende Themen weglassen, fehlende ergänzen (z. B. Speicherverwaltung bei Rust, Goroutinen bei Go).

## Regeln
- **1 Konzept pro Lektion**, 3–8 Lektionen pro Kapitel, vom Einfachen zum Komplexen.
- Lektionsordner: `Lektion_NN_<thema>` (klein, ASCII, Unterstriche), Kapitel: `Kapitel_NN_<Thema>`.
- Ordner enthalten nur `.gitkeep` (damit Git sie trackt), keine Lösungen. Aufgabendatei heißt `aufgabe<endung>`.
- Jede Lektion knüpft an das Vorwissen des Schülers an (z. B. Bash-Kenntnisse) und nennt das Pendant dazu.
- `FORTSCHRITT.md`: erste Zeile `**Aktuelle Lektion:**` mit Pfad, dann Checkboxen je Kapitel.

## Projekte (feste Regel)
| Wann | Was | Umfang |
| :--- | :--- | :--- |
| **Ende jedes L1-Kapitels** | Mini-Projekt, nutzt nur den Stoff dieses Kapitels | 1 Lektion `Lektion_NN_projekt_<name>`, ca. 20–30 Minuten |
| **Ende von L1 und L2** | Meilenstein-Projekt, verbindet alle Kapitel der Stufe (L2 mit Tests und Linter) | 2–4 Lektionen |
| **Ende von L3** | Abschlussprojekt mit realem Nutzen | eigenes Kapitel |

- Projekt-Lektionen stehen **am Kapitelende**, nie davor. Die Regel „1 Konzept pro Lektion“ gilt für alle anderen Lektionen weiter.
- Sie werden wie normale Lektionen in `ROADME.md` und `FORTSCHRITT.md` eingetragen.
- Den Projekt-Modus für den Lehrer-Skill und die Projekt-Checkliste hängt `scaffold.sh` automatisch an
  (`references/projekt_modus.md`, `references/projekt_kriterien.md`).

## L1 Grundlagen (8 Kapitel, ca. 25–30 Lektionen)
| Kapitel | Inhalt |
| :--- | :--- |
| 01 Erste Schritte & Variablen | Ausgabe, Kommentare, Variablen, Zahlen, Wahrheitswerte, Vergleiche |
| 02 Eingabe & Strings | Eingabe, Typumwandlung, String-Formatierung, String-Methoden |
| 03 Kontrollfluss | if/else, mehrere Fälle, Logik, for, while, break/continue, Mustervergleich |
| 04 Sammlungen | Listen/Arrays, Durchlaufen, Teilbereiche, Tupel, Wörterbücher, Mengen |
| 05 Funktionen | Definition, Parameter, Rückgabe, Standardwerte, Gültigkeitsbereich, Funktionen als Werte |
| 06 Fehlerbehandlung | Fehlerarten, try/catch oder Result, eigene Fehler, Aufräumen (finally/defer) |
| 07 Typen & Datenmodelle | Klassen/Structs, Methoden, Unveränderlichkeit, Schnittstellen |
| 08 Module & Dateien | Importe, Dateien lesen/schreiben, Pfade, JSON, Paketverwaltung |

## L2 Fortgeschritten (5 Kapitel)
| Kapitel | Inhalt |
| :--- | :--- |
| 01 Tests | Unit-Tests, Testdaten, Mocks, Abdeckung |
| 02 Werkzeuge | Formatter, Linter, Typprüfung, Build-System |
| 03 Typsystem | Generics, Typannotationen, Protokolle/Traits |
| 04 Ressourcen & Nebenläufigkeit | Kontextmanager/RAII, Prozesse, Threads, async |
| 05 Architektur | Entkopplung, Dependency Injection, Domain vs. Infrastruktur |

## L3 Profi (Abschlussprojekt, 3–5 Kapitel)
Ein reales Ziel pro Sprache, z. B. CLI-Tool (Argumente, stdin/stdout, Exit-Codes), HTTP-Client/-Server,
Claude Code Hook oder MCP-Server, Paketierung und Veröffentlichung. Stdout nur für Daten, Logs nach stderr.

## Checkliste für `bewertungs_kriterien.md`
Pro Stufe L1/L2/L3 ein Block mit: läuft ohne Fehler, Anforderungen erfüllt, Namenskonventionen der Sprache,
geforderte Sprachmittel korrekt, ab L2 Formatter/Linter/Typprüfer/Tests, ab L3 Eingabevalidierung und saubere Trennung.
