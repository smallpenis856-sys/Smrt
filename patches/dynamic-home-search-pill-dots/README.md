# Dynamic Home Search Pill ↔ Page Indicator Dots (`660317`)

Cumulative smali-only patch on top of `SmartLauncher-SearchPolish.apk` (`660316`, updated in place in `SmartLauncher-SearchPolish.apk` to stay within the repository snapshot budget; `660316` remains preserved in git history at commit `2f3c524`).

Adapts the Home Screen Search Pill (`SLDockSearchPill`) dynamically based on the active home screen page:

- **Main Home Page (Page 1, or single-page setup):** Shows the full Liquid Glass **`🔍 Search`** pill (retaining `Inter Medium`, the iOS magnifier vector, and the user's configured `home_pill_size` preset) with Smart Launcher's native page indicator dots (`@id/page_indicator` / `IndicatorView`) kept persistently visible directly underneath when there are 2+ pages (no 1.25s auto-hide fade-out).
- **Secondary Home Pages (Page 2, 3, … — any `logicalPage != mainPage` when `nDots > 1`):** Automatically hides the external `IndicatorView` below the pill (`alpha = 0`, `INVISIBLE`, preventing duplicate dots) and smoothly collapses (`220 ms`, `DecelerateInterpolator(1.8)`) `SLDockSearchPill` symmetrically around its vertical center into a **compact, rounded Liquid Glass pill containing only circular iOS-style page indicator dots**.

## Compact Pill Dimensions (Matched to iOS Reference `190×75 px` = `2.53 : 1` for 3 dots)

| `home_pill_size` preset | Full Page 1 pill (`dp`) | Compact height (`dp`) | 2 dots (`dp`) | 3 dots (`dp`) | 4 dots (`dp`) | 5 dots (`dp`) |
|---|---|---|---|---|---|---|
| Extra Small (`3`) | `72 × 28` | `24` | `46 × 24` | `58 × 24` | `69 × 24` | `80 × 24` |
| Small (`0`, default) | `80 × 32` | `26` | `50 × 26` | `62 × 26` | `75 × 26` | `87 × 26` |
| Medium (`1`) | `90 × 36` | `28` | `54 × 28` | `67 × 28` | `80 × 28` | `93 × 28` |
| Large (`2`) | `104 × 42` | `30` | `58 × 30` | `72 × 30` | `86 × 30` | `100 × 30` |

Max width is clamped to `148 dp`; for very large page counts (`10+` pages), dot pitch and radius scale down proportionally so dots never clip inside the capsule.

## Files Modified / Added

- `smali/ginlemon/flower/glass/SLPillDotsView.smali` *(added)* — Lightweight custom `View` rendering anti-aliased circular dots (`active #e8f5f1ed` radius `2.75 dp`, `inactive #62f5f1ed` radius `2.55 dp`, pitch `12.2 dp` at `26 dp` height), RTL-aware, with tap-to-jump-to-page routed through the existing `IndicatorView.P` (`Lq65;`) callback.
- `smali/ginlemon/flower/glass/SLDockSearchPill$MorphListener.smali` *(added)* — Single `ValueAnimator` update + cancel-safe end listener interpolating `width`, `height`, and centered `bottomMargin`, with quick outgoing cross-fade (`t ∈ [0, 0.30]` so `"Search"` fades out before the capsule narrows past text width) and incoming fade/scale (`t ∈ [0.30, 1.0]`).
- `smali/ginlemon/flower/glass/SLDockSearchPill.smali` *(modified)* — Adds `SLPillDotsView` layer above `q33`, preserves all 4 size presets and `q33.D = height / 2` capsule rounding on every frame, syncs with sibling `@id/page_indicator` (`0x7f0a023d`), disables Search click in dots mode, and cancels running animators on detach.
- `smali/ginlemon/flower/homePanel/IndicatorView.smali` *(modified)* — Delegates `d(I)`, `b(Lp7b;)`, and `setEnabled(Z)` to `SLDockSearchPill.syncFromIndicator` / `refreshIndicatorVisibility`.
- `apktool.yml` — Bumps `versionCode` `660316` → `660317`.
- **Zero layout/resource XML changes** (`home_panel.xml`, `ic_home_pill_search.xml`, `res/font/inter_medium.ttf`, `resources.arsc`, and `q33.smali` are untouched).

## Artifact & Signing

- File: `SmartLauncher-SearchPolish.apk` (`23,524,760` B, `versionCode 660317`, `versionName 6.6 build 026`)
- APK SHA-256: `d6417cf84aa627b13e4f97804e486cc17942aea989f995134b7b1c4526d4ed3f`
- Signing: APK Signature Scheme **v2 + v3** (v1 disabled), **same** RSA-2048 ephemeral test certificate as `660316` (`SHA-256: 4e828b5ebfeda9d4671d71f328c0e4b60669c179a5c5f34e43d484d6a6481f6d`). Updates cleanly over `660316`; uninstall older `<= 660315` builds (different pre-restart cert) after backing up settings.

## 1-Second Auto-Revert to Search Pill (`660318`)

Incremental update (`dots-auto-revert-1s.patch`, keeping `660317` at git commit `0d266ec`):

- After swiping to a secondary page (Page 2, 3, …), the compact rounded page indicator dots pill stays visible for **1 second (`1000 ms`, `0x3e8`)** and then smoothly morphs back (`220 ms`) into the full **`🔍 Search`** pill (re-enabling Search tap on every page, matching iOS Home Screen Spotlight behavior).
- Swiping again or tapping a dot before the 1-second timer expires cancels and resets the timer (`removeCallbacks` + `postDelayed(..., 1000L)`).
- Added `smali/ginlemon/flower/glass/SLDockSearchPill$RevertRunnable.smali` and `SLDockSearchPill.revertToSearch()V`, with callback cleanup in `onDetachedFromWindow()` and defensive re-scheduling in `onAttachedToWindow()`.
- External `@id/page_indicator` stays hidden on secondary pages even after reverting to `🔍 Search` (no duplicate dots); on Page 1 it remains below `🔍 Search`.
- Artifact (`SmartLauncher-SearchPolish.apk`, updated in place): `23,524,423` B, `versionCode 660318`, APK SHA-256 `0b8ee2fe53e82a9e632d42fdcefe95ba980f4c8c880e2579ee15533c9c106395`, signed with the **same** RSA-2048 v2+v3 test cert (`4e828b5ebfeda9d4671d71f328c0e4b60669c179a5c5f34e43d484d6a6481f6d`).

## Verification

```bash
python3 patches/dynamic-home-search-pill-dots/check.py /tmp/verify8
```
