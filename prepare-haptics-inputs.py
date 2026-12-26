#!/usr/bin/env python3
"""Private stock haptics QA staging. No hardware writes or forced loading."""
import argparse
import hashlib
from pathlib import Path
import shutil

KERNEL_RELEASE = "6.6.87-android15-8-maybe-dirty-4k"
DIGESTS = {
    "leds-qpnp-vibrator-ldo.ko": "39558cff90490f57d5087892750cb74819058fae644a8dc71b1f0fbdec3f64b8",
    "qcom-hv-haptics.ko": "0c267495862034d0c7d8833a695d5833b2548d7e3735243eb33d07f829cc2fa7",
}
ROOT = Path(__file__).resolve().parent
marker = ROOT / "prebuilt/haptics-verified"
parser = argparse.ArgumentParser()
parser.add_argument("--modules", type=Path, required=True, help="Private extracted stock modules")
parser.add_argument("--kernel-release", required=True, help="Target stock kernel's independently verified release")
args = parser.parse_args()
# Clear stale marker before any validation; do not mark an incomplete staging.
marker.unlink(missing_ok=True)
if args.kernel_release != KERNEL_RELEASE:
    raise SystemExit("Stock haptics module ABI differs from target kernel; no staging")
files = []
for name, expected in DIGESTS.items():
    part = args.modules / name
    if not part.is_file() or part.is_symlink():
        raise SystemExit(f"Missing stock module: {name}")
    data = part.read_bytes()
    if hashlib.sha256(data).hexdigest() != expected:
        raise SystemExit(f"Stock module checksum mismatch: {name}")
    if b"vermagic=" + KERNEL_RELEASE.encode() + b" " not in data:
        raise SystemExit(f"Module ABI mismatch: {name}")
    files.append(part)
destination = ROOT / "recovery/root/lib/modules"
destination.mkdir(parents=True, exist_ok=True)
for part in files:
    shutil.copyfile(part, destination / part.name)
marker.parent.mkdir(parents=True, exist_ok=True)
marker.write_text(KERNEL_RELEASE + "\n")
print("Prepared two verified stock haptics modules for matching-stock QA; keep private.")
