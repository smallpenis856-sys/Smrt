# Home pill: real Smart Search glass, no provider logo — 660310

Fixes the two faults the phone screenshot of 660309 showed.

660309 put the native glass wrapper inside a custom `SLHomeSearch$Capsule`. That broke the launcher's own logo suppression: `qv9` only swaps the search-provider foreground for `SLGlassEmpty` when the `SearchBarWidget`'s **grandparent** is `SLGlassCard`. Inside `Capsule` the grandparent was `Capsule`, so the provider built its normal foreground (the logo) on top of the pill, which also hid the glass behind it. The manually drawn capsule background never rendered, so no pill was visible at all.

660310 deletes the custom capsule and uses the **same `SLGlassCard` container the working WhatsApp contact search already uses**: `SLGlassCard -> SLDrawerSearchLayout -> SearchBarWidget`. With that ancestry the existing foreground swap fires, so no logo and no Compose foreground covering the glass, and `SLGlassCard.onMeasure` (already shipped and used by WhatsApp) sizes the native glass exactly to the compact row. Nothing else is drawn: no outline, no solid colour, no new blur.

Unchanged: the 660309 row (13dp magnifier, 12sp "Search", no mic), dock/indicator anchoring, 48dp touch target, edit-mode hiding, accessibility label, `HomeScreen.H()` tap, All Apps, the native renderer, layout XML and every other APK entry. No search animation.

Rebuild: `python3 patches/home-pill-glass-fix/prepare.py SmartLauncher-HomeSearchGlass-660309.apk <unsigned> patches/home-pill-glass-fix/classes6.dex`, align with `patches/all-apps-search/align_apk.py`, sign with the 660309 key. `python3 patches/home-pill-glass-fix/check_build.py <660309> <signed> <decoded>` verifies only classes6.dex, versionCode and signatures changed, plus the `SLGlassCard` ancestry the renderer needs.

`shortcut: no Android device here, so the visible glass is expected from the identical WhatsApp ancestry, not observed; upgrade when a real screenshot can be checked.` Tests run: `SLPillPositionTest`, GIF geometry, mod backup, dialer, task choice, APK v2/v3 signature and alignment.
