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
            before=struct.pack('<I',660309);after=struct.pack('<I',660310)
            assert a.count(before)==1 and b==a.replace(before,after)
        elif n=='classes6.dex': assert b==Path('patches/home-pill-glass-fix/classes6.dex').read_bytes() and a!=b
        else: assert a==b,n
# Native renderer and glass wrapper are untouched; only the home helper dex changes.
assert 'versionCode: 660310' in (decoded/'apktool.yml').read_text()
xml=ET.parse(decoded/'res/layout/drawer_bottom_search.xml').getroot()
assert xml.tag=='ginlemon.flower.glass.SLDrawerSearchLayout'
assert xml[0].tag=='ginlemon.flower.widgets.searchbar.SearchBarWidget'
assert xml[0].get('{http://schemas.android.com/apk/res/android}tag')=='all_apps_search'
assert [x.tag for x in xml[1]]==['ImageView','TextView','ImageButton']
helper=(decoded/'smali_classes6/SLHomeSearch.smali').read_text()
for s in ('0x7f0d001d','LSLGlassCard;->setGlass(Landroid/view/View;)V','LSLGlassCard;->addView',
          'LayoutInflater;->inflate','ViewGroup;->removeView','LinearLayout;->removeViewAt',
          'SLHomeSearch;->position()V','SLPillPosition;->top('):
    assert s in helper,s
# No hand-made pill drawing, and the empty foreground still needs this ancestry.
assert 'GradientDrawable' not in helper and 'Capsule' not in helper
assert 'setOnClickListener(Landroid/view/View$OnClickListener;)V' in helper
assert 'Lginlemon/flower/HomeScreen;->H()V' in (decoded/'smali_classes6/SLHomeSearch$1.smali').read_text()
render=(decoded/'smali/qv9.smali').read_text()
assert 'LSLGlassCard;' in render and 'LSLGlassEmpty;->content' in render
glass=(decoded/'smali/ginlemon/flower/glass/SLDrawerSearchLayout.smali').read_text()
for s in ('homeGlassEnabled','homeRenderer','SearchBarWidget;->v(I)V','all_apps_search'):
    assert s in glass,s
assert 'SLSearchAnimation' not in (decoded/'smali/ginlemon/flower/searchPanel/SearchPanel.smali').read_text()
assert 'getTopFadingEdgeStrength()F' not in (decoded/'smali/ginlemon/flower/panels/drawer/view/GridRecyclerView.smali').read_text()
print('PASS: home pill keeps the native Smart Search glass inside SLGlassCard (logo-suppressing ancestry); every other APK entry preserved')
