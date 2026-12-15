#!/usr/bin/env python3
"""Verify the Interview Features Mod Settings category & sub-screen patch on an apktool-decoded tree."""
import re
import sys
from pathlib import Path


def extract_method(text: str, header_prefix: str) -> str:
    idx = text.find(header_prefix)
    assert idx != -1, f"Missing method: {header_prefix}"
    end = text.find("\n.end method", idx)
    assert end != -1, f"Unterminated method: {header_prefix}"
    return text[idx:end]


def main() -> int:
    root = Path(sys.argv[1]) if len(sys.argv) > 1 else Path("/tmp/verify2")
    sl_mod = root / "smali_classes4/SLModSettings.smali"
    click_cls = root / "smali_classes4/SLModSettings$InterviewMenuClick.smali"
    apktool_yml = root / "apktool.yml"

    assert sl_mod.is_file(), f"Missing {sl_mod}"
    assert click_cls.is_file(), f"Missing {click_cls}"
    assert apktool_yml.is_file(), f"Missing {apktool_yml}"

    yml = apktool_yml.read_text(encoding="utf-8")
    m = re.search(r"versionCode:\s*['\"]?(\d+)", yml)
    assert m and int(m.group(1)) >= 660312, f"Unexpected versionCode in apktool.yml: {m and m.group(1)}"

    text = sl_mod.read_text(encoding="utf-8")

    # 1. openControlCenter: interview features removed from Smart search & Today panel modules,
    #    separate "Interview Features" category + dedicated menu button added.
    cc = extract_method(
        text,
        ".method public static openControlCenter(Landroid/content/Context;LSLAgendaTheme;LSLAgendaStore;Ljava/lang/Runnable;Ljava/lang/Runnable;Ljava/lang/Runnable;)V",
    )
    moved_titles = [
        '"Interviews & WhatsApp Business"',
        '"10-Min Pre-Interview Alerts"',
        '"WhatsApp Business Dialer"',
        '"Default Country Code"',
        '"WA Message Templates"',
    ]
    for title in moved_titles:
        assert title not in cc, f"Moved feature {title} still inside openControlCenter!"

    moved_listeners = [
        "LSLModSettings$9;",
        "LSLModSettings$10;",
        "LSLModSettings$14;",
        "LSLModSettings$15;",
        "LSLModSettings$17;",
    ]
    for cls in moved_listeners:
        assert cls not in cc, f"Moved listener {cls} still inside openControlCenter!"

    kept_in_cc = [
        '"iOS 26 Liquid Glass clock"',
        '"Toggle switches"',
        '"Launcher animation speed"',
        '"Smart search"',
        "Lginlemon/flower/glass/SLPillSizeSettings;->add",
        '"Today panel modules"',
        '"Day Countdown"',
        '"Namaz / Prayer Times Bar"',
        '"Daily Progress Ring"',
        '"PKR Expenses Micro-Log"',
        '"Namaz Timetable & City"',
        '"Interview Features"',
        "LSLModSettings$InterviewMenuClick;",
    ]
    for item in kept_in_cc:
        assert item in cc, f"Expected {item} inside openControlCenter!"

    # Separate category header + dedicated action button both labeled "Interview Features"
    assert cc.count('"Interview Features"') == 2, (
        f'Expected 2 occurrences of "Interview Features" (section header + menu button) in openControlCenter, '
        f'got {cc.count(chr(34) + "Interview Features" + chr(34))}'
    )

    # Confirm order: Smart search -> Today panel modules -> Interview Features -> Active Core Patches
    positions = [
        cc.index('"Smart search"'),
        cc.index('"Today panel modules"'),
        cc.index('"Interview Features"'),
        cc.index("Active Core Patches"),
    ]
    assert positions == sorted(positions), f"Section ordering broken: {positions}"

    # 2. openInterviewFeatures: dedicated full-screen dialog containing all 5 moved features
    iv = extract_method(
        text,
        ".method public static openInterviewFeatures(Landroid/content/Context;LSLAgendaTheme;LSLAgendaStore;Ljava/lang/Runnable;)V",
    )
    expected_in_iv = [
        '"Interview Features"',
        '"Back"',
        "LSLModSettings$BackArrowView;",
        "LSLModSettings$1;",
        '"Interviews & alerts"',
        '"Interviews & WhatsApp Business"',
        "LSLAgendaStore;->isShowInterviews()Z",
        "LSLModSettings$14;-><init>(LSLAgendaStore;Ljava/lang/Runnable;)V",
        '"10-Min Pre-Interview Alerts"',
        "LSLAgendaStore;->isInterviewAlertsEnabled()Z",
        "LSLModSettings$15;-><init>(LSLAgendaStore;Landroid/content/Context;Ljava/lang/Runnable;)V",
        '"WhatsApp Business & dialer"',
        '"WhatsApp Business Dialer"',
        "LSLAgendaStore;->isSearchWaDialerEnabled()Z",
        "LSLModSettings$9;-><init>(LSLAgendaStore;Ljava/lang/Runnable;)V",
        '"Default Country Code"',
        "LSLAgendaStore;->getDefaultCountryCode()Ljava/lang/String;",
        "LSLModSettings$10;-><init>(Landroid/content/Context;LSLAgendaTheme;LSLAgendaStore;Landroid/widget/TextView;Ljava/lang/Runnable;)V",
        '"WA Message Templates"',
        "LSLModSettings$17;-><init>(Landroid/content/Context;LSLAgendaTheme;LSLAgendaStore;Ljava/lang/Runnable;)V",
        "Landroid/app/Dialog;->show()V",
    ]
    for item in expected_in_iv:
        assert item in iv, f"Expected {item} inside openInterviewFeatures!"

    # 3. Click listener delegates cleanly to openInterviewFeatures
    click_text = click_cls.read_text(encoding="utf-8")
    assert "implements Landroid/view/View$OnClickListener;" in click_text
    assert (
        "LSLModSettings;->openInterviewFeatures(Landroid/content/Context;LSLAgendaTheme;LSLAgendaStore;Ljava/lang/Runnable;)V"
        in click_text
    )

    # 4. Existing SharedPreferences backup names untouched
    backup = (root / "smali_classes4/SLModBackupRestore.smali").read_text(encoding="utf-8")
    for pref in ("sl_mod_settings", "sl_pill_settings", "sl_agenda_panel_v1", "sl_agenda_prefs_v1"):
        assert f'"{pref}"' in backup, f"Backup pref {pref} missing!"

    print(f"OK: {root} passed all Interview Features Mod Settings assertions (versionCode={m.group(1)}).")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
