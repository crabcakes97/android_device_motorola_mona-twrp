#!/usr/bin/env python3
"""Stage caller-supplied, matching stock touch modules/firmware locally.
Do not commit the proprietary binary inputs. No device connection or writes.
"""
from pathlib import Path
import argparse
import hashlib
import re
import shutil

base = Path(__file__).resolve().parent
parser = argparse.ArgumentParser()
parser.add_argument("--vendor", type=Path, required=True,
                    help="Locally extracted matching stock vendor filesystem")
parser.add_argument("--vendor-dlkm", type=Path, required=True,
                    help="Locally extracted matching stock vendor_dlkm filesystem")
args = parser.parse_args()
manifest = (base / "BOOST-TOUCH-INPUTS.md").read_text()
files = []
for source, digest in re.findall(r"\| `(vendor(?:_dlkm)?/[^\x60]+)` \| `([a-f0-9]{64})` \|", manifest):
    partition, rel = source.split("/", 1)
    root = args.vendor if partition == "vendor" else args.vendor_dlkm
    item = root / rel
    if not item.is_file() or item.is_symlink():
        raise SystemExit(f"Missing ordinary stock input: {source}")
    if hashlib.sha256(item.read_bytes()).hexdigest() != digest:
        raise SystemExit(f"Unexpected stock hash: {source}")
    target = base / "recovery/root/lib" / ("firmware" if partition == "vendor" else "modules") / item.name
    files.append((item, target))

if len(files) != 12:
    raise SystemExit("Unexpected input manifest or missing hash entries")
for item, target in files:
    target.parent.mkdir(parents=True, exist_ok=True)
    shutil.copyfile(item, target)
print(f"Prepared {len(files)} matching locally supplied stock touch inputs; do not publish those binaries.")
