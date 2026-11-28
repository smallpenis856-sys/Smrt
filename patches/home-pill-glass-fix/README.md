# Home pill: native Smart Search glass + smooth open — 660312

Glass: back to the untouched native path the user chose — pill inflates `drawer_bottom_search` (untouched `SLDrawerSearchLayout` + `SearchBarWidget` tagged `all_apps_search`) inside the launcher's `SLGlassCard`, so the provider foreground stays suppressed and the glass is exactly the Smart Search/All Apps renderer with its own appearance, strength, renderer and wallpaper. No tint, no extra colour layer, no drawable of my own, no shader changes (660311's `SLLiquidGlassDrawable` pill is gone).

Smooth open (both parts):
- The pill itself glides down 16dp while fading out over 170ms (decelerate), then the native search opens — no more instant disappearance.
- The native `SearchPanel` is found in the decor view once it becomes visible and fades 0→1 over 180ms. It is never left invisible: `withEndAction`, a 260ms forced `setAlpha(1f)`, a 900ms layout-listener cleanup and a deferred `position()` all reset state.
- On return the pill fades/slides back in (160ms), and it stays hidden for 450ms after the tap so it cannot pop back under the opening panel.
- Scoped to this pill: the panel class, its visibility logic, `SearchPanel`/`HomeScreen` smali, drawer and All Apps are unchanged. No layout, no `SLSearchAnimation`.

Unchanged: dock/indicator anchoring (`SLPillPosition`), 48dp touch target, edit-mode hiding, accessibility label, `HomeScreen.H()` tap, every other APK entry (only classes6.dex, versionCode and signatures differ from 660311).

Rebuild: `python3 patches/home-pill-glass-fix/prepare.py SmartLauncher-HomePillLiquidGlass-660311.apk <unsigned> patches/home-pill-glass-fix/classes6.dex`, align with `patches/all-apps-search/align_apk.py`, sign with the same key. `check_build.py <660311> <signed> <decoded>` verifies the native glass ancestry, the animation calls, the safety resets and that nothing else changed.

`shortcut: no Android device here, so the glass tone and the animation feel are unverified; upgrade on the first real screenshot.` Tests: `SLPillPositionTest`, GIF geometry, mod backup, dialer, task choice, v2/v3 signature, 16 KiB alignment.
