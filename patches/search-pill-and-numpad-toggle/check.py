#!/usr/bin/env python3
"""Verify Home Search Pill refinement & Search Bar numeric keypad toggle on a decoded APK."""
import re
import sys
import xml.etree.ElementTree as ET
from pathlib import Path

ANDROID = "{http://schemas.android.com/apk/res/android}"
APP = "{http://schemas.android.com/apk/res-auto}"


def main() -> int:
    root = Path(sys.argv[1]) if len(sys.argv) > 1 else Path("/tmp/verify5")

    # 1. versionCode >= 660315
    yml = (root / "apktool.yml").read_text(encoding="utf-8")
    m = re.search(r"versionCode:\s*['\"]?(\d+)", yml)
    assert m and int(m.group(1)) >= 660315, f"Unexpected versionCode: {m}"

    # 2. Part 1: Home Search Pill icon & centered layout
    icon_vec = ET.parse(root / "res/drawable/ic_home_pill_search.xml").getroot()
    path_el = icon_vec.find("path")
    assert path_el is not None
    assert path_el.get(ANDROID + "strokeWidth") == "2.1"
    assert "A6.6,6.6" in path_el.get(ANDROID + "pathData", "")

    home = ET.parse(root / "res/layout/home_panel.xml").getroot()
    pill = home.find(".//ginlemon.flower.glass.SLDockSearchPill")
    assert pill is not None
    row = pill.find("LinearLayout")
    assert row is not None
    assert row.get(ANDROID + "gravity") == "center"
    assert row.get(ANDROID + "orientation") == "horizontal"
    assert row.get(ANDROID + "baselineAligned") == "false"
    assert row.get(ANDROID + "paddingStart") == "6.0dip"
    assert row.get(ANDROID + "paddingEnd") == "6.0dip"

    img = row.find("ImageView")
    txt = row.find("TextView")
    assert img is not None and txt is not None
    assert img.get(ANDROID + "layout_width") == "11.0dip"
    assert img.get(ANDROID + "layout_height") == "11.0dip"
    assert img.get(ANDROID + "layout_gravity") == "center_vertical"
    assert img.get(ANDROID + "scaleType") == "fitCenter"
    assert img.get(ANDROID + "src") == "@drawable/ic_home_pill_search"

    assert txt.get(ANDROID + "textSize") == "14.0sp"
    assert txt.get(ANDROID + "includeFontPadding") == "false"
    assert txt.get(ANDROID + "layout_gravity") == "center_vertical"
    assert txt.get(ANDROID + "gravity") == "center"
    assert txt.get(ANDROID + "translationY") is None, "Legacy translationY hack should be removed"
    assert txt.get(ANDROID + "layout_marginStart") == "4.0dip"

    # 3. Part 2: New vector drawables & public.xml IDs
    numpad_vec = ET.parse(root / "res/drawable/ic_search_numpad.xml").getroot()
    assert numpad_vec.tag == "vector" and numpad_vec.find("path") is not None
    kb_vec = ET.parse(root / "res/drawable/ic_search_keyboard_outline.xml").getroot()
    assert kb_vec.tag == "vector" and len(kb_vec.findall("path")) == 2

    pub = (root / "res/values/public.xml").read_text(encoding="utf-8")
    assert 'type="drawable" name="ic_search_numpad" id="0x7f080463"' in pub
    assert 'type="drawable" name="ic_search_keyboard_outline" id="0x7f080464"' in pub
    assert 'type="id" name="active_search_numpad" id="0x7f0a0367"' in pub

    # 4. Part 2: search_panel.xml layout constraints & padding
    sp_xml = ET.parse(root / "res/layout/search_panel.xml").getroot()
    edit = sp_xml.find(".//ginlemon.library.widgets.EditTextBackEvent")
    ghost = sp_xml.find(".//TextView[@" + ANDROID + "id='@id/ghostText']")
    clear = sp_xml.find(".//androidx.appcompat.widget.AppCompatImageView[@" + ANDROID + "id='@id/clear_button']")
    numpad = sp_xml.find(".//ImageButton[@" + ANDROID + "id='@id/active_search_numpad']")
    mic = sp_xml.find(".//ImageButton[@" + ANDROID + "id='@id/active_search_mic']")
    assert all(x is not None for x in (edit, ghost, clear, numpad, mic))
    assert edit.get(ANDROID + "paddingEnd") == "124.0dip"
    assert ghost.get(ANDROID + "paddingEnd") == "124.0dip"
    assert clear.get(APP + "layout_constraintEnd_toStartOf") == "@id/active_search_numpad"
    assert numpad.get(APP + "layout_constraintEnd_toStartOf") == "@id/active_search_mic"
    assert numpad.get(ANDROID + "tag") == "active_search_numpad"
    assert numpad.get(ANDROID + "src") == "@drawable/ic_search_numpad"
    assert mic.get(APP + "layout_constraintEnd_toEndOf") == "@id/searchEditText"

    # 5. Part 2: Adaptive Liquid Glass contrast tinting in SLDrawerSearchLayout
    dsl = (root / "smali/ginlemon/flower/glass/SLDrawerSearchLayout.smali").read_text(encoding="utf-8")
    assert '"active_search_numpad"' in dsl

    # 6. Part 2: SLSearchNumpadToggle logic & SearchPanel wiring
    toggle = (root / "smali/ginlemon/flower/glass/SLSearchNumpadToggle.smali").read_text(encoding="utf-8")
    for needle in (
        "0x3002",
        "0x7f080463",
        "0x7f080464",
        "setRawInputType(I)V",
        "restartInput(Landroid/view/View;)V",
        "showSoftInput(Landroid/view/View;I)Z",
        "setSelection(II)V",
        ".method public reset()V",
    ):
        assert needle in toggle, f"Missing {needle} in SLSearchNumpadToggle.smali"
    assert "setInputType(I)V" not in toggle, "Must use setRawInputType to preserve TextKeyListener"

    sp_smali = (root / "smali/ginlemon/flower/searchPanel/SearchPanel.smali").read_text(encoding="utf-8")
    assert ".field public slNumpadToggle:Lginlemon/flower/glass/SLSearchNumpadToggle;" in sp_smali
    assert '"active_search_numpad"' in sp_smali
    assert "SLSearchNumpadToggle;-><init>(Landroid/widget/EditText;Landroid/widget/ImageView;)V" in sp_smali
    assert "SLSearchNumpadToggle;->reset()V" in sp_smali

    print(f"OK: {root} passed all search-pill & numpad-toggle checks (versionCode={m.group(1)})")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
