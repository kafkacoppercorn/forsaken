"""Run a deterministic PICO-8 replay. Only approve copies images into Git."""
import html
import json
import os
from pathlib import Path
import shutil
import struct
import subprocess
import sys
import tempfile
import zlib

HERE = Path(__file__).resolve().parent
REF = HERE / "reference"
OUT = HERE / "out"
PICO = os.environ.get("PICO8", os.path.expanduser("~/Software/pico-8/PICO-8.app/Contents/MacOS/pico8"))


def replay(tmp):
    source = (HERE.parent / "maze.p8").read_text()
    # Insert the driver before any graphics, map or audio sections.
    start = source.index("__lua__") + 7
    end = source.find("\n__", start)
    if end == -1:
        end = len(source)
    cart = tmp / "replay.p8"
    cart.write_text(source[:end] + "\n" + (HERE / "gallery.lua").read_text() + source[end:])
    proc = subprocess.run([PICO, "-home", tmp, "-desktop", tmp, "-screenshot_scale",
                           "1", "-x", cart], cwd=tmp, capture_output=True,
                          text=True, timeout=30)
    if proc.returncode or "replay complete" not in proc.stdout.splitlines():
        sys.exit("Replay failed\n" + proc.stdout + proc.stderr)
    scenes = {}
    for line in proc.stdout.splitlines():
        if line.startswith("scene "):
            _, name, cpu = line.split()
            image = tmp / f"replay_{len(scenes)}.png"
            if name in scenes or not image.exists():
                sys.exit(f"Invalid replay output for {name}")
            scenes[name] = (image, float(cpu))
    if not scenes or len(scenes) != len(list(tmp.glob("replay_*.png"))):
        sys.exit("Unexpected screenshot count")
    return scenes


def pixels(path):
    """Decode the 128x128 RGB PNGs that PICO-8 writes, ignoring metadata."""
    data = path.read_bytes()
    if data[16:29] != struct.pack(">IIBBBBB", 128, 128, 8, 2, 0, 0, 0):
        sys.exit(f"Expected 128x128 RGB screenshot in {path}")
    pos, compressed = 8, bytearray()
    while pos < len(data):
        size = int.from_bytes(data[pos:pos+4], "big")
        if data[pos+4:pos+8] == b"IDAT":
            compressed.extend(data[pos+8:pos+8+size])
        pos += size + 12
    raw = zlib.decompress(compressed)
    if len(raw) != 128 * 385:
        sys.exit(f"Invalid screenshot in {path}")
    result = bytearray()
    prev = bytearray(384)
    for offset in range(0, len(raw), 385):
        mode = raw[offset]
        row = bytearray(raw[offset+1:offset+385])
        for i, value in enumerate(row):
            a = row[i-3] if i >= 3 else 0
            b = prev[i]
            c = prev[i-3] if i >= 3 else 0
            if mode == 4:  # PNG Paeth predictor
                pa, pb, pc = abs(b-c), abs(a-c), abs(a+b-2*c)
                base = a if pa <= pb and pa <= pc else b if pb <= pc else c
            else:
                base = (0, a, b, (a+b)//2)[mode]
            row[i] = (value + base) % 256
        result.extend(row)
        prev = row
    return result


def compare(tmp):
    scenes = replay(tmp)
    missing = {p.stem for p in REF.glob("*.png")} - scenes.keys()
    if missing:
        sys.exit(f"Missing replay scenes: {sorted(missing)}")
    report = ['''<!doctype html><meta charset="utf-8"><title>Maze playtest</title>
<style>body{background:#121421;color:#eee;font:16px system-ui;margin:3vw}
img,canvas{width:min(29vw,384px);image-rendering:pixelated}
section{display:flex;gap:1vw}h2{font-size:18px;margin-top:2em}</style>
<h1>Cathedral of the Last Light</h1><p>Reference · Current · Changed pixels in pink</p>''']
    cpu_file = REF / "cpu.json"
    baseline = json.loads(cpu_file.read_text()) if cpu_file.exists() else {}
    failed = False
    for name, (path, cpu) in scenes.items():
        ref = REF / f"{name}.png"
        current = pixels(path)
        shutil.copyfile(path, OUT / f"{name}.png")
        before = pixels(ref) if ref.exists() else None
        changes = [] if before is None else [
            i//3 for i in range(0, len(current), 3) if current[i:i+3] != before[i:i+3]]
        status = "NEW" if before is None else f"{len(changes)} changed pixels"
        delta = cpu - baseline.get(name, cpu)
        if delta > 0.10:
            status += " CPU REGRESSION"
        if cpu >= 1:
            status += " OVER FRAME BUDGET"
        failed |= bool(changes) or before is None or cpu >= 1 or delta > 0.10
        label = f"{name} · {status} · peak CPU {cpu:.1%} ({delta*100:+.1f} pts)"
        print(label)
        if before is not None:
            shutil.copyfile(ref, OUT / f"{name}-before.png")
        old = f'<img src="{name}-before.png">' if before is not None else '<div>New</div>'
        report.append(f'<h2>{html.escape(label)}</h2><section>{old}<img src="{name}.png">'
                      '<canvas width="128" height="128"></canvas></section>'
                      '<script>{let c=document.querySelector("section:last-of-type canvas").getContext("2d");'
                      'c.fillStyle="#ff3377";'
                      f'for(let p of {changes}) c.fillRect(p%128,p>>7,1,1)}}</script>')
    (OUT / "index.html").write_text("\n".join(report))
    (OUT / "scenes.json").write_text(json.dumps({k: v[1] for k, v in scenes.items()}))
    return failed


if __name__ == "__main__":
    action = sys.argv[1]
    OUT.mkdir(exist_ok=True)
    manifest = OUT / "scenes.json"
    if action == "approve":
        if not manifest.exists() or not sys.argv[2:]:
            sys.exit('Review tests/out/index.html, then make approve SCENES="name ..."')
        names = sys.argv[2:]
        results = json.loads(manifest.read_text())
        if not set(names) <= results.keys():
            sys.exit("Unknown scene")
        REF.mkdir(exist_ok=True)
        cpu_file = REF / "cpu.json"
        baseline = json.loads(cpu_file.read_text()) if cpu_file.exists() else {}
        for name in names:
            baseline[name] = results[name]
            shutil.copyfile(OUT / f"{name}.png", REF / f"{name}.png")
        cpu_file.write_text(json.dumps(baseline, indent=2, sort_keys=True) + "\n")
    else:
        manifest.unlink(missing_ok=True)
        with tempfile.TemporaryDirectory() as folder:
            failed = compare(Path(folder))
        print(OUT / "index.html")
        sys.exit(int(failed and action == "test"))
