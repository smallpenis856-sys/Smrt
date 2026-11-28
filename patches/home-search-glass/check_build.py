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
            before=struct.pack('<I',660308);after=struct.pack('<I',660309)
            assert a.count(before)==1 and b==a.replace(before,after)
        elif n=='classes6.dex': assert b==Path('patches/home-search-glass/classes6.dex').read_bytes() and a!=b
        else: assert a==b,n
assert 'versionCode: 660309' in (decoded/'apktool.yml').read_text()
xml=ET.parse(decoded/'res/layout/drawer_bottom_search.xml').getroot()
assert xml.tag=='ginlemon.flower.glass.SLDrawerSearchLayout'
assert xml[0].tag=='ginlemon.flower.widgets.searchbar.SearchBarWidget'
assert xml[0].get('{http://schemas.android.com/apk/res/android}tag')=='all_apps_search'
assert xml[1].tag=='LinearLayout' and [x.tag for x in xml[1]]==['ImageView','TextView','ImageButton']
helper=(decoded/'smali_classes6/SLHomeSearch.smali').read_text()
for s in ('0x7f0d001d','LayoutInflater;->inflate','ViewGroup;->removeView','LinearLayout;->removeViewAt',
          'LSLHomeSearch$Capsule;','SLHomeSearch;->position()V'):
    assert s in helper,s
assert 'GradientDrawable' not in helper
assert helper.count('->setOnClickListener(Landroid/view/View$OnClickListener;)V')>=3
assert 'Lginlemon/flower/HomeScreen;->H()V' in (decoded/'smali_classes6/SLHomeSearch$1.smali').read_text()
measure=(decoded/'smali_classes6/SLHomeSearch$Capsule.smali').read_text()
assert measure.count('Landroid/view/View;->measure(II)V')==2 and 'setMeasuredDimension' in measure
native=(decoded/'smali/ginlemon/flower/glass/SLDrawerSearchLayout.smali').read_text()
for s in ('homeState','homeAppearance','homeStrength','homeGlassEnabled', 'homeRenderer','SearchBarWidget;->v(I)V','ViewWidgetComposableLayout;->t()V','OnPreDrawListener'):
    assert s in native,s
render=(decoded/'smali/qv9.smali').read_text(); assert 'all_apps_search' in render
assert 'SLSearchAnimation' not in (decoded/'smali/ginlemon/flower/searchPanel/SearchPanel.smali').read_text()
assert 'getTopFadingEdgeStrength()F' not in (decoded/'smali/ginlemon/flower/panels/drawer/view/GridRecyclerView.smali').read_text()
print('PASS: native Smart Search glass wrapper, sizing and home tap hooks; all other APK entries preserved')
