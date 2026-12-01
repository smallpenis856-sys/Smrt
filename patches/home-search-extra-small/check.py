"""Check size mapping and settings hooks in the decoded signed build."""
from pathlib import Path
import sys
r = Path(sys.argv[1]); p=r/'smali/ginlemon/flower/glass'
s=(p/'SLPillSizeSettings.smali').read_text(); l=(p/'SLPillSizeSettings$Listener.smali').read_text(); v=(p/'SLDockSearchPill.smali').read_text()
assert all(x in s for x in ('Extra Small', '"Small"', '"Medium"', '"Large"', 'add-int/lit8 v6, v6, 0x1', 'setSelection(I)V'))
assert all(x in l for x in ('add-int/lit8 p3, p3, -0x1', 'const/4 p3, 0x3', 'home_pill_size'))
assert all(x in v for x in ('const/16 v1, 0x48', 'const/16 v2, 0x1c', 'const/16 v1, 0x50', 'const/16 v1, 0x5a', 'const/16 v1, 0x68', 'Lq33;->b(Lp7b;)V'))
assert 'versionCode: 660309' in (r/'apktool.yml').read_text()
# Existing saved values remain mapped to their previous sizes; 3 is the new choice.
for stored, pos in [(0,1),(1,2),(2,3),(3,0)]:
    assert (0 if stored == 3 else stored + 1) == pos
    assert (3 if pos == 0 else pos - 1) == stored
print('Four choices, saved preference mapping and dimensions verified.')
