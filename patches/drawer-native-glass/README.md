# Native dock glass for All Apps search (660305)

Based on `SmartLauncher-TallGlassTilt.apk` (660304). Apply both patches to the decoded APK and bump versionCode to 660305 before rebuild, alignment and signing.

The All Apps search bar and its active search editor now insert a `q33` surface, the native dock renderer also used for the home pill. It uses `HomeScreen.L0` and refreshes on home theme callbacks; the original search widget remains in place but is invisible when the native surface is available. If the theme is not available, the original remains visible. The foreground controls, layouts, keyboard and navigation are unchanged; `q33` handles renderer attach/detach. The native surface is capsule-shaped and follows the wrapper dimensions. This links to the launcher theme, not a static image or independent tint; actual appearance also depends on wallpaper and launcher configuration.

`check.py <decoded-signed-apk> <decoded-660304>` checks both surface instances' shared wrapper, native renderer, callback, fallback, detach machinery and unchanged clock, home pill, and search layouts. Signature v2/v3 and alignment passed with the prior certificate. No Android device or emulator was available, so actual wallpaper sampling, live theme changes, drawer/keyboard behavior, appearance and touch targets need device testing.
