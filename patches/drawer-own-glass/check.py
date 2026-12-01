"""Check independent drawer search routing in a decoded signed APK."""
from pathlib import Path
import sys
r = Path(sys.argv[1])
s = (r/'smali/ginlemon/flower/glass/SLDrawerSearchLayout.smali').read_text()
assert 'Lq33;' not in s and 'syncDrawerTheme()V' in s
assert 'homeState:' not in s and 'homeAppearance:' not in s and 'homeStrength:' not in s
assert 'ViewWidgetComposableLayout;->b(Lp7b;)V' in s and 'SearchBarWidget;->v(I)V' in s
assert 'SLDrawerSearchClick' in s and 'SLDrawerVoiceClick' in s
assert 'themeChanged()V' in (r/'smali/f75.smali').read_text()
assert 'versionCode: 660308' in (r/'apktool.yml').read_text()
print('Independent drawer search widget and theme update routing verified.')
