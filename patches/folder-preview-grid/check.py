from pathlib import Path
import sys
r = Path(sys.argv[1])
for filename in ('of3.smali', 'b85.smali'):
    text = (r / 'smali' / filename).read_text()
    assert 'const/16 p3, 0x9\n\n    const/4 v7' in text
text = (r / 'smali/d.smali').read_text()
assert 'sget-object v4, Lzj4;->F:Lzj4;' in text
assert 'sget-object v0, Lzj4;->F:Lzj4;' in text
text = (r / 'smali_classes2/su0.smali').read_text()
section = text.split('.method public static b0(Lzj4;I)', 1)[1].split(':cond_4', 1)[0]
assert 'const/4 v3, 0x3' in section
assert 'if-le p1, v4, :cond_2' not in section
assert 'versionCode: 660311' in (r / 'apktool.yml').read_text()
print('Folder preview grid wiring structurally verified; no runtime test performed.')
