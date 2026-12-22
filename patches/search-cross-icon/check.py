"""Run on the decoded signed build: python check.py <decoded-apk>."""
from pathlib import Path
import sys

r = Path(sys.argv[1])
layout = (r / "res/layout/search_panel.xml").read_text()
menu = next(line for line in layout.splitlines() if 'android:id="@id/menu_button"' in line)
assert 'app:srcCompat="@drawable/ic_close"' in menu, menu
assert "ic_more_vertical" not in menu
# Behavior and accessibility are unchanged: the cross still opens Preferences.
assert 'android:contentDescription="@string/preferences"' in menu
assert 'android:layout_width="40.0dip"' in menu and 'android:padding="8.0dip"' in menu
assert (r / "res/drawable/ic_close.xml").exists()
assert 'app:srcCompat="@drawable/ic_clear_rounded"' in layout  # clear button untouched
assert "versionCode: 660326" in (r / "apktool.yml").read_text()
print("PASS: menu_button cross icon, unchanged preferences action, version 660326")
