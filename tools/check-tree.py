# Based on sammyz's Mona tree validation; Android 16 source QA/local stock separation.
from pathlib import Path
import hashlib, json, re
from xml.etree import ElementTree as ET
root = Path(__file__).resolve().parents[1]
manifest = json.loads((root / "prebuilt/boost-touch-inputs.json").read_text())
for rc in (root / "recovery/root").glob("*.rc"):
    text = rc.read_text()
    assert text.count("${") == len(re.findall(r"\$\{[^}\n]+\}", text)), rc
assert (root / "twrp.fstab").read_bytes() == (root / "recovery/root/system/etc/twrp.fstab").read_bytes()
lines = [line.split() for line in (root / "recovery.fstab").read_text().splitlines() if line and not line.startswith("#")]
assert all(len(cols) == 5 for cols in lines)
assert any(cols[1:3] == ["/recovery", "emmc"] for cols in lines)
assert all(cols[2] == "erofs" for cols in lines if "logical" in cols[-1])
for xml in (root / "recovery/root/vendor/etc/vintf/manifest").glob("*.xml"):
    ET.parse(xml)
paths = []
for item in manifest["files"]:
    partition, name = item["path"].split("/", 1)
    path = root / "recovery/root/lib" / ("firmware" if partition == "vendor" else "modules") / Path(name).name
    paths.append((path, item["sha256"]))
if any(path.exists() for path, _ in paths):
    assert all(path.is_file() and not path.is_symlink() and hashlib.sha256(path.read_bytes()).hexdigest() == digest for path,digest in paths), "Incomplete or mismatched private Boost touch inputs"
    print("All 12 verified local stock touch inputs present")
else:
    print("Source QA only: no private Boost binaries staged")
print("Mona tree checks passed")
