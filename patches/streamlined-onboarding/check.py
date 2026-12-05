#!/usr/bin/env python3
"""Verify the streamlined first-time onboarding patch on an apktool-decoded tree."""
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
    root = Path(sys.argv[1]) if len(sys.argv) > 1 else Path("/tmp/verify3")

    yml = (root / "apktool.yml").read_text(encoding="utf-8")
    m = re.search(r"versionCode:\s*['\"]?(\d+)", yml)
    assert m and int(m.group(1)) >= 660313, f"Unexpected versionCode: {m and m.group(1)}"

    # 1. mw5.g: NavHost startDestination is "customization" (not "splash" or "animated intro")
    mw5 = (root / "smali/mw5.smali").read_text(encoding="utf-8")
    nav_fn = extract_method(mw5, ".method public static final g(Lfv7;Lcs4;Lc52;I)V")
    assert 'const-string v1, "customization"' in nav_fn, "startDestination not set to customization"
    assert '"splash"' not in nav_fn, 'Unexpected "splash" still in mw5.g'
    assert '"animated intro"' not in nav_fn, 'Unexpected "animated intro" still in mw5.g'

    # 2. j5 :pswitch_3: only registers "customization" composable route
    j5 = (root / "smali_classes2/j5.smali").read_text(encoding="utf-8")
    p3_start = j5.index(":pswitch_3\n")
    p3_end = j5.index(":pswitch_4\n", p3_start)
    p3 = j5[p3_start:p3_end]
    assert '"customization"' in p3, '"customization" route missing from j5 :pswitch_3'
    assert "Lw51;" in p3, "Lw51 customization composable missing from j5 :pswitch_3"
    assert '"splash"' not in p3, '"splash" route still registered in j5 :pswitch_3'
    assert '"animated intro"' not in p3, '"animated intro" route still registered in j5 :pswitch_3'
    assert '"final"' not in p3, '"final" route still registered in j5 :pswitch_3'
    assert "Lk5;" not in p3, "Animated intro / final Lk5 wrapper still in j5 :pswitch_3"

    # 3. No remaining "animated intro" route targets in cg1 or lf1
    cg1 = (root / "smali_classes2/cg1.smali").read_text(encoding="utf-8")
    lf1 = (root / "smali/lf1.smali").read_text(encoding="utf-8")
    assert '"animated intro"' not in cg1, '"animated intro" still in cg1.smali'
    assert '"animated intro"' not in lf1, '"animated intro" still in lf1.smali'

    # 4. fv7.x(): does not navigate to "final", keeps onboarding_finished analytics & Lwu7 side effect
    fv7 = (root / "smali/fv7.smali").read_text(encoding="utf-8")
    fx = extract_method(fv7, ".method public final x()V")
    assert '"final"' not in fx, '"final" navigation still in fv7.x()'
    assert "Lij9;->l(" not in fx, "routeNavigator.navigate still called in fv7.x()"
    assert '"onboarding_finished"' in fx, "onboarding_finished analytics missing from fv7.x()"
    assert "Lev7;" in fx, "Lev7 (Lwu7 sender) missing from fv7.x()"

    # 5. n90.smali: Lwu7 initializes workspace on appScope, sets go8.o1 = true, and finishes activity
    n90 = (root / "smali/n90.smali").read_text(encoding="utf-8")
    wu7_idx = n90.index("sget-object v1, Lwu7;->a:Lwu7;")
    bv7_idx = n90.index("sget-object v1, Lbv7;->a:Lbv7;", wu7_idx)
    wu7_block = n90[wu7_idx:bv7_idx]
    assert "Lgo8;->o1:Lbo8;" in wu7_block, "go8.o1 missing from Lwu7 handler"
    assert "Lwi0;" in wu7_block, "workspace initializer coroutine Lwi0 missing from Lwu7 handler"
    assert "sget-object v1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;" in wu7_block
    assert "invoke-virtual {v0, v1}, Lo56;->set(Ljava/lang/Object;)V" in wu7_block
    assert "invoke-virtual {v9}, Landroid/app/Activity;->finish()V" in wu7_block, "finish() missing from Lwu7 handler"
    # Existing startup SET_AS_DEFAULT popup suppression still intact
    assert "Lgo8;->F:Lbo8;" in n90

    # 6. Middle "Customize your launcher" permissions screen untouched
    njc = (root / "smali/njc.smali").read_text(encoding="utf-8")
    assert "0x7f130219" in njc, "customization_screen_title missing from njc.smali"
    assert "POST_NOTIFICATIONS" in n90 and "READ_CALENDAR" in n90 and "ACCESS_COARSE_LOCATION" in n90

    # 7. OnboardingActivity still declared in AndroidManifest.xml and launched from HomeScreen
    manifest = (root / "AndroidManifest.xml").read_text(encoding="utf-8")
    assert "ginlemon.flower.onboarding.experimental.OnboardingActivity" in manifest
    hs = (root / "smali/ginlemon/flower/HomeScreen.smali").read_text(encoding="utf-8")
    assert "Lginlemon/flower/onboarding/experimental/OnboardingActivity;" in hs

    print(f"OK: {root} passed all streamlined-onboarding assertions (versionCode={m.group(1)}).")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
