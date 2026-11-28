# Home pill: light liquid glass like the dock — 660311

660310 reused the native Smart Search `SearchBarWidget`. On the phone that Compose surface painted a flat grey plate (no rim, no refraction) and it is the same surface the All Apps bar uses, not the bright glass of the dock. 660311 keeps the native Smart Search *row* (magnifier, "Search", theme tint, 12sp, no mic) and drops the Compose surface entirely, so no provider logo and no grey plate can be drawn again.

The capsule background is the launcher's own `ginlemon.flower.glass.SLLiquidGlassDrawable` — the light/dark translucent fill, top sheen, bottom shade and 1dp rim highlight that the launcher already ships — selected with the existing `o8b.g(Context)` dark-mode helper and clipped to the capsule outline (`setClipToOutline`). No new drawing code, no colours of my own, no blur work added.

Unchanged: dock/indicator anchoring (`SLPillPosition`), 48dp touch target, edit-mode hiding, accessibility label, `HomeScreen.H()` tap, All Apps, the native renderer, layouts and every other APK entry. No search animation.

Rebuild: `python3 patches/home-pill-glass-fix/prepare.py SmartLauncher-HomePillGlassFix-660310.apk <unsigned> patches/home-pill-glass-fix/classes6.dex`, align with `patches/all-apps-search/align_apk.py`, sign with the 660310 key. `check_build.py <660310> <signed> <decoded>` proves only classes6.dex, versionCode and signatures changed, the drawable/helper references exist, and no Compose search surface is left in the pill.

`shortcut: no Android device here, so the rim/opacity match with the dock is unverified; upgrade when a screenshot can be compared.` Tests: `SLPillPositionTest`, GIF geometry, mod backup, dialer, task choice, v2/v3 signature, 16 KiB alignment.
