"""Verify the date routes through the shared native renderer in a decoded APK."""
from pathlib import Path
import sys
root = Path(sys.argv[1]); view = (root/'smali_classes4/SLGlassClockView.smali').read_text()
def method(signature):
    return view.split('.method '+signature, 1)[1].split('.end method', 1)[0]
date = method('private drawNativeDate(Landroid/graphics/Canvas;Ljava/lang/String;FFLandroid/graphics/Paint;)Z')
assert 'getTextPath(Ljava/lang/String;IIFFLandroid/graphics/Path;)V' in date
assert 'drawNativeGlass(Landroid/graphics/Canvas;Landroid/graphics/Path;)Z' in date
native = method('private drawNativeGlass(Landroid/graphics/Canvas;Landroid/graphics/Path;)Z')
assert all(x in native for x in ['previewMode:Z', 'HomeScreen;->L0', 'clipPath(Landroid/graphics/Path;)Z', 'Ltq6;->k(Landroid/graphics/Canvas;FFFFF)V'])
draw = method('protected onDraw(Landroid/graphics/Canvas;)V')
assert 'sShowDate:Z' in draw and 'drawNativeDate(' in draw and 'drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V' in draw
assert 'allDigitsPath:Landroid/graphics/Path;' in draw and 'drawNativeGlass(Landroid/graphics/Canvas;Landroid/graphics/Path;)Z' in draw
assert 'versionCode: 660306' in (root/'apktool.yml').read_text()
print('Tall-only native date route, normal fallback, native digit path and version verified.')
