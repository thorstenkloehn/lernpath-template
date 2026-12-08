---
description: Prüft die Lösung im aktuellen Lektionsordner und aktualisiert bei Erfolg FORTSCHRITT.md
---

Führe den Modus **`Loesung`** aus dem Skill `{{SLUG}}-lehrer` (`.claude/skills/{{SLUG}}-lehrer/SKILL.md`) aus:
1. Prüfe und teste die Lösung des Schülers im aktuellen Lektionsordner laut `FORTSCHRITT.md`.
2. Gib ausführliches Feedback nach den Kriterien in `.claude/skills/{{SLUG}}-lehrer/references/bewertungs_kriterien.md`.
3. Wenn alles gelöst ist, hake die Lektion in `FORTSCHRITT.md` ab und setze die nächste Lektion als aktiv.
$ARGUMENTS
