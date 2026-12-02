#!/usr/bin/env python3
from pathlib import Path
import sys

root = Path(sys.argv[1])
expected_version = sys.argv[2] if len(sys.argv) > 2 else "660319"

def section(path, start, end):
    return path.read_text().split(start, 1)[1].split(end, 1)[0]

items = section(root / "smali_classes2/ms1.smali", "    :pswitch_2\n", "    :pswitch_3\n")
assert '"resetDefaultLauncher"' in items
for key in ("restartSL", "help", "faq", "report_bug", "community", "fixes", "restoreSL"):
    assert f'"{key}"' not in items, key

restart = section(root / "smali_classes2/j6a.smali", "    :pswitch_e\n", "    :pswitch_f\n")
assert "Ljava/lang/System;->exit(I)V" not in restart
assert "check-cast p1, Landroid/content/Context;" not in restart

actions = root / "smali_classes2/xy3.smali"
for current, following in (("0", "1"), ("1", "2"), ("2", "3")):
    body = section(actions, f"    :pswitch_{current}\n", f"    :pswitch_{following}\n")
    assert "return-object v10" in body
    assert "Intent" not in body and "Lcs2;" not in body

report = (root / "smali_classes2/f5.smali").read_text()
report = report.split("    packed-switch v0, :pswitch_data_0\n", 1)[1].split("    :pswitch_0\n", 1)[0]
assert "Lrl9;->s:Lcm" not in report and "Lph0;->O" not in report
assert 'android:name="ginlemon.flower.reportBug.ReportBugActivity"' in (root / "AndroidManifest.xml").read_text()
graph = (root / "smali/rl9.smali").read_text()
assert "Lrl9;->s:Lcm" in graph and "ReportBugActivity" in graph
assert f"versionCode: {expected_version}" in (root / "apktool.yml").read_text()

print(f"PASS: five Troubleshooting actions, empty headers and their specific backends removed ({expected_version})")
