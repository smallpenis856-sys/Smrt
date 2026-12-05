# Liquid Glass-only Global Appearance & Liquid Glass Clock Cleanup (`660314`)

Cumulative patch on top of `SmartLauncher-StreamlinedSetup.apk` (`versionCode: 660313`, bumping to `660314`), producing `SmartLauncher-LiquidGlassOnly.apk`.

## Changes

### Part A — Global Appearance: Liquid Glass only (UI & backend)
- **`smali/zb6.smali` (`LauncherTheme` enum):** Removed `D` (`ACRYLIC` / `"acrylic"`), `E` (`MATERIAL` / `"material"`), `F` (`FROSTED_GLASS` / `"blur_transparent"`), and `G` (`OPAQUE_GLASS` / `"blur_standard"`). Kept only `H` (`LIQUID_GLASS`, ordinal `0`, `"liquid_glass"`).
- **`smali/go8.smali`:** Changed `launcherTheme` (`Lgo8;->c2`) default from `"acrylic"` to `"liquid_glass"`.
- **`smali/fn0.smali` (`y(String) -> Lzb6`):** Always resolves any saved theme string (including legacy prefs/restored backups) to `Lzb6;->H` (`LIQUID_GLASS`).
- **`smali/kt2.smali` (`a() -> Lskb`):** Kept `go8.X` (Minimal Mode tile); removed all Ambient/Acrylic (`Lir`, `Lb14`, `Lhw4`), Material You (`La81`), Frosted Glass (`Lur7`), and Opaque Glass (`Lv13`) backend branches and the `isBlurAvailable` fallback to Acrylic, unconditionally constructing `Lrm6` (Liquid Glass).
- **`smali_classes2/ir.smali`:** Deleted unreferenced Acrylic theme class (R8-merged classes `v13`, `a81`, `ur7`, `b14`, `hw4` retain non-theme callers and were left untouched).
- **`smali/zs0.smali`:** Added graceful `SDK_INT < 33` fallback to the existing `BitmapShader` path in `<init>` and `b()` so forcing Liquid Glass (`Lnkb`) never throws `IllegalStateException("LiquidGlass is not supported on this API level")` on Android 7–12 (`minSdk: 24`). Android 13+ AGSL `RuntimeShader` rendering is unchanged.
- **`smali/rx7.smali`, `smali/f37.smali`, `smali/t37.smali`, `smali_classes2/ff0.smali`:** Removed `Lzb6;->E` widget override check, updated legacy `"blur_transparent"`/`"acrylic"` defaults to `"liquid_glass"`, and returned `null` from `ff0.h()`.
- **`smali_classes2/hr5.smali`, `smali_classes2/zq5.smali`, `smali_classes2/z57.smali`:** `hr5.a0` always returns `liquid_glass` (`0x7f1303ef`), `zq5.p` always returns `true`, and `z57` default state uses `liquid_glass` + `Lzb6;->H`.
- **`smali_classes2/m5b.smali`:** `m5b.g` always shows `liquid_glass_descr` (`0x7f1303f0`); `m5b.i` constructs a 1-element list with only **Liquid Glass** (`Lzb6;->H`).

### Part B — Liquid Glass Clock Settings & 12-hour Lock
- **`smali_classes4/SLGlassClockSettings.smali`:** Removed the **Time Format** (`Auto` / `12-hour` / `24-hour`) chip row (preserving `v0`/`v1`/`v2` register moves used by **Bottom Mist Fade** and **Show Top Date**) and removed the **Show Weather Readout** toggle row.
- **`smali_classes4/SLGlassClockSettings$14.smali`, `$17.smali`:** Deleted unused callback classes.
- **`smali_classes4/SLGlassClockView.smali`:** Locked `reloadPrefs`, `getTimeFormat`, `setTimeFormat`, `resolve24Hour`, and `formatName` to 12-hour (`sFormat = 1`, `resolve24Hour() = false`, `formatName = "12h"`), overriding any previously persisted Auto/24-hour preference. Existing `sShowWeather` clock-face rendering default (`true`) was left untouched since only the settings option was requested to be removed.

## Unchanged Non-Theme References
- Unrelated color-source / widget / icon-pack `"Material You"` labels (`e22`, `mf5`, `v5`, `pw0:1337`, `hr5:2276`) and promo/changelog cards (`PremiumFeaturesActivity` / `WhatsNewActivity`) were left untouched.

## Verification
- Built with Apktool 2.9.3, aligned with `patches/all-apps-search/align_apk.py`, signed (v2 + v3) with the local test keystore (`CN=Launcher Test Build`, SHA-256 `7c4f53c042efc3875b9a27936dcc15d50b1addbfba76f966ad189c50b7db9f9f`).
- Round-trip decoded and verified with `check.py` plus prior cumulative checks (`streamlined-onboarding`, `interview-features-menu`, `clean-troubleshooting-hotkeys`, `all-apps-search` invariants, ZIP diff, and entry alignment).
- Not tested on a physical Android device or emulator (static/bytecode & signature verification only).
