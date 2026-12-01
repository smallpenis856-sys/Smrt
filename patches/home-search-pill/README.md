# Home search pill

Build 660290 starts from `SmartLauncher-PrivacyOptionsRemoved.apk` (660289). Apply `home-panel.patch` to its Apktool 2.9.3 decoded tree, update versionCode, rebuild, align and sign. The added 104 x 48 dp home pill is centered 112 dp above the bottom, reuses the drawer's native search-bar glass wrapper and click handler, and opens the existing keyboard-docked search panel. The wrapper copies the last rendered home search widget's appearance, renderer and glass settings; if that widget uses a custom appearance, the pill follows it rather than independently forcing global appearance. Without an initialized home search widget it uses the wrapper's native fallback.

This adds a separate fixed-position home control rather than modifying or removing an existing user-placed search widget. Its fixed offset may overlap the dock, page indicator or widgets on some layouts; a dynamic dock anchor is not implemented. The existing bottom-docked search editor is unchanged. Screen, keyboard and visual behavior have not been tested on an Android device.

The build was decoded to verify the home control, bottom editor constraints, and previous privacy UI change; signature and APK alignment were verified. This APK uses the same local certificate as build 660289, not the earlier 660288 certificate. The temporary key was not committed.

## Alignment fix (660291)

Apply the three patches in `alignment/` to a decoded 660290 APK, copy `SLPillEmptyContent.smali` to `smali/ginlemon/flower/glass/`, and set versionCode to 660291. The home pill is 88 x 40 dp, 128 dp from the bottom. Its tagged native widget renders glass with an empty content lambda, leaving exactly one foreground icon and label; it cannot overwrite the shared home appearance capture. Other search widgets keep their existing content. This addresses the observed overlay and dock contact without claiming pixel-perfect alignment on different screens.

The signed output was decoded and structurally checked for geometry, the isolated content lambda, state capture exclusion and version; v2/v3 signatures and alignment were verified. Physical-device appearance and taps remain untested. The same local signing certificate as 660290 was used.

## Restore glass bounds (660292)

The 660291 empty Compose content removed the surface's measurable bounds on the reported device. Replace `SLPillEmptyContent.smali` with the file in `restore-glass/` and set versionCode to 660292. Its content is now a full-size transparent Compose Spacer, keeping the existing native glass renderer while avoiding a second icon or label. Signed APK decode confirms the spacer and its fill-size modifier are present, as well as pill geometry and version; v2/v3 signature and alignment passed. Visual rendering and touch behavior still require device verification.

## Reference pill (660294)

Starting from 660293, apply `reference-look/home-panel.patch`, copy `home_search_pill_surface.xml` into `res/drawable/` and set versionCode 660294. The home pill is 90 x 36 dp, centered 140 dp from the bottom, with a rounded translucent grey-blue gradient and subtle rim beneath the existing native glass widget. The added surface is a static translucent fallback, not live wallpaper blur/refraction; the native widget still follows its existing appearance settings. The fixed offset may not suit every dock configuration. Crystal Glass clock and other existing features are retained.

Signed-APK decode confirms geometry, drawable, foreground and clock style. V2/v3 signature and ZIP alignment passed. No device or emulator was available to check visual matching, tap target, contrast or spacing.

## Use the dock's native theme (660295)

Based on 660294: apply the two `dock-theme/*.patch` files and copy `SLDockSearchPill.smali` into `smali/ginlemon/flower/glass/`, then set versionCode to 660295. The home pill uses a separate instance of the actual dock background view (`q33`), initialized with the same launcher theme renderer and refreshed from the same home-panel theme callback as the dock. The renderer's existing attach/detach and wallpaper-position tracking remain in use. It is drawn with a pill-radius equal to half the view height. The prior static gradient is no longer applied (its unused resource remains in the APK). No home search widget needs to be present to supply the effect.

Signed-APK structural checks verify the dock view constructor, theme callback, layout and absence of the static background. Signature and ZIP alignment passed. No device or emulator was available; live theme changes, wallpaper movement, pill shape, visibility and touch behavior require device testing. 660295 retains the 660294 signing certificate.

## Adjustable size (660296)

Based on 660295: apply the three patches in `size-setting/`, copy the two `SLPillSizeSettings*.smali` files into `smali/ginlemon/flower/glass/`, then set versionCode to 660296. Mod Settings → Smart search has a Home search pill size selector: Small (80 x 32 dp, default), Medium (90 x 36 dp), Large (104 x 42 dp). The selected value is stored in a separate shared preference and the attached pill listens for changes; listener registration is removed on detach. The foreground is 16 dp/13 sp and does not scale with the choice. The same dock renderer and fixed bottom offset remain in place. Size is not included in the launcher's existing backup format.

The rebuilt APK was decoded and structurally checked for the three sizes, selector, preference listener lifecycle, dock renderer and version; v2/v3 signatures and ZIP alignment passed. No device/emulator test was available; the settings screen, live updates, text fitting and small touch target need on-device verification.

## Brown reference look (660297)

Starting with 660296, apply both patches in `brown-reference/`, copy `home_search_pill_dim.xml` to `res/drawable/`, and set versionCode to 660297. The pill keeps the dock theme renderer and adjustable sizes, but overlays a translucent black rounded surface, uses warm-white text and a smaller icon, and suppresses only its own dock-renderer outline (including after theme updates). This is a dark tint over the dock effect, not an exact copy of the photo or the dock's unchanged colors; appearance varies with wallpaper and theme.

Signed-APK checks confirm the overlay, adjusted content, dock renderer, outline suppression, size listener and version. Signature and ZIP alignment passed. No device/emulator was available for visual comparison, contrast or touch testing.

## Reference icon and text (660298)

Based on 660297, apply `icon-reference/*.patch`, copy `ic_home_pill_search.xml` to `res/drawable/` and set versionCode to 660298. Only the home pill receives a thicker round magnifier with a short handle, 16 dp icon, 14 sp medium-weight text and 4 dp spacing. Android's sans-serif-medium is used as an approximation, not the iOS font or a pixel-exact copy. The prior dark overlay and outline suppression are removed, restoring the unaltered native dock renderer and its theme updates; adjustable size remains. Other search icons are untouched.

Signed-APK decode checks the icon, typography, restored dock surface and preference listener; v2/v3 signature and ZIP alignment passed. No device/emulator was available to verify visual matching, text fitting, theme contrast or interaction.

## Icon/text proportions (660299)

Starting from 660298, apply `icon-proportions/home-panel.patch` and set versionCode to 660299. The home pill's magnifier changes from 16 to 14 dp and the label from 14 to 15 sp. Dock theme, size options and other search surfaces are unchanged. Signed-APK decode confirms these values and version; v2/v3 signature and alignment passed. No device/emulator was available to verify visual fit or larger accessibility font scales; the smallest pill can truncate longer translations.

## Text alignment (660300)

Based on 660299, apply `text-alignment/home-panel.patch` and set versionCode to 660300. Only the home pill label is translated up by 1 dp; the icon, hit area, glass and size options are unchanged. Signed-APK decode confirms the shift and version; signature and alignment passed. Visual alignment across font scales and devices was not tested.
