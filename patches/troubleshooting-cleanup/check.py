#!/usr/bin/env python3
from pathlib import Path
import sys

root = Path(sys.argv[1])
expected_version = sys.argv[2] if len(sys.argv) > 2 else "660320"
source = (root / "smali_classes2/ms1.smali").read_text()
items = source.split("    :pswitch_2\n", 1)[1].split("    :pswitch_3\n", 1)[0]

assert '"resetDefaultLauncher"' in items
for key in ("restartSL", "help", "faq", "report_bug", "community", "fixes", "restoreSL"):
    assert f'"{key}"' not in items, key

# Startup-safe build: all non-UI handlers match the original folders APK.
restart = (root / "smali_classes2/j6a.smali").read_text()
assert "Ljava/lang/System;->exit(I)V" in restart
urls = (root / "smali_classes2/xy3.smali").read_text()
assert "https://www.reddit.com/r/smartlauncher" in urls
assert "https://www.smartlauncher.net/faq/" in urls and "Lcs2;" in urls
report = (root / "smali_classes2/f5.smali").read_text()
assert "Lrl9;->s:Lcm" in report and "Lph0;->O" in report
assert 'android:name="ginlemon.flower.reportBug.ReportBugActivity"' in (root / "AndroidManifest.xml").read_text()
graph = (root / "smali/rl9.smali").read_text()
assert "Lrl9;->s:Lcm" in graph and "ReportBugActivity" in graph
assert f"versionCode: {expected_version}" in (root / "apktool.yml").read_text()

print(f"PASS: Troubleshooting UI cleanup only; startup/non-UI code retained ({expected_version})")
