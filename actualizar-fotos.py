"""Prepara las fotos de fotos-portfolio/ para la web.

Cada subcarpeta (p. ej. "02 Filmmaker") es un servicio. Las fotos se reducen
(lado largo 1400 px, JPEG) y se copian a portfolio/, y se reescribe
portfolio-fotos.js con la lista de fotos de cada servicio, en orden alfabético.
Uso: python3 actualizar-fotos.py   (necesita macOS por `sips`)
"""
import json, re, shutil, subprocess, sys, unicodedata
from pathlib import Path

ROOT = Path(__file__).resolve().parent
SRC, OUT = ROOT / "fotos-portfolio", ROOT / "portfolio"
EXTS = {".jpg", ".jpeg", ".png", ".heic", ".webp", ".tif", ".tiff", ".pdf"}  # de un PDF se usa la primera página
# nombres de carpeta que no pueden llevar "/" en el disco
NAMES = {"International Sports - Cultural Host": "International Sports / Cultural Host"}

def slug(t):
    t = unicodedata.normalize("NFKD", t).encode("ascii", "ignore").decode()
    return re.sub(r"[^a-z0-9]+", "-", t.lower()).strip("-")

def main():
    if OUT.exists():
        shutil.rmtree(OUT)
    OUT.mkdir()
    gallery = {}
    for folder in sorted(p for p in SRC.iterdir() if p.is_dir()):
        name = re.sub(r"^\d+\s*", "", folder.name).strip()
        name = NAMES.get(name, name)
        photos = sorted(p for p in folder.iterdir() if p.suffix.lower() in EXTS and not p.name.startswith("."))
        files = []
        for n, ph in enumerate(photos, 1):
            dest = OUT / f"{slug(name)}-{n:02d}.jpg"
            r = subprocess.run(["sips", "-s", "format", "jpeg", "-s", "formatOptions", "78", "-Z", "1400", str(ph), "--out", str(dest)],
                               capture_output=True, text=True)
            if r.returncode or not dest.exists():
                print(f"  no se pudo convertir: {ph.name}", file=sys.stderr)
                continue
            files.append(f"portfolio/{dest.name}")
        if files:
            gallery[name] = files
        print(f"{name}: {len(files)} foto(s)")
    js = "/* Generado por actualizar-fotos.py: no editar a mano */\nwindow.SERVICE_GALLERY = " + json.dumps(gallery, ensure_ascii=False, indent=2) + ";\n"
    (ROOT / "portfolio-fotos.js").write_text(js, encoding="utf-8")

if __name__ == "__main__":
    main()
