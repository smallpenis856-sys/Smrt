from pathlib import Path
from zipfile import ZipFile
import struct,sys,xml.etree.ElementTree as ET
base,result,decoded=map(Path,sys.argv[1:]); sig={'META-INF/LAUNCHER.SF','META-INF/LAUNCHER.RSA','META-INF/MANIFEST.MF'}
with ZipFile(base) as old, ZipFile(result) as new:
    names=set(old.namelist())-sig
    assert len(old.namelist())==len(set(old.namelist())) and len(new.namelist())==len(set(new.namelist()))
    assert names==set(new.namelist())-sig
    for n in names:
        a,b=old.read(n),new.read(n)
        if n=='AndroidManifest.xml':
            before=struct.pack('<I',660311);after=struct.pack('<I',660312)
            assert a.count(before)==1 and b==a.replace(before,after)
        elif n=='classes6.dex': assert b==Path('patches/home-pill-glass-fix/classes6.dex').read_bytes() and a!=b
        else: assert a==b,n
assert 'versionCode: 660312' in (decoded/'apktool.yml').read_text()
# Pill background is the untouched native Smart Search glass, same code path as All Apps.
helper=(decoded/'smali_classes6/SLHomeSearch.smali').read_text()
allparts=helper+''.join(f.read_text() for f in (decoded/'smali_classes6').glob('SLHomeSearch$*.smali'))
for s in ('0x7f0d001d','LSLGlassCard;->setGlass(Landroid/view/View;)V','LSLGlassCard;->addView',
          'LayoutInflater;->inflate','ViewGroup;->removeView','LinearLayout;->removeViewAt',
          'SLPillPosition;->top(','LSLHomeSearch$1;'):
    assert s in helper,s
for s in ('SLLiquidGlassDrawable','GradientDrawable','SearchBarWidget','SLGlassEmpty'):
    assert s not in helper,s
# Smooth open: pill glides down/fades, the native panel fades in, both with bounded safety resets.
for s in ('Landroid/view/animation/DecelerateInterpolator;-><init>()V',
          'Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;',
          'Landroid/view/ViewPropertyAnimator;->translationY(F)Landroid/view/ViewPropertyAnimator;',
          'Landroid/view/ViewPropertyAnimator;->withEndAction(Ljava/lang/Runnable;)Landroid/view/ViewPropertyAnimator;',
          'Landroid/view/ViewTreeObserver;->addOnGlobalLayoutListener(Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;)V',
          'Landroid/view/View;->setAlpha(F)V',
          '.searchPanel.SearchPanel','Landroid/os/SystemClock;->uptimeMillis()J'):
    assert s in allparts,s
assert 'Lginlemon/flower/HomeScreen;->H()V' in (decoded/'smali_classes6/SLHomeSearch$1.smali').read_text()
xml=ET.parse(decoded/'res/layout/drawer_bottom_search.xml').getroot()
assert xml.tag=='ginlemon.flower.glass.SLDrawerSearchLayout'
assert [x.tag for x in xml[1]]==['ImageView','TextView','ImageButton']
render=(decoded/'smali/qv9.smali').read_text()
assert 'LSLGlassCard;' in render and 'LSLGlassEmpty;->content' in render
assert 'SLSearchAnimation' not in (decoded/'smali/ginlemon/flower/searchPanel/SearchPanel.smali').read_text()
assert 'getTopFadingEdgeStrength()F' not in (decoded/'smali/ginlemon/flower/panels/drawer/view/GridRecyclerView.smali').read_text()
print('PASS: native Smart Search glass kept, only the home pill animates and fades; every other APK entry preserved')
