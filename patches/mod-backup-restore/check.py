from pathlib import Path
import sys
r=Path(sys.argv[1]);s=(r/'smali_classes4/SLModBackupRestore.smali').read_text(); registry=(r/'smali_classes2/rn2.smali').read_text(); hook=(r/'smali_classes2/vx0.smali').read_text(); depth=(r/'smali_classes2/sn2.smali').read_text()
for n in ('sl_mod_settings','sl_pill_settings','sl_agenda_panel_v1','sl_agenda_prefs_v1'):
    assert n in s and n+'.xml' in registry
assert 'SLModBackupRestore;->restore(Landroid/content/Context;Ljava/io/File;)V' in hook
assert all('->'+v in s for v in ('putString(', 'putBoolean(', 'putInt(', 'putLong(', 'putFloat(', 'putStringSet(', 'commit()Z'))
assert '->clear()' not in s
assert 'sl_clock_depth_custom.png' in depth and 'const/4 v2, 0x6' in depth
assert 'versionCode: 660310' in (r/'apktool.yml').read_text()
print('Experimental export/restore wiring checked (not a device restore test).')
