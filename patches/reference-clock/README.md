# Crystal Glass clock (660293)

Based on `SmartLauncher-SearchPillGlass.apk` (660292). Apply both patches inside its Apktool 2.9.3 decoded tree, set versionCode to 660293, rebuild, align and sign.

The sixth Glass Finish option, Crystal Glass, uses the existing tall clock geometry and depth-mask pipeline with a new neutral translucent grey-blue fill and highlights inspired by the supplied photo. Existing clock finishes and preferences are retained. The selector's previously unassigned Pure Frost value is corrected. The existing depth feature can place a detected subject in front of digits when enabled; its quality depends on the image and device.

This is an approximation using the clock's existing Canvas gradients and outlines, not the launcher-wide liquid-glass renderer, true wallpaper refraction, or an exact reproduction of the reference image. It does not add the screenshot's edit handles, weather/Spotify controls or wallpaper. The signed APK was decoded and checked for selector values, style persistence bounds, the new palette, retained layout paths and version. V2/v3 signing and alignment passed. No Android device/emulator was available to test appearance, depth, preview or interactions. The APK uses the same local certificate as 660292.
