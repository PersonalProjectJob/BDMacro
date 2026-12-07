"""Package the BDMacro sources into the layout used by the JX3 client."""

import argparse
from pathlib import Path
import subprocess
import sys
from zipfile import ZIP_DEFLATED, ZipFile, ZipInfo


ROOT = Path(__file__).resolve().parents[1]
RELEASE = ROOT / "releases" / "xMacro-v80-HCNC-0.9.7-addon.zip"


def pack(output):
    subprocess.run([sys.executable, str(ROOT / "tools/build_native.py"), "--check"], check=True)
    addon = Path("interface/xMacro")
    entries = {Path("Launch-xMacro.bat"): ROOT / "Launch-xMacro.bat"}
    for name in ("info.ini", "Runtime.lua", "manifest.json", "xMacro.ini", "start_xmacro.bat"):
        entries[addon / name] = ROOT / name
    for directory, pattern in (("Native", "XM*.lua"), ("Schools", "*.lua"), ("api", "cloud_rotations.*")):
        for source in (ROOT / directory).rglob(pattern):
            entries[addon / source.relative_to(ROOT)] = source
    for name in ("Sync-GitHub.ps1", "verify_macro.py"):
        entries[addon / "Tools" / name] = ROOT / "tools" / name

    output.parent.mkdir(parents=True, exist_ok=True)
    with ZipFile(output, "w", compression=ZIP_DEFLATED) as archive:
        for name, source in sorted(entries.items()):
            data = source.read_bytes().replace(b"\r\n", b"\n")
            if name.suffix == ".bat" or name.name == "info.ini":
                data = data.replace(b"\n", b"\r\n")
            archive.writestr(ZipInfo(name.as_posix()), data, compress_type=ZIP_DEFLATED)
    print(f"Packaged {len(entries)} files in {output}")


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--output", type=Path, default=RELEASE)
    pack(parser.parse_args().output)
