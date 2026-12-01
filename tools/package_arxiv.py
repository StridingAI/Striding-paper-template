#!/usr/bin/env python3
"""Build and package only the inputs actually needed for the paper."""
from pathlib import Path
import re
import subprocess
from zipfile import ZipFile, ZIP_DEFLATED

ROOT = Path(__file__).resolve().parents[1]
subprocess.run(["bash", "build.sh"], cwd=ROOT, check=True)
files = set()
allowed = {".tex", ".cls", ".sty", ".bst", ".bib", ".pdf", ".png", ".jpg", ".jpeg", ".otf", ".ttf"}

def add(path):
    resolved = path.resolve()
    if not resolved.is_relative_to(ROOT):
        return
    rel = resolved.relative_to(ROOT)
    if rel.parts[0] in {"build", "dist"}:
        return
    if resolved.is_file() and resolved.suffix.lower() in allowed:
        files.add(rel)

for line in (ROOT / "build/main.fls").read_text().splitlines():
    if line.startswith("INPUT "):
        add(ROOT / line[6:])
# BibTeX inputs are not always listed in the pdfLaTeX recorder file.
aux = (ROOT / "build/main.aux").read_text()
for group in re.findall(r"\\bibdata\{([^}]+)\}", aux):
    for name in group.split(","):
        add(ROOT / (name + ".bib"))
for group in re.findall(r"\\bibstyle\{([^}]+)\}", aux):
    add(ROOT / (group + ".bst"))
assert Path("main.tex") in files, "Main source missing from dependency list"
out = ROOT / "dist/arxiv-source.zip"
out.parent.mkdir(exist_ok=True)
with ZipFile(out, "w", ZIP_DEFLATED) as archive:
    for rel in sorted(files):
        archive.write(ROOT / rel, rel.as_posix())
    bbl = ROOT / "build/main.bbl"
    if bbl.exists():
        archive.write(bbl, "main.bbl")
with ZipFile(out) as archive:
    assert archive.testzip() is None
print(f"arXiv source: {out}")
