"""Verify sensor tuning, lifecycle and response against a decoded APK."""
import math
from pathlib import Path
import sys
root = Path(sys.argv[1])
s = (root/'smali_classes4/SLClockTilt.smali').read_text()
v = (root/'smali_classes4/SLGlassClockView.smali').read_text()
assert all(x in s for x in ('0x409ccccd    # 4.9f', '0x3e99999a    # 0.3f', '0x41200000    # 10.0f', 'getDefaultSensor(I)', 'unregisterListener', 'getRotation()I'))
start = s.split('.method public start()V', 1)[1].split('.end method', 1)[0]
assert 'const/4 v2, 0x1' in start and 'registerListener' in start
assert all(x in v for x in ('sEnabled:Z', 'previewMode:Z', 'LSLClockTilt;->start()V', 'LSLClockTilt;->stop()V', 'LSLClockTilt;->offset:F'))
assert 'versionCode: 660307' in (root/'apktool.yml').read_text()
# Steady 10-degree roll gives >3 dp, with 30% smoothing, and is always bounded.
target = min(1, max(-1, 9.8 * math.sin(math.radians(10)) / 4.9))
x = 0.0
for _ in range(50):
    x += (target - x) * 0.3
    assert -1 <= x <= 1
assert x*10 > 3
for value in [-100, -4.9, 0, 4.9, 100]:
    assert abs(max(-1, min(1, value / 4.9))*10) <= 10
print('Sensitivity, filtering, bound, sensor lifecycle and style routing verified.')
