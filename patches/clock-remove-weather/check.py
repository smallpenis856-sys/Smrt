#!/usr/bin/env python3
"""Verify that the Tall Glass Home Screen clock widget weather readout is permanently removed (660325+)."""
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
    apktool_yml = (root / "apktool.yml").read_text(encoding="utf-8")
    vm = re.search(r"^\s*versionCode:\s*'?(\d+)'?\s*$", apktool_yml, re.M)
    assert vm and int(vm.group(1)) >= 660325, f"Expected versionCode >= 660325, got {vm.group(1) if vm else None}"

    view = (root / "smali_classes4/SLGlassClockView.smali").read_text(encoding="utf-8")
    hook = (root / "smali_classes4/SLGlassClockHook.smali").read_text(encoding="utf-8")

    # 1. Static default locked false (date still enabled by default)
    assert ".field private static volatile sShowWeather:Z = false" in view, "sShowWeather default must be false"
    assert ".field private static volatile sShowDate:Z = true" in view, "sShowDate default must remain true"

    # 2. isShowWeather unconditionally returns false
    is_w = extract_method(view, ".method public static isShowWeather(Landroid/content/Context;)Z")
    assert "->sShowWeather" not in is_w and "initPrefs" not in is_w, "isShowWeather must not read pref/field"
    assert "const/4 v0, 0x0" in is_w or "const/4 p0, 0x0" in is_w, "isShowWeather must return 0"

    # 3. setShowWeather forces false even if caller passes true
    set_w = extract_method(view, ".method public static setShowWeather(Landroid/content/Context;Z)V")
    assert "sput-boolean p1, LSLGlassClockView;->sShowWeather:Z" not in set_w, "setShowWeather must ignore p1"
    assert "sput-boolean v0, LSLGlassClockView;->sShowWeather:Z" in set_w, "setShowWeather must force false"
    assert "putBool(Landroid/content/Context;Ljava/lang/String;Z)V" in set_w, "setShowWeather must persist false"

    # 4. reloadPrefs ignores persisted glass_clock_show_weather=true and locks sShowWeather = false
    reload_m = extract_method(view, ".method public static reloadPrefs(Landroid/content/Context;)V")
    assert '"glass_clock_show_weather"' not in reload_m, "reloadPrefs must not read glass_clock_show_weather"
    assert "sput-boolean v0, LSLGlassClockView;->sShowWeather:Z" in reload_m, "reloadPrefs must lock sShowWeather = false"
    assert re.search(
        r"const/4 v0, 0x0\s+sput-boolean v0, LSLGlassClockView;->sShowWeather:Z", reload_m
    ), "reloadPrefs must write 0 to sShowWeather"
    assert '"glass_clock_show_date"' in reload_m, "reloadPrefs must keep glass_clock_show_date"

    # 5. drawWeatherBlock is stubbed to a no-op and never invoked anywhere
    draw_w = extract_method(view, ".method private drawWeatherBlock(Landroid/graphics/Canvas;II)V")
    draw_w_ops = [
        ln.strip()
        for ln in draw_w.splitlines()[1:-1]
        if ln.strip() and not ln.strip().startswith(".")
    ]
    assert draw_w_ops == ["return-void"], f"drawWeatherBlock must be return-void, got {draw_w_ops}"
    assert "->drawWeatherBlock(" not in view, "drawWeatherBlock must never be invoked"

    # 6. updateWeather clears weather state unconditionally
    upd_w = extract_method(view, ".method public updateWeather(ZLjava/lang/String;Ljava/lang/String;)V")
    assert "trim()" not in upd_w and "length()" not in upd_w, "updateWeather must not accept incoming weather strings"
    assert "iput-boolean v0, p0, LSLGlassClockView;->hasRealWeather:Z" in upd_w, "updateWeather must clear hasRealWeather"

    # 7. Layout never reserves 50dp bottom weather strip and ClockThemes.prepare receives (false, "", "")
    assert "0x42480000" not in view, "50.0f weather bottom reservation should be removed"
    assert re.search(
        r'const/4 v6, 0x0\s+const-string v7, ""\s+const-string v8, ""\s+'
        r'invoke-virtual/range \{v0 \.\. v8\}, LClockThemes;->prepare\(',
        view,
    ), "ClockThemes.prepare must receive showWeather=false and empty strings"

    # 8. onDraw never reads sShowWeather or hasRealWeather
    on_draw = extract_method(view, ".method protected onDraw(Landroid/graphics/Canvas;)V")
    assert "hasRealWeather" not in on_draw, "onDraw must not check hasRealWeather"

    # 9. refreshNow does not pull weather
    refresh_m = extract_method(view, ".method public refreshNow()V")
    assert "pullWeatherIfAttached" not in refresh_m, "refreshNow must not call pullWeatherIfAttached"

    # 10. SLGlassClockHook skips reflective weather extraction & Context.getString(drawableId)
    on_sync = extract_method(hook, ".method public static onSync(Landroid/view/ViewGroup;)V")
    assert "pullWeatherInto" not in on_sync, "onSync must not call pullWeatherInto"
    assert "refreshNow()V" in on_sync, "onSync must keep refreshNow()"

    for sig in (
        ".method public static pullWeatherIfAttached(LSLGlassClockView;)V",
        ".method private static pullWeatherInto(Landroid/view/ViewGroup;LSLGlassClockView;)V",
    ):
        body = extract_method(hook, sig)
        ops = [
            ln.strip()
            for ln in body.splitlines()[1:-1]
            if ln.strip() and not ln.strip().startswith(".")
        ]
        assert ops == ["return-void"], f"{sig} must be return-void, got {ops}"
    assert "->updateWeather(" not in hook, "SLGlassClockHook must not invoke updateWeather"
    assert "->getString(I)" not in hook, "SLGlassClockHook must not resolve weather drawable IDs via getString"

    # 11. Constructor initializes cachedShowWeather to false (v2 = 0)
    assert "iput-boolean v2, p0, LSLGlassClockView;->cachedShowWeather:Z" in view, "cachedShowWeather init must be false"

    print("clock-remove-weather: OK")


if __name__ == "__main__":
    if len(sys.argv) != 2:
        raise SystemExit(f"Usage: {sys.argv[0]} <decoded-apk-dir>")
    main(Path(sys.argv[1]))
