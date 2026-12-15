"""Verify rebuilt decoded APK for clean-troubleshooting-hotkeys patch."""
from pathlib import Path
import sys

r = Path(sys.argv[1])

yml = (r / "apktool.yml").read_text(encoding="utf-8")
assert "versionCode: 660311" in yml or "versionCode: '660311'" in yml

manifest = (r / "AndroidManifest.xml").read_text(encoding="utf-8")
assert "ginlemon.flower.reportBug.ReportBugActivity" not in manifest
assert "ExportedActivities$LaunchFAQ" not in manifest

shortcuts = (r / "res/xml/shortcuts.xml").read_text(encoding="utf-8")
assert 'shortcutId="faq"' not in shortcuts
assert "LaunchFAQ" not in shortcuts
assert 'shortcutId="SET_SL_DEFAULT"' in shortcuts

strings = (r / "res/values/strings.xml").read_text(encoding="utf-8")
assert '<string name="brick_menu_gestures_description">Double tap, swipes</string>' in strings

ms1 = (r / "smali_classes2/ms1.smali").read_text(encoding="utf-8")
for gone in ('"restartSL"', '"faq"', '"report_bug"', '"community"', '"restoreSL"',
             "0x7f130684", "0x7f1302c6", "0x7f130671", "0x7f1300c8", "0x7f130688",
             "0x7f130366", "Lz4a;->P:"):
    assert gone not in ms1, f"ms1.smali still contains {gone}"
for kept in ('"resetDefaultLauncher"', "0x7f130679", "0x7f13026d", "0x7f13074b",
             "0x7f130295", "0x7f13073d", "0x7f13026e"):
    assert kept in ms1, f"ms1.smali missing {kept}"

xy3 = (r / "smali_classes2/xy3.smali").read_text(encoding="utf-8")
for gone in ("reddit.com/r/smartlauncher", "smartlauncher.net/faq", "0x7f1301f5", "RecoveryActivity"):
    assert gone not in xy3, f"xy3.smali still contains {gone}"
assert "Lnv0;->x0(" in xy3

assert "System;->exit" not in (r / "smali_classes2/j6a.smali").read_text(encoding="utf-8")
assert "Lrl9;->s:" not in (r / "smali_classes2/f5.smali").read_text(encoding="utf-8")

rb = (r / "smali/ginlemon/flower/reportBug/ReportBugActivity.smali").read_text(encoding="utf-8")
assert "team+bugreport@smartlauncher.net" not in rb
assert "android.intent.action.SEND" not in rb

assert "mailto:support@smartlauncher.net" not in (r / "smali_classes2/r8.smali").read_text(encoding="utf-8")

lfaq = (r / "smali_classes2/ginlemon/flower/preferences/activities/ExportedActivities$LaunchFAQ.smali").read_text(encoding="utf-8")
assert "docs.smartlauncher.net" not in lfaq
assert "android.intent.action.VIEW" not in lfaq

l6a = (r / "smali_classes2/l6a.smali").read_text(encoding="utf-8")
for gone in ("0x7f13035e", "0x7f13035d", "0x7f1300f2", "Lgo8;->u1:", "Lgo8;->v1:", "Lgo8;->t1:"):
    assert gone not in l6a, f"l6a.smali still contains {gone}"

nv0 = (r / "smali_classes2/nv0.smali").read_text(encoding="utf-8")
for gone in ("Ldlc;->O:", "Ldlc;->P:", "Ldlc;->Q:"):
    assert gone not in nv0, f"nv0.smali still contains {gone}"

assert "Lnv0;->o0(" not in (r / "smali/ginlemon/flower/HomeScreen.smali").read_text(encoding="utf-8")

en9 = (r / "smali_classes2/en9.smali").read_text(encoding="utf-8")
assert "0x7f130366" not in en9 and "0x7f130325" not in en9

for rel in ("smali_classes2/d6a.smali", "smali_classes2/uo8.smali", "smali_classes2/mf5.smali", "smali_classes2/z18.smali"):
    assert "0x7f130325" not in (r / rel).read_text(encoding="utf-8"), rel

pw0 = (r / "smali_classes2/pw0.smali").read_text(encoding="utf-8")
assert "0x7f130161" not in pw0 and "0x7f130679" in pw0

print("OK: clean-troubleshooting-hotkeys checks passed")
