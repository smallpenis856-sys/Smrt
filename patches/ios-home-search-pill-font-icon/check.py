#!/usr/bin/env python3
"""Verify iOS-matched Home Search Pill font & magnifying glass (versionCode >= 660316).

Confirms:
1. versionCode bumped to >= 660316.
2. res/font/inter_medium.ttf present (valid TrueType font, Inter Medium 500) and
   registered as 0x7f090017 in res/values/public.xml.
3. res/drawable/ic_home_pill_search.xml matches the 2-path iOS SF Symbols
   `magnifyingglass` geometry (circle r=7.05 stroke 2.75, stubby round handle
   stroke 3.0).
4. res/layout/home_panel.xml applies @font/inter_medium (both android: and app:),
   13.0sp, -0.01 letterSpacing, 10.5dip icon, 3.5dip gap, vertical centering —
   without altering SLDockSearchPill container/background.
5. SLDockSearchPill Liquid Glass background (q33) and prior Search Bar numpad
   toggle (660315) remain intact.
"""
import hashlib
import re
import struct
import sys
import xml.etree.ElementTree as ET
from pathlib import Path

ANDROID = "{http://schemas.android.com/apk/res/android}"
APP = "{http://schemas.android.com/apk/res-auto}"
EXPECTED_FONT_SHA256 = "ec2687752ce1665c96529826f8b7ec131aedaf7dc683c02945eb01e70ad168f2"


def main() -> int:
    root = Path(sys.argv[1]) if len(sys.argv) > 1 else Path("/tmp/verify6")

    # 1. versionCode >= 660316
    yml = (root / "apktool.yml").read_text(encoding="utf-8")
    m = re.search(r"versionCode:\s*['\"]?(\d+)", yml)
    assert m and int(m.group(1)) >= 660316, f"Unexpected versionCode: {m}"

    # 2. Bundled Inter Medium font & public.xml entry
    font_path = root / "res/font/inter_medium.ttf"
    assert font_path.is_file(), "Missing res/font/inter_medium.ttf"
    font_bytes = font_path.read_bytes()
    assert font_bytes[:4] == b"\x00\x01\x00\x00", "Not a TrueType (sfnt 1.0) font"
    assert len(font_bytes) == 66692, f"Unexpected font size: {len(font_bytes)}"
    sha = hashlib.sha256(font_bytes).hexdigest()
    assert sha == EXPECTED_FONT_SHA256, f"Unexpected font SHA-256: {sha}"

    # Verify OS/2 usWeightClass == 500 directly from sfnt table directory (no external deps)
    num_tables = struct.unpack_from(">H", font_bytes, 4)[0]
    os2_off = None
    for i in range(num_tables):
        tag, _, off, _ = struct.unpack_from(">4sIII", font_bytes, 12 + i * 16)
        if tag == b"OS/2":
            os2_off = off
            break
    assert os2_off is not None, "Missing OS/2 table in inter_medium.ttf"
    weight_class = struct.unpack_from(">H", font_bytes, os2_off + 4)[0]
    assert weight_class == 500, f"Expected usWeightClass 500, got {weight_class}"

    pub = (root / "res/values/public.xml").read_text(encoding="utf-8")
    assert 'type="font" name="inter_medium" id="0x7f090017"' in pub

    # 3. iOS SF Symbols magnifyingglass vector geometry
    vec = ET.parse(root / "res/drawable/ic_home_pill_search.xml").getroot()
    assert vec.get(ANDROID + "viewportWidth") == "24.0"
    assert vec.get(ANDROID + "viewportHeight") == "24.0"
    paths = vec.findall("path")
    assert len(paths) == 2, f"Expected 2 paths (lens + handle), got {len(paths)}"
    lens, handle = paths
    assert lens.get(ANDROID + "pathData") == "M16.8,9.75 A7.05,7.05 0,1 1,2.7 9.75 A7.05,7.05 0,1 1,16.8 9.75 Z"
    assert lens.get(ANDROID + "strokeWidth") == "2.75"
    assert handle.get(ANDROID + "pathData") == "M15.25,15.25 L21.15,21.15"
    assert handle.get(ANDROID + "strokeWidth") == "3.0"
    assert handle.get(ANDROID + "strokeLineCap") == "round"

    # 4. home_panel.xml Home Search Pill typography & icon (background untouched)
    home = ET.parse(root / "res/layout/home_panel.xml").getroot()
    pill = home.find(".//ginlemon.flower.glass.SLDockSearchPill")
    assert pill is not None
    assert pill.get(ANDROID + "tag") == "home_dock_pill"
    assert pill.get(ANDROID + "layout_width") == "80.0dip"
    assert pill.get(ANDROID + "layout_height") == "32.0dip"
    assert pill.get(ANDROID + "background") is None, "Pill background must remain managed by SLDockSearchPill/q33"

    row = pill.find("LinearLayout")
    assert row is not None
    assert row.get(ANDROID + "background") is None, "Inner row must not override pill background"
    assert row.get(ANDROID + "gravity") == "center"
    assert row.get(ANDROID + "orientation") == "horizontal"
    assert row.get(ANDROID + "baselineAligned") == "false"
    assert row.get(ANDROID + "paddingStart") == "6.0dip"
    assert row.get(ANDROID + "paddingEnd") == "6.0dip"

    img = row.find("ImageView")
    txt = row.find("TextView")
    assert img is not None and txt is not None
    assert img.get(ANDROID + "layout_width") == "10.5dip"
    assert img.get(ANDROID + "layout_height") == "10.5dip"
    assert img.get(ANDROID + "layout_gravity") == "center_vertical"
    assert img.get(ANDROID + "scaleType") == "fitCenter"
    assert img.get(ANDROID + "src") == "@drawable/ic_home_pill_search"
    assert img.get(ANDROID + "tint") == "#fff5f1ed"

    assert txt.get(ANDROID + "textSize") == "13.0sp"
    assert txt.get(ANDROID + "textColor") == "#fff5f1ed"
    assert txt.get(ANDROID + "fontFamily") == "@font/inter_medium"
    assert txt.get(APP + "fontFamily") == "@font/inter_medium"
    assert txt.get(ANDROID + "letterSpacing") == "-0.01"
    assert txt.get(ANDROID + "includeFontPadding") == "false"
    assert txt.get(ANDROID + "layout_gravity") == "center_vertical"
    assert txt.get(ANDROID + "gravity") == "center"
    assert txt.get(ANDROID + "layout_marginStart") == "3.5dip"
    assert txt.get(ANDROID + "translationY") is None

    # 5. SLDockSearchPill Liquid Glass background (q33) untouched
    pill_smali = (root / "smali/ginlemon/flower/glass/SLDockSearchPill.smali").read_text(encoding="utf-8")
    assert "dockSurface:Lq33;" in pill_smali
    assert "new-instance v1, Lq33;" in pill_smali

    # 6. Prior Search Bar numpad toggle (660315) & all-apps-search invariants intact
    assert 'type="drawable" name="ic_search_numpad" id="0x7f080463"' in pub
    assert 'type="drawable" name="ic_search_keyboard_outline" id="0x7f080464"' in pub
    assert 'type="id" name="active_search_numpad" id="0x7f0a0367"' in pub
    toggle = (root / "smali/ginlemon/flower/glass/SLSearchNumpadToggle.smali").read_text(encoding="utf-8")
    assert "setRawInputType(I)V" in toggle and "0x3002" in toggle
    n90 = (root / "smali/n90.smali").read_text(encoding="utf-8")
    assert "Lgo8;->F:Lbo8;" in n90

    print(f"OK: {root} passed all iOS Home Search Pill font & icon checks (versionCode={m.group(1)})")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
