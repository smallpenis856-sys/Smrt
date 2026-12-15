#!/usr/bin/env python3
"""Verify Liquid Glass-only Global Appearance & Liquid Glass Clock cleanup on a decoded APK."""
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
    root = Path(sys.argv[1]) if len(sys.argv) > 1 else Path("/tmp/verify4")

    # 1. versionCode >= 660314
    yml = (root / "apktool.yml").read_text(encoding="utf-8")
    m = re.search(r"versionCode:\s*['\"]?(\d+)", yml)
    assert m and int(m.group(1)) >= 660314, f"Unexpected versionCode: {m}"

    # 2. Part A: Lzb6 enum has ONLY H (LIQUID_GLASS / "liquid_glass")
    zb6 = (root / "smali/zb6.smali").read_text(encoding="utf-8")
    assert ".field public static final enum H:Lzb6;" in zb6
    for removed in ("D", "E", "F", "G"):
        assert f".field public static final enum {removed}:Lzb6;" not in zb6, f"Enum {removed} still exists"
    assert '"LIQUID_GLASS"' in zb6 and '"liquid_glass"' in zb6
    for old_lit in ('"ACRYLIC"', '"MATERIAL"', '"FROSTED_GLASS"', '"OPAQUE_GLASS"',
                    '"acrylic"', '"blur_transparent"', '"blur_standard"'):
        assert old_lit not in zb6, f"Stale enum literal {old_lit} in zb6.smali"
    assert "filled-new-array {v0}, [Lzb6;" in zb6

    # 3. Default launcherTheme preference is "liquid_glass"
    go8 = (root / "smali/go8.smali").read_text(encoding="utf-8")
    idx = go8.find('"launcherTheme"')
    assert idx != -1
    window = go8[max(0, idx - 220):idx + 120]
    assert '"liquid_glass"' in window and '"acrylic"' not in window

    # 4. Lfn0;->y(String) always returns Lzb6;->H
    fn0_y = extract_method((root / "smali/fn0.smali").read_text(encoding="utf-8"),
                           ".method public static y(Ljava/lang/String;)Lzb6;")
    assert "sget-object p0, Lzb6;->H:Lzb6;" in fn0_y
    assert "Lzb6;->D:" not in fn0_y and "Lzb6;->J:" not in fn0_y

    # 5. Lkt2;->a() unconditionally builds Lrm6 (Liquid Glass) outside minimal mode (go8.X)
    kt2_a = extract_method((root / "smali/kt2.smali").read_text(encoding="utf-8"),
                           ".method public final a()Lskb;")
    assert "Lgo8;->X:Lbo8;" in kt2_a
    assert "new-instance p0, Lrm6;" in kt2_a
    for removed_cls in ("Lv13;", "Lur7;", "La81;", "Lir;", "Lb14;", "Lhw4;", "Lg0c;->l:Z"):
        assert removed_cls not in kt2_a, f"{removed_cls} still in kt2.a()"

    # 6. Removed Acrylic class ir.smali is gone
    assert not (root / "smali_classes2/ir.smali").exists(), "ir.smali should be deleted"

    # 7. zs0.smali falls back gracefully on API < 33 instead of throwing
    zs0 = (root / "smali/zs0.smali").read_text(encoding="utf-8")
    assert "LiquidGlass is not supported on this API level" not in zs0
    zs0_b = extract_method(zs0, ".method public final b(Landroid/graphics/Rect;IIF)V")
    assert "SDK_INT" in zs0_b and "0x21" in zs0_b

    # 8. rx7.r, f37, t37, hr5.a0, zq5.p, m5b.g, m5b.i, z57, ff0.h
    rx7_r = extract_method((root / "smali/rx7.smali").read_text(encoding="utf-8"),
                           ".method public static r(Ljava/lang/String;Lzb6;)Luec;")
    assert "Lzb6;->E:" not in rx7_r

    f37 = (root / "smali/f37.smali").read_text(encoding="utf-8")
    assert '"blur_transparent"' not in f37 and '"liquid_glass"' in f37

    t37 = (root / "smali/t37.smali").read_text(encoding="utf-8")
    assert '"acrylic"' not in t37 and '"liquid_glass"' in t37

    hr5_a0 = extract_method((root / "smali_classes2/hr5.smali").read_text(encoding="utf-8"),
                            ".method public static final a0(Lzb6;)I")
    assert "0x7f1303ef" in hr5_a0
    for old_id in ("0x7f130083", "0x7f13046d", "0x7f130316", "0x7f13057d"):
        assert old_id not in hr5_a0

    zq5_p = extract_method((root / "smali_classes2/zq5.smali").read_text(encoding="utf-8"),
                           ".method public static final p(Lzb6;ZZZ)Z")
    assert "const/4 p0, 0x1" in zq5_p and "ordinal" not in zq5_p

    m5b = (root / "smali_classes2/m5b.smali").read_text(encoding="utf-8")
    m5b_g = extract_method(m5b, ".method public static final g(Lzb6;Lcs4;Lc52;I)V")
    assert "0x7f1303f0" in m5b_g
    for old_desc in ("0x7f130047", "0x7f130798", "0x7f130317", "0x7f13057e"):
        assert old_desc not in m5b_g

    m5b_i = extract_method(m5b, ".method public static final i(Lx2c;ZLzb6;Les4;Lc52;I)V")
    assert "0x7f1303ef" in m5b_i and "Lzb6;->H:Lzb6;" in m5b_i
    assert "filled-new-array {v7}, [Lz29;" in m5b_i
    for old_item in ("0x7f130083", "0x7f13046d", "0x7f130316", "0x7f13057d",
                     "Lzb6;->D:", "Lzb6;->E:", "Lzb6;->F:", "Lzb6;->G:"):
        assert old_item not in m5b_i, f"{old_item} still in m5b.i()"

    z57 = (root / "smali_classes2/z57.smali").read_text(encoding="utf-8")
    assert "0x7f1303ef" in z57 and "Lzb6;->H:Lzb6;" in z57
    assert "0x7f130045" not in z57 and "Lzb6;->D:" not in z57

    ff0_h = extract_method((root / "smali_classes2/ff0.smali").read_text(encoding="utf-8"),
                           ".method public static h()Ljava/lang/Integer;")
    assert "const/4 v0, 0x0" in ff0_h and "blur_transparent" not in ff0_h and "blur_standard" not in ff0_h

    # 9. Part B: Liquid Glass Clock settings & 12-hour lock
    clk_set = (root / "smali_classes4/SLGlassClockSettings.smali").read_text(encoding="utf-8")
    for forbidden in ('"Time Format"', '"12-hour"', '"24-hour"', '"Show Weather Readout"',
                      'SLGlassClockSettings$14', 'SLGlassClockSettings$17',
                      'getTimeFormat', 'isShowWeather'):
        assert forbidden not in clk_set, f"{forbidden} still in SLGlassClockSettings.smali"
    assert '"Bottom Mist Fade"' in clk_set and '"Show Top Date"' in clk_set
    assert not (root / "smali_classes4/SLGlassClockSettings$14.smali").exists()
    assert not (root / "smali_classes4/SLGlassClockSettings$17.smali").exists()

    clk_view = (root / "smali_classes4/SLGlassClockView.smali").read_text(encoding="utf-8")
    assert ".field private static volatile sFormat:I = 0x1" in clk_view
    assert "const/4 p0, 0x1" in extract_method(clk_view, ".method public static getTimeFormat(Landroid/content/Context;)I")
    assert "const/4 v0, 0x0" in extract_method(clk_view, ".method private resolve24Hour()Z")
    assert "is24HourFormat" not in extract_method(clk_view, ".method private resolve24Hour()Z")
    set_tf = extract_method(clk_view, ".method public static setTimeFormat(Landroid/content/Context;I)V")
    assert "const/4 p1, 0x1" in set_tf and "clampInt" not in set_tf
    fmt_name = extract_method(clk_view, ".method public static formatName(I)Ljava/lang/String;")
    assert '"12h"' in fmt_name and '"24h"' not in fmt_name and '"Auto"' not in fmt_name
    reload_m = extract_method(clk_view, ".method public static reloadPrefs(Landroid/content/Context;)V")
    assert '"glass_clock_format"' not in reload_m
    assert "sput v0, LSLGlassClockView;->sFormat:I" in reload_m

    # 10. Global scan across all smali* for dangling references
    forbidden_global = re.compile(
        r'Lzb6;->[DEFG]:|Lir;|SLGlassClockSettings\$(?:14|17)\b|"(?:acrylic|blur_transparent|blur_standard)"'
    )
    for smali_dir in sorted(root.glob("smali*")):
        for p in smali_dir.rglob("*.smali"):
            txt = p.read_text(encoding="utf-8", errors="ignore")
            hit = forbidden_global.search(txt)
            assert not hit, f"Dangling reference {hit.group(0)!r} in {p}"

    print(f"OK: {root} passed all liquid-glass-only & clock-cleanup checks (versionCode={m.group(1)})")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
