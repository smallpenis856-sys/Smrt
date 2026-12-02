#!/usr/bin/env python3
from pathlib import Path
import sys

root = Path(sys.argv[1])
source = (root / "smali_classes2/ms1.smali").read_text()
branch = source.split(":pswitch_2", 1)[1].split(":pswitch_3", 1)[0]

assert '"restartSL"' not in branch
assert "0x7f130683" not in branch and "0x7f130684" not in branch
assert "new-array v0, v8, [Lkea;" in branch
assert "aput-object v24, v0, v20" in branch
assert "aput-object v24, v0, v8" not in branch
for key in ("resetDefaultLauncher", "help", "faq", "report_bug", "community", "fixes", "restoreSL"):
    assert f'"{key}"' in branch, key
assert "versionCode: 660316" in (root / "apktool.yml").read_text()

print("PASS: Restart Smart Launcher removed; other Troubleshooting entries retained (660316)")
