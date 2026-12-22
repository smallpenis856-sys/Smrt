"""Run on the decoded signed build: python check.py <decoded-apk>."""
from pathlib import Path
import sys

r = Path(sys.argv[1])
layout = (r / "res/layout/search_panel.xml").read_text()
menu = next(line for line in layout.splitlines() if 'android:id="@id/menu_button"' in line)
assert 'app:srcCompat="@drawable/ic_close"' in menu, menu
assert 'android:background="@drawable/search_cross_button_bg"' in menu
# Same button, same action as before: only the bordered circle background is new.
assert 'android:contentDescription="@string/preferences"' in menu
assert 'android:layout_width="40.0dip"' in menu and 'android:padding="8.0dip"' in menu
bg = (r / "res/drawable/search_cross_button_bg.xml").read_text()
assert 'android:shape="oval"' in bg and "<stroke" in bg and "<solid" in bg, bg
assert 'app:srcCompat="@drawable/ic_clear_rounded"' in layout  # clear button untouched
assert "versionCode: 660327" in (r / "apktool.yml").read_text()
print("PASS: bordered circle background on cross button, unchanged action, version 660327")
