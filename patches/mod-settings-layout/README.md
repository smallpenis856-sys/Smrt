# Move Layout Section into Mod Settings (`660326`)

Builds on shipped `660325` (`679546e704f9f30cb98dfa23e57ea64d492e82f3`).

## Goal

Move the **Layout** section (**All Apps** / **Home Apps**) out of the top-level Launcher Settings menu (`PrefMenuActivity`) and into **Mod Settings** (`SLModSettings.openControlCenter`), preserving all Home Apps layout behavior, clock weather removal (`660325`), dock, search pill, and All Apps drawer unchanged.

## Changes (`660325` → `660326`)

- **`smali/ginlemon/flower/preferences/prefMenu/PrefMenuActivity.smali`**
  - Removed `SLHomeLayoutSettings.injectLayoutSection(this, list)` from `o()` so **Layout** no longer appears on the main Launcher Settings menu (keeping `SLModSettings.injectNativeMenuItem`).
  - Removed `SLHomeLayoutSettings.handleAction(this, action)` from `p(String)` (keeping `SLModSettings.handlePrefMenuAction`).
- **`smali/ginlemon/flower/glass/SLHomeLayoutSettings.smali`**
  - Added `public static selectMode(Context, int)` reusing the existing `SLHomeLayoutManager` logic (`getMode`, `setMode` + `requestSync` on mode change, `forceSyncOrReconcile` on re-tap, plus `"Layout: All Apps"` / `"Layout: Home Apps"` toast) so it works from any Mod Settings entry point (`Context` or `Activity`).
- **`smali_classes4/SLModSettings.smali`**
  - Added a hairline divider, native section header **`"Layout"`**, and `SLModLayoutSection.add(...)` inside `openControlCenter(...)` directly below **Toggle switches** (above **Launcher animation speed**, visible right away when opening Mod Settings while preserving the exact section order checked by `interview-features-menu`).
- **`smali_classes4/SLModLayoutSection.smali` & `smali_classes4/SLModLayoutSection$Click.smali`** *(new, in `classes4.dex`)*
  - Native Mod Settings light/dark radio rows for **All Apps** (`"Keep apps in the All Apps drawer"`) and **Home Apps** (`"Show all apps on Home Screen pages"`), using Material radio vector drawables (`btn_radio_on_mtrl` `0x7f080113` / `btn_radio_off_mtrl` `0x7f080111`) tinted with Mod Settings' accent / secondary text colors, native ripple (`selectableItemBackground`), `SLAgendaTheme` typography, and live in-place radio selection updates on tap.
- **`apktool.yml`**
  - Bumped `versionCode` from `660325` to `660326` (`versionName: 6.6 build 026`).
- **`patches/home-apps-layout/check.py`**
  - Updated the settings hook assertion for `versionCode >= 660326` so it verifies `Layout` moved into `SLModSettings` (`SLModLayoutSection`) while keeping all prior checks intact.

## Build & Verification

- **APK:** `SmartLauncher-SearchPolish.apk`
  - Size: `23,531,748` bytes
  - SHA-256: `0fc404af99c5625d0d49365aac4a468d5122ebf97ac39202568831dc95bc28c7`
  - ZIP delta vs `660325`: `['AndroidManifest.xml', 'classes.dex', 'classes4.dex']` only (`classes2.dex`, `classes3.dex`, and all `res/` byte-for-byte untouched)
  - DEX method counts: `classes.dex` `40,412/65,536` (`+1`), `classes2.dex` `65,530/65,536`, `classes3.dex` `8,269/65,536`, `classes4.dex` `1,824/65,536` (`+19`)
- **Signing:** APK Signature Scheme v2 + v3 (v1 disabled), RSA-2048
  - Cert SHA-256: `98db9466b171c727477e17a7f30e5c7a7d9bdf1444a53ad229085ee37cff3bf8` (**same certificate as `660325`** — upgrades in place over `660325`; uninstall first if upgrading from `660324` or older).
- **Verifier:** `python3 patches/mod-settings-layout/check.py <decoded-apk-dir>`
