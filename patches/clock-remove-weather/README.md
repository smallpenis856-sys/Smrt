# Clock Widget — Remove Weather Readout (`660325`)

Builds on shipped `660324` (`afe07ef0814508234c40f9400aae0bc887491573`).

## Problem

Build `660314` (`liquid-glass-only-and-clock-cleanup`) removed the `"Show Weather Readout"` toggle from `SLGlassClockSettings`, but left `SLGlassClockView.sShowWeather = true` and `SLGlassClockHook.pullWeatherInto(...)` active. On the Home Screen's large Tall Glass clock widget, this drew a cloud icon, temperature (e.g. `59°F`), and a raw drawable path string (`res/drawable-xxhdpi/ic_weather_foggy.webp`, caused by `SLGlassClockHook.pullWeatherInto` passing `R.drawable.ic_weather_foggy` `0x7f080315` into `Context.getString(int)`) directly beneath the clock digits.

## Goal

Keep **only** the date (`Sat 5 Dec`) and large digital clock (`08:20`) in the large Home Screen clock widget. Completely remove the weather icon, temperature, and drawable-path text without touching the search pill, dock, All Apps drawer, or any shipped `660324` layout changes.

## Changes (`660324` → `660325`)

- **`smali_classes4/SLGlassClockView.smali`**
  - Set `.field private static volatile sShowWeather:Z = false` (leaving `sShowDate = true` unchanged) and initialized `cachedShowWeather` to `false` (`v2`) in `<init>`.
  - Locked `reloadPrefs(Context)` to ignore persisted `glass_clock_show_weather=true` preferences (including restored backups) and always write `sShowWeather = false` (preserving `sFormat = 1` 12-hour lock and `glass_clock_show_date`).
  - Locked `isShowWeather(Context)` to return `false` and `setShowWeather(Context, boolean)` to force/persist `false`.
  - Stubbed `drawWeatherBlock(Canvas, int, int)` to `return-void` and removed its call branch in `onDraw(Canvas)`.
  - Replaced `updateWeather(boolean, String, String)` to unconditionally clear `hasRealWeather = false`, `weatherTemp = ""`, `weatherDesc = ""`.
  - Removed the `50.0f` dp bottom weather reservation branch in the clock layout helper so the date and clock use the clean native no-weather geometry.
  - Passed `showWeather = false` and `""`, `""` into `ClockThemes.prepare(...)` so style 4 (`blossom`) also shows only the date.
  - Removed `SLGlassClockHook.pullWeatherIfAttached(this)` from `refreshNow()`.
- **`smali_classes4/SLGlassClockHook.smali`**
  - Removed `pullWeatherInto(ViewGroup, SLGlassClockView)` call from `onSync(ViewGroup)` (keeping `refreshNow()`).
  - Stubbed `pullWeatherIfAttached(SLGlassClockView)` and `pullWeatherInto(ViewGroup, SLGlassClockView)` to `return-void`, eliminating reflective weather lookups and the `Context.getString(drawableId)` call.
- **`apktool.yml`**
  - Bumped `versionCode` from `660324` to `660325` (`versionName: 6.6 build 026`).

## Build & Verification

- **APK:** `SmartLauncher-SearchPolish.apk`
  - Size: `23,532,834` bytes
  - SHA-256: `3da0e89f38318b8eabae0f5f762987e2ffed015d17a455b04b26a5ceac499e7b`
  - ZIP delta vs `660324`: `['AndroidManifest.xml', 'classes4.dex']` only (`classes.dex`, `classes2.dex`, `classes3.dex`, and all `res/` untouched)
  - DEX method counts: `classes.dex` `40,411/65,536`, `classes2.dex` `65,530/65,536`, `classes3.dex` `8,269/65,536`, `classes4.dex` `1,805/65,536` (`-5` vs `660324`)
- **Signing:** APK Signature Scheme v2 + v3 (v1 disabled), RSA-2048 ephemeral keystore
  - Cert SHA-256: `98db9466b171c727477e17a7f30e5c7a7d9bdf1444a53ad229085ee37cff3bf8`
  - **Note:** This uses a newly generated ephemeral signing certificate (previous `660316`–`660324` cert `4e828b5e...` was lost on sandbox restart). Back up launcher settings and uninstall `660324` before installing `660325`.
- **Verifier:** `python3 patches/clock-remove-weather/check.py <decoded-apk-dir>`
