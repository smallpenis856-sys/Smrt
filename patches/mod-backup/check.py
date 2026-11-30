"""Check export-only mod backup registration in a decoded APK."""
from pathlib import Path
import sys
r = Path(sys.argv[1])/'smali_classes2'
registry=(r/'rn2.smali').read_text()
for name in ('sl_mod_settings.xml','sl_pill_settings.xml','sl_agenda_panel_v1.xml','sl_agenda_prefs_v1.xml'):
    assert f'"{name}"' in registry
assert registry.count('Lin2;-><init>(Ljava/lang/String;)V') == 6
prefs=(r/'in2.smali').read_text()
assert 'const/4 v0, 0x1' in prefs.split('.method public constructor',1)[1].split('.end method',1)[0]
assert 'const/4 p0, 0x0' in prefs.split('.method public final c()Z',1)[1].split('.end method',1)[0]
asset=(r/'sn2.smali').read_text()
assert 'sl_clock_depth_custom.png' in asset
assert 'Lhn2;-><init>(Ljava/lang/String;I)V' in asset
assert 'sget v0, Lrn2;->a:I' in (r/'un2.smali').read_text()
print('Mod preferences and depth asset are registered for export; preference entries remain non-restorable.')
