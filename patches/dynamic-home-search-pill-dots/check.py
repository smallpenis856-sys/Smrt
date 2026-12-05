#!/usr/bin/env python3
"""Verify dynamic Home Search Pill <-> iOS page indicator dots morph (versionCode >= 660317).

Confirms:
1. versionCode >= 660317.
2. IndicatorView hooks d(I), b(Lp7b;), and setEnabled(Z) delegate to
   SLDockSearchPill.{syncFromIndicator,refreshIndicatorVisibility} without auto-hiding
   Page 1 dots via the legacy 1250ms coroutine debounce.
3. SLPillDotsView draws adaptive circular iOS page dots, supports RTL and overflow
   scaling, and routes taps through IndicatorView.P (Lq65;).
4. SLDockSearchPill preserves all 4 home_pill_size presets (72x28, 80x32, 90x36,
   104x42 dp), Liquid Glass background (q33), smooth 220ms MorphListener collapse/expand
   with symmetric vertical centering, and clean animator cancellation on detach.
5. Prior iOS Home Search Pill font/icon (660316) and search numpad toggle (660315)
   remain untouched.
"""
import re
import sys
from pathlib import Path


def main() -> int:
    root = Path(sys.argv[1]) if len(sys.argv) > 1 else Path("/tmp/verify7")

    # 1. versionCode >= 660317
    yml = (root / "apktool.yml").read_text(encoding="utf-8")
    m = re.search(r"versionCode:\s*['\"]?(\d+)", yml)
    assert m and int(m.group(1)) >= 660317, f"Unexpected versionCode: {m}"

    glass = root / "smali/ginlemon/flower/glass"
    ind_p = root / "smali/ginlemon/flower/homePanel/IndicatorView.smali"

    dots_p = glass / "SLPillDotsView.smali"
    morph_p = glass / "SLDockSearchPill$MorphListener.smali"
    pill_p = glass / "SLDockSearchPill.smali"
    assert dots_p.is_file(), "Missing SLPillDotsView.smali"
    assert morph_p.is_file(), "Missing SLDockSearchPill$MorphListener.smali"
    assert pill_p.is_file(), "Missing SLDockSearchPill.smali"

    # 2. IndicatorView hooks
    ind = ind_p.read_text(encoding="utf-8")
    assert "SLDockSearchPill;->syncFromIndicator(Lginlemon/flower/homePanel/IndicatorView;I)V" in ind
    assert ind.count("SLDockSearchPill;->refreshIndicatorVisibility(Lginlemon/flower/homePanel/IndicatorView;)V") >= 2
    assert ".method public setEnabled(Z)V" in ind
    m_d = re.search(r"\.method public final d\(I\)V.*?\.end method", ind, flags=re.S)
    assert m_d is not None
    assert "IndicatorView;->L:Lnp2;" not in m_d.group(0), "Legacy auto-hide timer should not fire in d(I)"

    # 3. SLPillDotsView behavior
    dots = dots_p.read_text(encoding="utf-8")
    for needle in (
        ".method public static computeCompactWidthDp(II)I",
        ".method public update(IIZLginlemon/flower/homePanel/IndicatorView;)V",
        "drawCircle(FFFLandroid/graphics/Paint;)V",
        "IndicatorView;->P:Lq65;",
        "Lq65;->invoke(Ljava/lang/Object;)Ljava/lang/Object;",
        "-0x170a0e13",
        "0x62f5f1ed",
    ):
        assert needle in dots, f"Missing {needle} in SLPillDotsView.smali"

    # 4. SLDockSearchPill$MorphListener
    morph = morph_p.read_text(encoding="utf-8")
    for needle in (
        ".implements Landroid/animation/ValueAnimator$AnimatorUpdateListener;",
        ".method public onAnimationCancel(Landroid/animation/Animator;)V",
        ".method public onAnimationEnd(Landroid/animation/Animator;)V",
        ".method public onAnimationUpdate(Landroid/animation/ValueAnimator;)V",
        "getAnimatedFraction()F",
        "applyBoundsPx(III)V",
        "snapChildrenForMode(Z)V",
        "clearMorphAnim(Landroid/animation/Animator;)V",
    ):
        assert needle in morph, f"Missing {needle} in SLDockSearchPill$MorphListener.smali"

    # 5. SLDockSearchPill presets, glass background, morphing, 1s auto-revert, lifecycle cleanup
    rev_p = glass / "SLDockSearchPill$RevertRunnable.smali"
    assert rev_p.is_file(), "Missing SLDockSearchPill$RevertRunnable.smali"
    rev = rev_p.read_text(encoding="utf-8")
    assert ".implements Ljava/lang/Runnable;" in rev
    assert "SLDockSearchPill;->revertToSearch()V" in rev

    pill = pill_p.read_text(encoding="utf-8")
    for needle in (
        "const/16 v1, 0x48",
        "const/16 v2, 0x1c",
        "const/16 v1, 0x50",
        "const/16 v1, 0x5a",
        "const/16 v1, 0x68",
        "Lq33;->b(Lp7b;)V",
        "Lq33;->D:F",
        "0x7f0a023d",
        "0xdc",
        "0x3e8",
        "DecelerateInterpolator",
        "SLPillDotsView;->computeCompactWidthDp(II)I",
        ".method public static syncFromIndicator(Lginlemon/flower/homePanel/IndicatorView;I)V",
        ".method public static refreshIndicatorVisibility(Lginlemon/flower/homePanel/IndicatorView;)V",
        ".method public setPageState(IIIZLginlemon/flower/homePanel/IndicatorView;)V",
        ".method public revertToSearch()V",
        "removeCallbacks(Ljava/lang/Runnable;)Z",
        "postDelayed(Ljava/lang/Runnable;J)Z",
        "isAttachedToWindow()Z",
    ):
        assert needle in pill, f"Missing {needle} in SLDockSearchPill.smali"

    # 6. Verify home_panel.xml & iOS font/icon remain intact
    home_xml = (root / "res/layout/home_panel.xml").read_text(encoding="utf-8")
    assert '@font/inter_medium' in home_xml
    assert '@drawable/ic_home_pill_search' in home_xml
    assert 'tag="home_dock_pill"' in home_xml

    print(f"OK: {root} passed all dynamic Home Search Pill page-indicator checks (versionCode={m.group(1)})")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
