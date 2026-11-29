# Tall Glass clock (660301)

Based on `SmartLauncher-SearchTextAligned.apk` (660300). Apply both patches in the decoded Apktool 2.9.3 tree and set versionCode to 660301 before rebuilding, aligning and signing.

The additional `Tall Glass` finish uses Skyline's existing geometry without changing Skyline itself. Its Auto Fill setting uses at least the Tall geometry; Ultra Tall remains selectable. It has a separate translucent slate gradient and brighter highlights inspired by the supplied reference and keeps the existing clock opacity, rim and depth features. Seven choices now wrap into three rows. Search pill resources and behavior are unchanged.

The clock still uses the existing Canvas gradient renderer, not true live wallpaper refraction or the launcher-wide liquid-glass renderer; it is an approximation rather than a pixel-identical reproduction. The preview and background subject masking depend on the existing depth pipeline. Signed-APK decode checks confirm the new option, preference range, geometry routing, row layout and unchanged search label; v2/v3 signatures and APK alignment passed. Actual rendering, preview, depth, selection and alignment were not tested on an Android device. The APK uses the same local certificate as 660300.
