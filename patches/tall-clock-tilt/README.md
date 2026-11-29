# Tall Glass tilt motion (660304)

Based on `SmartLauncher-NativeTallGlass.apk` (660303). Apply `view.patch` and add `SLClockTilt.smali` to `smali_classes4`, bump versionCode to 660304, rebuild, align and sign.

When the home clock is enabled, visible and set to Tall Glass, the accelerometer drives a smoothed horizontal digit shift of at most 3 dp. Display rotation is accounted for. The date, weather, wallpaper depth mask, Skyline and home search pill are unchanged. This is subtle 2D parallax, not true perspective or simulated refraction. The settings preview does not move. If there is no accelerometer, the clock remains still. The listener is stopped on detach, invisibility, disabled clock or switching styles; no additional permission is needed.

`python3 patches/tall-clock-tilt/check.py <decoded-apk-directory>` verifies the routing, sensor lifecycle, draw/mask ordering and bounded filter. Built APK decoded successfully, signature v2/v3 and alignment passed, and search renderer/layout match the baseline. Same signing certificate as 660303. No physical device or emulator was available: sensor response, visibility/battery behavior, clipping, depth composition and appearance remain unverified on hardware.
