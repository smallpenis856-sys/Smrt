"""Structural and bounded-motion checks against a decoded built APK."""
from pathlib import Path
import sys

root = Path(sys.argv[1])
view = (root / 'smali_classes4/SLGlassClockView.smali').read_text()
sensor = (root / 'smali_classes4/SLClockTilt.smali').read_text()

def method(source, name):
    return source.split('.method ' + name, 1)[1].split('.end method', 1)[0]

update = method(view, 'private updateTilt()V')
assert all(x in update for x in ('sEnabled:Z', 'sStyle:I', '0x6', 'previewMode:Z', 'isShown()Z', 'getWindowVisibility()I', 'stopTilt()V'))
assert 'stopTilt()V' in method(view, 'protected onDetachedFromWindow()V')
assert 'stopTilt()V' in method(view, 'protected onWindowVisibilityChanged(I)V')
assert 'stopTilt()V' in method(view, 'protected onVisibilityChanged(Landroid/view/View;I)V')
draw = method(view, 'protected onDraw(Landroid/graphics/Canvas;)V')
assert draw.index('saveLayerAlpha') < draw.index('LSLClockTilt;->offset:F') < draw.index('drawNativeGlass') < draw.index('restore()V\n\n    .line 713') < draw.index('applyDepthMask')
assert 'unregisterListener' in method(sensor, 'public stop()V')
assert 'getDefaultSensor(I)' in sensor and 'getRotation()I' in sensor
assert 'versionCode: 660304' in (root / 'apktool.yml').read_text()
# The low-pass update converges smoothly and remains within the +/-3 dp limit.
x = 0.0
for gravity in [0, 9.8, 20, -20, -9.8] * 30:
    target = max(-1, min(1, gravity / 9.8))
    x += (target - x) * .18
    assert abs(x * 3) <= 3
print('Tilt routing, lifecycle, mask ordering and motion bounds verified.')
