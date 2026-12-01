from pathlib import Path
import sys
r = Path(sys.argv[1])
layout = (r/'res/layout/immersive_folder.xml').read_text()
cls = (r/'smali_classes4/ginlemon/flower/glass/SLFolderGlassPanel.smali').read_text()
cn5 = (r/'smali_classes2/cn5.smali').read_text()
assert 'ginlemon.flower.glass.SLFolderGlassPanel' in layout
assert 'Ltq6;->k(Landroid/graphics/Canvas;FFFFF)V' in cls
assert 'Ltq6;->a(Landroid/view/View;)V' in cls
assert 'Ltq6;->b()V' in cls
assert 'const/4 v2, 0x4\n\n    sub-int/2addr v0, v4' in cn5
assert 'versionCode: 660312' in (r/'apktool.yml').read_text()
print('Native glass panel and four-column wiring verified structurally; no device test.')
