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
            before=struct.pack('<I',660310);after=struct.pack('<I',660311)
            assert a.count(before)==1 and b==a.replace(before,after)
        elif n=='classes6.dex': assert b==Path('patches/home-pill-glass-fix/classes6.dex').read_bytes() and a!=b
        else: assert a==b,n
assert 'versionCode: 660311' in (decoded/'apktool.yml').read_text()
# The native Smart Search row, search layout, All Apps, GIFs and every resource stay untouched.
xml=ET.parse(decoded/'res/layout/drawer_bottom_search.xml').getroot()
assert [x.tag for x in xml[1]]==['ImageView','TextView','ImageButton']
assert 'GLASS_SEARCH' not in (decoded/'res/layout/drawer_bottom_search.xml').read_text()
helper=(decoded/'smali_classes6/SLHomeSearch.smali').read_text()
for s in ('0x7f0d001d','LayoutInflater;->inflate','ViewGroup;->removeView','LinearLayout;->removeViewAt',
          'Lginlemon/flower/glass/SLLiquidGlassDrawable;-><init>(Landroid/content/Context;Z)V',
          'Lo8b;->g(Landroid/content/Context;)Z','Landroid/widget/FrameLayout;->setClipToOutline(Z)V',
          'SLHomeSearch;->position()V','SLPillPosition;->top(','LSLHomeSearch$1;'):
    assert s in helper,s
# No native Compose search surface and no hand-made colour fills: the launcher's own glass drawable draws the pill.
for s in ('SearchBarWidget;','SLGlassCard;','GradientDrawable','SLGlassEmpty'):
    assert s not in helper,s
assert 'Lginlemon/flower/HomeScreen;->H()V' in (decoded/'smali_classes6/SLHomeSearch$1.smali').read_text()
assert (decoded/'smali/ginlemon/flower/glass/SLLiquidGlassDrawable.smali').exists()
assert 'SLSearchAnimation' not in (decoded/'smali/ginlemon/flower/searchPanel/SearchPanel.smali').read_text()
assert 'getTopFadingEdgeStrength()F' not in (decoded/'smali/ginlemon/flower/panels/drawer/view/GridRecyclerView.smali').read_text()
print('PASS: pill uses the launcher liquid glass drawable, no native logo/Compose surface; every other APK entry preserved')
