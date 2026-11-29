# Home search pill

Build 660290 starts from `SmartLauncher-PrivacyOptionsRemoved.apk` (660289). Apply `home-panel.patch` to its Apktool 2.9.3 decoded tree, update versionCode, rebuild, align and sign. The added 104 x 48 dp home pill is centered 112 dp above the bottom, reuses the drawer's native search-bar glass wrapper and click handler, and opens the existing keyboard-docked search panel. The wrapper copies the last rendered home search widget's appearance, renderer and glass settings; if that widget uses a custom appearance, the pill follows it rather than independently forcing global appearance. Without an initialized home search widget it uses the wrapper's native fallback.

This adds a separate fixed-position home control rather than modifying or removing an existing user-placed search widget. Its fixed offset may overlap the dock, page indicator or widgets on some layouts; a dynamic dock anchor is not implemented. The existing bottom-docked search editor is unchanged. Screen, keyboard and visual behavior have not been tested on an Android device.

The build was decoded to verify the home control, bottom editor constraints, and previous privacy UI change; signature and APK alignment were verified. This APK uses the same local certificate as build 660289, not the earlier 660288 certificate. The temporary key was not committed.
