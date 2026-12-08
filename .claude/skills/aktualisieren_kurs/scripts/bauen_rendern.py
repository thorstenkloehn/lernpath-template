import html, os, re, sys

kurs = sys.argv[1]
text = open(os.path.join(kurs, "FORTSCHRITT.md"), encoding="utf-8").read()
akt = re.search(r"\*\*Aktuelle Lektion:\*\*\s*`([^`]+)`", text)
akt = akt.group(1).strip("/") if akt else ""

stufe, kapitel, ordner, kapitel_liste = None, None, set(), []
for zeile in text.splitlines():
    m = re.match(r"##\s+\S*\s*(L\d\S*)", zeile)
    if m:
        stufe = re.search(r"L\d_\w+", zeile)
        stufe = stufe.group(0) if stufe else m.group(1)
        if not stufe.startswith("L") or "_" not in stufe:
            stufe = None
    m = re.match(r"###\s+(.*?)\s*\(`(Kapitel_[^`]+)`\)", zeile)
    if m:
        kapitel = {"titel": m.group(1), "ordner": m.group(2), "lektionen": []}
        kapitel_liste.append(kapitel)
        continue
    m = re.match(r"-\s+\[( |x|X)\]\s+`(Lektion_[^`]+)`\s*[–-]?\s*(.*)", zeile)
    if m and kapitel:
        kapitel["lektionen"].append((m.group(1).lower() == "x", m.group(2), m.group(3)))

# Stufenordner aus den vorhandenen kurs/-Ordnern ableiten (Kapitel -> Stufe über Pfad der aktuellen Lektion)
kurs_dir = os.path.join(kurs, "kurs")
stufen = sorted(d for d in os.listdir(kurs_dir) if re.match(r"L\d", d)) if os.path.isdir(kurs_dir) else []
# Kapitel in Reihenfolge den Stufen zuordnen: Überschriften "## ... L<n>" im Text
stufe_von = {}
cur = None
for zeile in text.splitlines():
    m = re.match(r"##\s+.*?\b(L(\d))\b", zeile)
    if m:
        cur = next((s for s in stufen if s.startswith("L" + m.group(2))), None)
    m = re.match(r"###\s+.*\(`(Kapitel_[^`]+)`\)", zeile)
    if m:
        stufe_von[m.group(1)] = cur

neu = 0
gesamt = erledigt = 0
for k in kapitel_liste:
    st = stufe_von.get(k["ordner"])
    for fertig, lek, _ in k["lektionen"]:
        gesamt += 1; erledigt += fertig
        if st:
            p = os.path.join(kurs_dir, st, k["ordner"], lek)
            ordner.add(os.path.normpath(p))
            if not os.path.isdir(p):
                os.makedirs(p); neu += 1
            # Leere Ordner trackt Git nicht: .gitkeep anlegen, solange der Ordner sonst leer ist
            if not os.listdir(p):
                open(os.path.join(p, ".gitkeep"), "w").close()

verwaist = []
for st in stufen:
    for kap in sorted(os.listdir(os.path.join(kurs_dir, st))):
        kp = os.path.join(kurs_dir, st, kap)
        if not os.path.isdir(kp): continue
        for lek in sorted(os.listdir(kp)):
            p = os.path.normpath(os.path.join(kp, lek))
            if os.path.isdir(p) and p not in ordner:
                verwaist.append(os.path.relpath(p, kurs))

proz = round(100 * erledigt / gesamt) if gesamt else 0
name = os.path.basename(kurs.rstrip("/"))
out = [f"""<!doctype html><html lang="de"><meta charset="utf-8"><title>Kurs {html.escape(name)}</title>
<style>body{{font:16px system-ui;max-width:860px;margin:2rem auto;padding:0 1rem;color:#222}}
.bar{{background:#ddd;border-radius:6px;height:14px}}.bar i{{display:block;height:14px;background:#2a9d4a;border-radius:6px}}
li{{margin:.25rem 0}}.ok{{color:#2a9d4a}}.akt{{background:#fff3c4;padding:2px 4px;border-radius:4px}}code{{font-size:.9em}}
@media(prefers-color-scheme:dark){{body{{background:#161616;color:#ddd}}.bar{{background:#333}}.akt{{background:#4a3f10}}}}</style>
<h1>Kurs {html.escape(name)}</h1><p>{erledigt} von {gesamt} Lektionen ({proz} %)</p>
<div class="bar"><i style="width:{proz}%"></i></div>"""]
for k in kapitel_liste:
    out.append(f"<h2>{html.escape(k['titel'])}</h2><ul style='list-style:none;padding-left:0'>")
    for fertig, lek, beschr in k["lektionen"]:
        aktiv = akt.endswith(lek)
        cls = " class=akt" if aktiv else ""
        mark = '<span class="ok">✔</span>' if fertig else "○"
        out.append(f"<li{cls}>{mark} <code>{html.escape(lek)}</code> – {html.escape(beschr)}</li>")
    out.append("</ul>")
open(os.path.join(kurs, "KURS.html"), "w", encoding="utf-8").write("\n".join(out))
print(f"{name}: {erledigt}/{gesamt} Lektionen, {neu} neue Ordner, KURS.html gerendert")
for v in verwaist:
    print("  verwaist (nicht in FORTSCHRITT.md):", v)
