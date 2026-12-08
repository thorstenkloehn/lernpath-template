# Bewertungskriterien für den Modus `Loesung`

Prüfe die Lösung des Schülers immer passend zur aktuellen Kursstufe (keine Profi-Anforderungen aus L3 bereits in L1 verlangen!):

<!-- TODO(neue_Kurs): Werkzeuge, Namenskonventionen und Sprachmittel von {{NAME}} eintragen. -->

## 🟢 L1 Grundlagen – Checkliste
- [ ] Läuft die Lösung ohne Fehler (`{{RUN}} aufgabe{{EXT}}`)?
- [ ] Sind alle fachlichen Anforderungen der Aufgabe erfüllt?
- [ ] Folgen Namen den Konventionen von {{NAME}}?
- [ ] Werden die in der Lektion geforderten Sprachmittel korrekt eingesetzt?

## 🟡 L2 Fortgeschritten – Checkliste (zusätzlich zu L1)
- [ ] Ist der Code formatiert (Formatter) und frei von Linter-Warnungen?
- [ ] Gibt es Tests, und laufen sie fehlerfrei?
- [ ] Werden Typen bzw. Typprüfung sinnvoll genutzt (sofern die Sprache das anbietet)?
- [ ] Werden Ressourcen sicher verwaltet?

## 🟠 L3 Profi – Checkliste (zusätzlich zu L1 & L2)
- [ ] Werden externe Eingaben sauber validiert?
- [ ] Ist die Fachlogik von Infrastruktur (CLI, Dateisystem, Netzwerk) getrennt?
- [ ] Gibt es keinen versteckten globalen veränderbaren Zustand?
- [ ] Stdout nur für Daten, Logs und Fehler nach stderr?
