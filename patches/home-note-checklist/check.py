"""Verify the home-note-checklist patch against a freshly decoded tree.

Usage:
  python3 check.py            # if run inside a decoded tree (apktool d <apk>)
  python3 check.py <dir>      # explicit decoded root

The patch is a checklist replacement for the Just In note widget
(top-right, 2x2, glass style). It checks:
  - the three new smali classes exist
  - ViewWidgetComposableLayout has the onAttach / isActive hooks
  - the built APK carries a bumped versionCode (660316)
  - the checklist behavior hooks are present (tick/undo/plus/enter/migrate)
"""

import sys
from pathlib import Path

root = Path(sys.argv[1]) if len(sys.argv) > 1 else Path(".")

NEW_CLASSES = [
    "smali_classes4/SLChecklistView.smali",
    "smali_classes4/SLChecklistView$TickView.smali",
    "smali_classes4/SLChecklistView$Act.smali",
]
VWCL = "smali/ginlemon/flower/widgetUtils/compose/ViewWidgetComposableLayout.smali"


def read(rel: str) -> str:
    p = root / rel
    assert p.is_file(), f"missing {rel}"
    return p.read_text()


def main() -> None:
    for rel in NEW_CLASSES:
        body = read(rel)
        assert ".class public" in body, f"{rel} not a public class"

    main_view = read(NEW_CLASSES[0])

    # statics the hook sites call
    for sig in (
        ".method public static onAttach(Landroid/view/ViewGroup;)V",
        ".method public static isActive(Landroid/view/ViewGroup;)Z",
        ".method private bindFromHost(Landroid/view/ViewGroup;)V",
    ):
        assert sig in main_view, f"missing {sig}"

    # behavior required by the task
    for needle, why in (
        ("sl_checklist_v1", "local persistence store"),
        ("note_title", "lossless migration of the old note"),
        ("note_text", "lossless migration of the old note"),
        ("setImeOptions", "Enter key adds an item"),
        ("Add item", "input hint"),
        ("showUndo", "undo pill after tick removal"),
        ("postDelayed", "auto-hide undo (3-4s) + tick animation"),
    ):
        assert needle in main_view, f"missing {why} ({needle})"

    tick = read(NEW_CLASSES[1])
    assert "tickClick" in tick, "tick button not wired to owner"
    act = read(NEW_CLASSES[2])
    assert "onEditorAction" in act, "Enter key handler missing"

    # widget host hooks (classes.dex — classes2 is method-id maxed)
    vwcl = read(VWCL)
    assert vwcl.count("LSLChecklistView;->onAttach") == 2, "onAttach hooks missing"
    assert "LSLChecklistView;->isActive" in vwcl, "compose-skip hook missing"
    assert ".method public final t()V" in vwcl

    # classes2 note files must stay untouched (dex method-id limit 65535)
    nw = read("smali_classes2/ginlemon/flower/widgets/note/NoteWidget.smali")
    assert "SLChecklistView" not in nw, "NoteWidget must not reference new classes"
    go = read("smali_classes2/go.smali")
    assert "SLChecklistView" not in go, "go.smali must not reference new classes"

    yml = root / "apktool.yml"
    if yml.is_file():
        y = yml.read_text()
        assert "versionCode: 660316" in y, "versionCode not bumped to 660316"

    print("check.py: all checks passed")


if __name__ == "__main__":
    main()
