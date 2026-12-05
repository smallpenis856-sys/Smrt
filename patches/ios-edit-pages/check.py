#!/usr/bin/env python3
"""Verify the iOS-style Home Screen 'Edit Pages' patch (versionCode >= 660319)."""
import re
import struct
import sys
import zipfile
from pathlib import Path

EXPECTED_CLASSES = [
    "SLEditPagesAddCardView.smali",
    "SLEditPagesApi31.smali",
    "SLEditPagesCardView.smali",
    "SLEditPagesDeleteTask.smali",
    "SLEditPagesDotsLongPress.smali",
    "SLEditPagesEntry.smali",
    "SLEditPagesMinusView.smali",
    "SLEditPagesOverlay$AnimEnd.smali",
    "SLEditPagesOverlay$CardDragTouch.smali",
    "SLEditPagesOverlay$ClickAction.smali",
    "SLEditPagesOverlay$PressScaleTouch.smali",
    "SLEditPagesOverlay$RefreshRun.smali",
    "SLEditPagesOverlay$ScrollRun.smali",
    "SLEditPagesOverlay.smali",
    "SLEditPagesReorderSql.smali",
    "SLEditPagesReorderTask.smali",
    "SLEditPagesRoundOutline.smali",
    "SLEditPagesSpring.smali",
    "SLEditPagesStore$ThumbSaveRun.smali",
    "SLEditPagesStore.smali",
    "SLEditPagesToggleView.smali",
    "SLEditPagesTrigger.smali",
]


def main() -> int:
    if len(sys.argv) < 2:
        print(f"Usage: {sys.argv[0]} <decoded_dir> [apk_path]", file=sys.stderr)
        return 2

    root = Path(sys.argv[1])
    apk_path = Path(sys.argv[2]) if len(sys.argv) >= 3 else None

    # 1. versionCode >= 660319
    yml = (root / "apktool.yml").read_text(encoding="utf-8")
    m = re.search(r"versionCode:\s*['\"]?(\d+)['\"]?", yml)
    assert m, "versionCode missing in apktool.yml"
    vc = int(m.group(1))
    assert vc >= 660320, f"Expected versionCode >= 660320, got {vc}"

    # 2. All 22 SLEditPages* classes present in classes.dex (smali/)
    glass = root / "smali/ginlemon/flower/glass"
    for cls in EXPECTED_CLASSES:
        p = glass / cls
        assert p.is_file() and p.stat().st_size > 0, f"Missing {p}"

    # 3. Core feature markers across new classes
    api31 = (glass / "SLEditPagesApi31.smali").read_text(encoding="utf-8")
    assert "Landroid/graphics/RenderEffect;->createBlurEffect(" in api31
    assert "Landroid/view/View;->setRenderEffect(" in api31
    assert "Landroid/view/WindowInsets;->getInsets(" in api31
    assert "Landroid/content/res/Resources;->getFont(I)" in api31
    assert "0x7f090017" in api31  # inter_medium font

    sql = (glass / "SLEditPagesReorderSql.smali").read_text(encoding="utf-8")
    assert "UPDATE HomeItem SET screen = ? WHERE screen = ? AND configId = ?" in sql
    assert "UPDATE HomeItem SET screen = -(screen + 1000) WHERE screen <= -1000 AND configId = ?" in sql

    store = (glass / "SLEditPagesStore.smali").read_text(encoding="utf-8")
    for sym in (
        "\"sl_edit_pages\"",
        "\"hidden\"",
        "\"min_pages\"",
        "filterAndSyncPages(",
        "visibleCount(",
        "visibleIndexForScreen(",
        "actualScreen(",
        "restoreSavedPageCount(",
        "captureThumb(",
        "remapCachedThumbs(",
        "deleteCachedThumbAndShift(",
        "launchReorder(",
        "launchDelete(",
        "forceRefreshPager(",
        "findF75(",
    ):
        assert sym in store, f"Missing {sym} in SLEditPagesStore"

    # Regression check (660320): captureThumb must not mutate p2/p3 int->float inside try_start_0
    ct_start = store.index(".method public static captureThumb(")
    ct_end = store.index(".end method", ct_start)
    ct_try0 = store[ct_start:store.index(":try_end_0", ct_start)]
    assert "int-to-float p2, p2" not in ct_try0, "captureThumb clobbers p2 (Int->Float) across try/catch!"
    assert "int-to-float p3, p3" not in ct_try0, "captureThumb clobbers p3 (Int->Float) across try/catch!"
    assert "int-to-float v6, p2" in ct_try0 and "int-to-float v7, p3" in ct_try0

    overlay = (glass / "SLEditPagesOverlay.smali").read_text(encoding="utf-8")
    for sym in (
        "open(Lf75;)V",
        "openFromView(Landroid/view/View;)Z",
        "dismissIfShowing(Lf75;)Z",
        "commitAndDismiss(",
        "toggleEntry(",
        "addNewPage(",
        "promptDeleteEntry(",
        "confirmDeleteEntry(",
        "beginDrag(",
        "updateDrag(",
        "endDrag(",
        "0x7f13026b",  # done
        "0x7f13006d",  # add_widget_page
        "0x7f130668",  # remove_widget_page
        "0x7f130669",  # remove_widget_page_message
        "0x7f13065f",  # remove
        "0x1040000",   # @android:string/cancel
    ):
        assert sym in overlay, f"Missing {sym} in SLEditPagesOverlay"

    # 4. Minimal launcher hooks
    w65 = (root / "smali/w65.smali").read_text(encoding="utf-8")
    assert "SLEditPagesStore;->filterAndSyncPages(Lf75;Ljava/util/List;)Ljava/util/List;" in w65

    st1 = (root / "smali/st1.smali").read_text(encoding="utf-8")
    assert "SLEditPagesStore;->visibleCount(Lf75;I)I" in st1
    assert "SLEditPagesStore;->visibleIndexForScreen(Lf75;I)I" in st1

    f75 = (root / "smali/f75.smali").read_text(encoding="utf-8")
    assert "SLEditPagesStore;->restoreSavedPageCount(Lf75;)V" in f75
    assert "SLEditPagesOverlay;->dismissIfShowing(Lf75;)Z" in f75
    assert "SLEditPagesStore;->visibleIndexForScreen(Lf75;I)I" in f75
    assert "SLEditPagesStore;->actualScreen(Lginlemon/flower/panels/superWidgetPanel/WidgetPager;)I" in f75

    pill = (glass / "SLDockSearchPill.smali").read_text(encoding="utf-8")
    assert "Lginlemon/flower/glass/SLEditPagesTrigger;" in pill
    assert "setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V" in pill

    dots = (glass / "SLPillDotsView.smali").read_text(encoding="utf-8")
    assert "Lginlemon/flower/glass/SLEditPagesDotsLongPress;" in dots
    assert "onLongPressFired()V" in dots
    assert "0x1a4" in dots  # 420ms long-press delay
    assert "SLEditPagesOverlay;->openFromView(Landroid/view/View;)Z" in dots

    a25 = (root / "smali_classes2/a25.smali").read_text(encoding="utf-8")
    assert ".field public static final enum J:La25;" in a25
    assert "\"EditPages\"" in a25

    p85 = (root / "smali_classes2/p85.smali").read_text(encoding="utf-8")
    assert "sget-object v9, La25;->J:La25;" in p85
    assert "0x7f080272" in p85  # ic_page

    d75 = (root / "smali_classes2/d75.smali").read_text(encoding="utf-8")
    assert "SLEditPagesOverlay;->open(Lf75;)V" in d75

    # 5. Optional APK-level DEX table & alignment checks
    if apk_path is not None:
        raw = apk_path.read_bytes()
        with zipfile.ZipFile(apk_path) as z:
            arsc = z.getinfo("resources.arsc")
            assert arsc.compress_type == zipfile.ZIP_STORED, "resources.arsc must be STORED"
            for name in sorted(n for n in z.namelist() if n.endswith(".dex")):
                d = z.read(name)
                vals = struct.unpack_from("<IIIIIIIIIIII", d, 56)[0::2]
                assert vals[1] <= 65536 and vals[3] <= 65536 and vals[4] <= 65536, f"{name} overflow"
            for info in z.infolist():
                if info.compress_type == zipfile.ZIP_STORED:
                    off = info.header_offset
                    fn_len, ex_len = struct.unpack_from("<HH", raw, off + 26)
                    data_off = off + 30 + fn_len + ex_len
                    req = 4096 if info.filename.endswith(".so") else 4
                    assert data_off % req == 0, f"Misaligned {info.filename} at {data_off}"

    print(f"OK: {root} passed all iOS Edit Pages assertions (versionCode={vc}).")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
