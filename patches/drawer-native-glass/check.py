"""Check decoded signed APK and unchanged unaffected surfaces."""
from pathlib import Path
import sys
r, baseline = map(Path, sys.argv[1:3])
p = 'smali/ginlemon/flower/glass/SLDrawerSearchLayout.smali'
s = (r / p).read_text()

def method(text, sig):
    return text.split('.method ' + sig, 1)[1].split('.end method', 1)[0]

sync = method(s, 'private syncDockSurface()V')
assert all(x in sync for x in ('HomeScreen;->L0', 'Lq33;-><init>', 'addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)', 'Lq33;->b(Lp7b;)V', 'Lq33;->D:F', 'setVisibility(I)V'))
assert 'if-eqz v0' in sync and 'const/4 v3, 0x4' in sync
assert 'decorative:Z' in method(s, 'private updateIconTints()V')
assert 'syncDockSurface()V' in method(s, 'public onPreDraw()Z')
assert 'themeChanged()V' in method((r/'smali/f75.smali').read_text(), 'public final b(Lp7b;)V')
q = (r/'smali/q33.smali').read_text()
assert 'Ltq6;->a(Landroid/view/View;)V' in method(q, 'public final onAttachedToWindow()V')
assert 'Ltq6;->b()V' in method(q, 'public final onDetachedFromWindow()V')
for path in ['smali/ginlemon/flower/glass/SLDockSearchPill.smali', 'smali_classes4/SLGlassClockView.smali', 'smali_classes4/SLClockTilt.smali', 'res/layout/drawer_bottom_search.xml', 'res/layout/search_panel.xml']:
    assert (r/path).read_bytes() == (baseline/path).read_bytes(), path
assert 'versionCode: 660305' in (r/'apktool.yml').read_text()
print('Native surfaces, theme hook, search controls, detach and unchanged clock/home pill verified.')
