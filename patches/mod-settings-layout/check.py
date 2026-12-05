#!/usr/bin/env python3
"""Verify that the Layout section (All Apps / Home Apps) moved from Launcher Settings into Mod Settings (660326+)."""
from __future__ import annotations

import re
import sys
from pathlib import Path


def extract_method(text: str, signature: str) -> str:
    pat = re.compile(re.escape(signature) + r"\n.*?^\.end method$", re.M | re.S)
    m = pat.search(text)
    assert m, f"Missing method: {signature}"
    return m.group(0)


def main(root: Path) -> None:
    yml = (root / "apktool.yml").read_text(encoding="utf-8")
    vm = re.search(r"^\s*versionCode:\s*'?(\d+)'?\s*$", yml, re.M)
    assert vm and int(vm.group(1)) >= 660326, f"Expected versionCode >= 660326, got {vm.group(1) if vm else None}"

    # 1. Removed from top-level Launcher Settings (PrefMenuActivity), while Mod Settings entry stays
    pm = (root / "smali/ginlemon/flower/preferences/prefMenu/PrefMenuActivity.smali").read_text(encoding="utf-8")
    assert "SLHomeLayoutSettings;->injectLayoutSection" not in pm, "PrefMenuActivity still injects Layout section"
    assert "SLHomeLayoutSettings;->handleAction" not in pm, "PrefMenuActivity still hooks SLHomeLayoutSettings.handleAction"
    assert "LSLModSettings;->injectNativeMenuItem(Ljava/util/ArrayList;)V" in pm, "PrefMenuActivity lost Mod Settings item"
    assert "LSLModSettings;->handlePrefMenuAction(Landroid/app/Activity;Ljava/lang/String;)Z" in pm, "PrefMenuActivity lost Mod Settings action"

    # 2. Added inside SLModSettings.openControlCenter between Toggle switches and Launcher animation speed
    mod_set = (root / "smali_classes4/SLModSettings.smali").read_text(encoding="utf-8")
    cc = extract_method(
        mod_set,
        ".method public static openControlCenter(Landroid/content/Context;LSLAgendaTheme;LSLAgendaStore;Ljava/lang/Runnable;Ljava/lang/Runnable;Ljava/lang/Runnable;)V",
    )
    assert '"Layout"' in cc, "openControlCenter missing Layout section header"
    assert (
        "LSLModLayoutSection;->add(Landroid/widget/LinearLayout;Landroid/content/Context;LSLAgendaTheme;III)V" in cc
    ), "openControlCenter missing SLModLayoutSection.add call"
    order = [
        cc.index('"Toggle switches"'),
        cc.index('"Layout"'),
        cc.index("LSLModLayoutSection;->add("),
        cc.index('"Launcher animation speed"'),
        cc.index('"Smart search"'),
        cc.index('"Today panel modules"'),
        cc.index('"Interview Features"'),
        cc.index("Active Core Patches"),
    ]
    assert order == sorted(order), f"Mod Settings section ordering broken: {order}"

    # 3. SLModLayoutSection and SLModLayoutSection$Click exist with expected rows, radio icons & click handling
    sec_path = root / "smali_classes4/SLModLayoutSection.smali"
    clk_path = root / "smali_classes4/SLModLayoutSection$Click.smali"
    assert sec_path.is_file(), "Missing SLModLayoutSection.smali"
    assert clk_path.is_file(), "Missing SLModLayoutSection$Click.smali"

    sec = sec_path.read_text(encoding="utf-8")
    for token in (
        '"All Apps"',
        '"Home Apps"',
        '"sl_layout_all_apps"',
        '"sl_layout_home_apps"',
        "0x7f080111",
        "0x7f080113",
        "Lginlemon/flower/glass/SLHomeLayoutManager;->isHomeApps(Landroid/content/Context;)Z",
        "Landroid/graphics/PorterDuff$Mode;->SRC_IN:Landroid/graphics/PorterDuff$Mode;",
        "LSLModLayoutSection$Click;",
    ):
        assert token in sec, f"SLModLayoutSection missing {token}"

    clk = clk_path.read_text(encoding="utf-8")
    assert ".implements Landroid/view/View$OnClickListener;" in clk
    assert "Lginlemon/flower/glass/SLHomeLayoutSettings;->selectMode(Landroid/content/Context;I)V" in clk
    assert (
        "LSLModLayoutSection;->updateSelection(Landroid/content/Context;LSLAgendaTheme;[Landroid/widget/ImageView;[Landroid/widget/TextView;II)V"
        in clk
    )

    # 4. SLHomeLayoutSettings.selectMode switches/reconciles mode and displays Toast
    hls = (root / "smali/ginlemon/flower/glass/SLHomeLayoutSettings.smali").read_text(encoding="utf-8")
    sel = extract_method(hls, ".method public static selectMode(Landroid/content/Context;I)V")
    for token in (
        '"Layout: All Apps"',
        '"Layout: Home Apps"',
        "Lginlemon/flower/glass/SLHomeLayoutManager;->getMode(Landroid/content/Context;)I",
        "Lginlemon/flower/glass/SLHomeLayoutManager;->setMode(Landroid/content/Context;I)V",
        "Lginlemon/flower/glass/SLHomeLayoutManager;->requestSync(Landroid/content/Context;)V",
        "Lginlemon/flower/glass/SLHomeLayoutManager;->forceSyncOrReconcile(Landroid/content/Context;)V",
        "Landroid/widget/Toast;->makeText(",
    ):
        assert token in sel, f"SLHomeLayoutSettings.selectMode missing {token}"

    print("mod-settings-layout: OK")


if __name__ == "__main__":
    if len(sys.argv) != 2:
        raise SystemExit(f"Usage: {sys.argv[0]} <decoded-apk-dir>")
    main(Path(sys.argv[1]))
