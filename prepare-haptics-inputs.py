#!/usr/bin/env python3
"""Optional private stock haptics QA staging: no fixed firmware release.
Use a module pair extracted from the target's own stock vendor_boot.
No hardware writes, forced loading, or module signature/version overrides.
"""
import argparse
import hashlib
import re
import shutil
import struct
from pathlib import Path

NAMES = ("leds-qpnp-vibrator-ldo.ko", "qcom-hv-haptics.ko")
ROOT = Path(__file__).resolve().parent
marker = ROOT / "prebuilt/haptics-verified"
parser = argparse.ArgumentParser()
parser.add_argument("--modules", type=Path, required=True,
                    help="Module directory extracted from the target's stock vendor_boot")
parser.add_argument("--kernel-release", help="Optional target release for additional QA validation")
args = parser.parse_args()
marker.unlink(missing_ok=True)
files = []
for name in NAMES:
    part = args.modules / name
    if not part.is_file() or part.is_symlink():
        raise SystemExit(f"Missing ordinary stock module: {name}")
    data = part.read_bytes()
    if len(data) < 64 or data[:6] != b"\x7fELF\x02\x01" or struct.unpack_from("<HH",data,16) != (1,183):
        raise SystemExit(f"Not a little-endian AArch64 relocatable kernel module: {name}")
    match = re.search(rb"vermagic=([^\0 ]+)",data)
    if not match:
        raise SystemExit(f"Missing module build metadata: {name}")
    release = match.group(1).decode("ascii")
    if args.kernel_release and release != args.kernel_release:
        raise SystemExit(f"Optional target release check failed: {name}")
    files.append((part, release, hashlib.sha256(data).hexdigest()))
if len({release for _,release,_ in files}) != 1:
    raise SystemExit("The two inputs are from different builds; provide one stock module set")
destination = ROOT / "recovery/root/lib/modules"
destination.mkdir(parents=True,exist_ok=True)
for part,release,digest in files:
    shutil.copyfile(part,destination/part.name)
marker.parent.mkdir(parents=True,exist_ok=True)
marker.write_text("".join(f"{part.name} {release} {digest}\n" for part,release,digest in files))
print("Prepared locally supplied stock haptics module pair; native kernel checks remain enabled. Keep private.")
