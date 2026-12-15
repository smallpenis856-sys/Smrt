#!/usr/bin/env python3
"""Copy the weekly-grid replacement smali files into an Apktool decode."""
from pathlib import Path
import shutil
import sys

FILES = (
    "SLAgendaGrid.smali",
    "SLAgendaItem.smali",
    "SLAgendaPanel.smali",
    "SLAgendaPanel$24.smali",
    "SLAgendaPanel$39.smali",
    "SLAgendaStore.smali",
)


def main() -> int:
    if len(sys.argv) != 2:
        print(f"Usage: {Path(sys.argv[0]).name} DECODED_APK_DIR", file=sys.stderr)
        return 2

    decoded = Path(sys.argv[1])
    smali_dir = decoded / "smali_classes4"
    if not smali_dir.is_dir():
        print(f"Missing Apktool classes directory: {smali_dir}", file=sys.stderr)
        return 2

    patch_dir = Path(__file__).resolve().parent
    for name in FILES:
        source = patch_dir / name
        if not source.is_file():
            print(f"Missing patch source: {source}", file=sys.stderr)
            return 2

    for name in FILES:
        shutil.copyfile(patch_dir / name, smali_dir / name)
        print(f"Applied {name}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
