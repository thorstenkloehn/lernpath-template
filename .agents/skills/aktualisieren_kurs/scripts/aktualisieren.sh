#!/usr/bin/env bash
# Aktualisiert Skills, baut Lektionsordner und rendert KURS.html.
# Aufruf: aktualisieren.sh <Kursordner|alle>
set -euo pipefail
# Skript liegt in <ROOT>/.claude/skills/aktualisieren_kurs/scripts/ (bzw. .agents/.github)
ROOT=$(cd "$(dirname "${BASH_SOURCE[0]}")/../../../.." && pwd)
arg=${1:-}
[ -n "$arg" ] || { echo "Aufruf: $0 <Kursordner|alle>"; exit 1; }

spiegeln() { # $1 = Basisordner mit .claude/skills; $2 = auszulassender Skill (optional)
  local base=$1 skip=${2:-} t s n
  [ -d "$base/.claude/skills" ] || return 0
  for t in .agents .github; do
    mkdir -p "$base/$t/skills"
    for s in "$base"/.claude/skills/*/; do
      [ -d "$s" ] || continue
      n=$(basename "$s")
      [ -n "$skip" ] && [ "$n" = "$skip" ] && continue
      rm -rf "${base:?}/$t/skills/$n"; cp -r "$s" "$base/$t/skills/$n"
    done
  done
}

# 1) Root-Skills spiegeln (.claude -> .agents, .github); neue_Kurs bleibt nur in .claude
spiegeln "$ROOT" neue_Kurs
echo "Root-Skills gespiegelt (.agents, .github)"

# 2) Kurse bestimmen
if [ "$arg" = alle ]; then
  kurse=()
  for f in "$ROOT"/*/FORTSCHRITT.md; do [ -f "$f" ] && kurse+=("$(basename "$(dirname "$f")")"); done
  [ ${#kurse[@]} -gt 0 ] || { echo "Noch keine Kurse vorhanden. Lege einen an mit: /neue_kurs <Sprache>"; exit 0; }
else
  kurse=("$arg")
fi

# 3) Pro Kurs: Kurs-Skills spiegeln, Ordner bauen, KURS.html rendern
for k in "${kurse[@]}"; do
  [ -f "$ROOT/$k/FORTSCHRITT.md" ] || { echo "Übersprungen: $k (keine FORTSCHRITT.md)"; continue; }
  spiegeln "$ROOT/$k"
  python3 -I "$(dirname "${BASH_SOURCE[0]}")/bauen_rendern.py" "$ROOT/$k"
done
