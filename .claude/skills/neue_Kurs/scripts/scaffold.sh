#!/usr/bin/env bash
# Erzeugt das generische Gerüst eines neuen Kurses aus der Vorlage in ../vorlage/.
# Aufruf: scaffold.sh "<Sprache>" "<slug>" "<.endung>" "<ausführbefehl>" ["<Kursziel>"]
set -euo pipefail

NAME="${1:?Sprache fehlt}"; SLUG="${2:?Slug fehlt}"; EXT="${3:?Endung fehlt}"; RUN="${4:?Ausführbefehl fehlt}"
ZIEL="${5:-{{ZIEL\}\}}"
SKILL_DIR=$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)
ROOT=$(cd "$SKILL_DIR/../../.." && pwd)
SRC="$SKILL_DIR/vorlage"
REF="$SKILL_DIR/references"
DST="$ROOT/$NAME"

[[ -e "$DST" ]] && { echo "Fehler: $DST existiert bereits." >&2; exit 1; }
[[ -d "$SRC" ]] || { echo "Fehler: Vorlage $SRC fehlt." >&2; exit 1; }
[[ "$SLUG" =~ ^[a-z0-9-]+$ ]] || { echo "Fehler: Slug nur a-z, 0-9 und -." >&2; exit 1; }

mkdir -p "$DST"/{.claude/skills,.claude/commands,.agents/skills,.github/prompts,.github/skills}
mkdir -p "$DST"/kurs/{L1_Grundlagen,L2_Fortgeschritten,L3_Profi}
touch "$DST"/kurs/{L1_Grundlagen,L2_Fortgeschritten,L3_Profi}/.gitkeep  # Git trackt keine leeren Ordner

esc() { printf '%s' "$1" | sed -e 's/[\/&|]/\\&/g'; }
adapt() { # Vorlage kopieren und Platzhalter ersetzen
  sed -e "s|{{NAME}}|$(esc "$NAME")|g" \
      -e "s|{{SLUG}}|$(esc "$SLUG")|g" \
      -e "s|{{EXT}}|$(esc "$EXT")|g" \
      -e "s|{{RUN}}|$(esc "$RUN")|g" \
      -e "s|{{ZIEL}}|$(esc "$ZIEL")|g" "$1" > "$2"
}

# Commands und Prompts
for f in aktiv aufgabe frage loesung ueberpruefen; do
  adapt "$SRC/commands/$f.md" "$DST/.claude/commands/$f.md"
  adapt "$SRC/prompts/$f.prompt.md" "$DST/.github/prompts/$f.prompt.md"
done

# Lehrer-Skill + Ueberprüfen
L="$DST/.claude/skills/${SLUG}-lehrer"
mkdir -p "$L/references" "$DST/.claude/skills/Ueberprüfen"
adapt "$SRC/lehrer/SKILL.md" "$L/SKILL.md"
adapt "$SRC/lehrer/references/bewertungs_kriterien.md" "$L/references/bewertungs_kriterien.md"
cp "$SRC/ueberpruefen_SKILL.md" "$DST/.claude/skills/Ueberprüfen/SKILL.md"

# Projekt-Modus und Projekt-Checkliste anhängen
cat "$REF/projekt_modus.md" >> "$L/SKILL.md"
cat "$REF/projekt_kriterien.md" >> "$L/references/bewertungs_kriterien.md"

# Spiegel für Codex/agy und Copilot
cp -r "$DST/.claude/skills/." "$DST/.agents/skills/"
cp -r "$DST/.claude/skills/." "$DST/.github/skills/"

# Basis-Regeln
for f in AGENTS.md GEMINI.md CLAUDE.md; do adapt "$SRC/$f" "$DST/$f"; done
adapt "$SRC/copilot-instructions.md" "$DST/.github/copilot-instructions.md"

echo "Gerüst erstellt: $DST"
echo "Noch zu schreiben: ROADME.md, FORTSCHRITT.md, README.md, plan.md, .gitignore, bewertungs_kriterien.md, kurs/-Lektionsordner (jeweils mit .gitkeep)"
echo "--- Offene Platzhalter (bitte füllen) ---"
grep -rn "{{\|TODO(neue_Kurs)" "$DST" || echo "keine"
