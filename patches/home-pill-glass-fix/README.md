# Home pill: visible liquid-glass capsule + smooth open — 660313

660312 proved what 660310 already hinted at: the native Smart Search Compose surface draws **nothing** when it lives outside the All Apps/drawer container (660310 = flat grey plate + logo, 660312 = no background at all). Reusing it standalone cannot give a visible pill, so that path is dropped.

660313 keeps the native Smart Search **row** (magnifier, "Search", 12sp, theme tint, no mic) and gives the capsule the launcher's own `ginlemon.flower.glass.SLLiquidGlassDrawable` (light fill, top sheen, bottom shade, 1dp rim highlight), chosen with the existing `o8b.g(Context)` dark-mode helper and clipped to the capsule outline. Same code as the accepted 660311 look, now with 660312's animation.

Smooth open kept from 660312:
- pill glides 16dp down + fades out over 170ms, then search opens;
- the native `SearchPanel` fades 0→1 over 180ms once it is visible;
- safety resets: `withEndAction`, forced `alpha=1` after 260ms, 900ms listener cleanup and a deferred `position()`;
- pill returns with a 160ms fade/slide and stays hidden 450ms after the tap.
Scoped to this pill only: no `SearchPanel`/`HomeScreen`/drawer/All Apps smali, layout or animation changes.

Unchanged: dock/indicator anchoring, 48dp touch target, edit-mode hiding, accessibility label, `HomeScreen.H()` tap, every other APK entry (only classes6.dex, versionCode and signatures differ from 660312).

Rebuild: `prepare.py SmartLauncher-HomePillSmoothSearch-660312.apk <unsigned> patches/home-pill-glass-fix/classes6.dex`, align, sign with the same key, then `check_build.py <660312> <signed> <decoded>`.

`shortcut: no Android device here; if the capsule reads darker or lighter than the dock, the drawable fill alphas are the numbers to change.` Tests: `SLPillPositionTest`, GIF geometry, mod backup, dialer, task choice, v2/v3 signature, 16 KiB alignment.
