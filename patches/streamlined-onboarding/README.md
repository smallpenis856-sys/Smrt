# Streamlined First-Time Onboarding Flow

Built on top of `SmartLauncher-InterviewFeatures.apk` (`versionCode: 660312`, `6.6 build 026`), bumping `versionCode` to **`660313`**.

## Summary of Changes

Updates `ginlemon.flower.onboarding.experimental.OnboardingActivity`'s Jetpack Compose navigation flow so first-time setup opens directly on **"Customize your launcher"** and completes directly into `HomeScreen`, removing both the initial **"Get started"** animation screen (plus its 1-second `"splash"` transition) and the final **"Welcome home."** (`Set as default`) prompt:

- **`smali/mw5.smali`** (`Lmw5;->g`): Changed `NavHost` `startDestination` from `"splash"` to `"customization"`.
- **`smali_classes2/j5.smali`** (`:pswitch_3`): Removed `"splash"`, `"animated intro"` (`Get started`), and `"final"` (`Welcome home.`) composable route registrations, keeping only `"customization"` (`Lw51(6, ...)` → `Lnjc;->d`).
- **`smali_classes2/cg1.smali`** & **`smali/lf1.smali`**: Redirected remaining `"animated intro"` navigation targets to `"customization"` defensively (zero `"animated intro"` literals remain).
- **`smali/fv7.smali`** (`Lfv7;->x`): Removed `routeNavigator.navigate("final")` while preserving `onboarding_finished` analytics and `Lwu7` workspace-initialization emission.
- **`smali/n90.smali`** (`:pswitch_8`, `Lwu7` handler): Kept asynchronous workspace initialization (`Lwi0` case 13 on `appScope`) and `Lgo8;->o1 = true`, then called `OnboardingActivity.finish()` immediately afterward to return to `HomeScreen`.

### Preserved Behavior
- **"Customize your launcher"** (`Lnjc;->d`, `0x7f130219`), Terms & Conditions timestamp (`Lgo8;->k` via `Lpu7`), and runtime permission requests (`POST_NOTIFICATIONS`, `READ_CALENDAR` / `WRITE_CALENDAR`, `ACCESS_COARSE_LOCATION`) are untouched.
- Pressing Back on `"customization"` hits standard `NavController.navigateUp()` at back-stack depth 1 (safe no-op, no loop back to removed screens).
- Existing `HomeScreen` startup `SET_AS_DEFAULT` prompt suppression (`patches/all-apps-search/no-startup-default-prompt.patch`), `patches/clean-troubleshooting-hotkeys`, and `patches/interview-features-menu` remain intact.

## Verification

```bash
python3 patches/streamlined-onboarding/check.py /path/to/decoded-apk
```

## Output APK
- File: `SmartLauncher-StreamlinedSetup.apk` (`23,622,065` B, `versionCode: 660313`)
- SHA-256: `e09d10d00c507d6d0fe57b863b63b52f5537aaef274a00c69cc0712e1edb8000`
- Signed with the same local test keystore (`CN=Launcher Test Build`, SHA-256 `7c4f53c042efc3875b9a27936dcc15d50b1addbfba76f966ad189c50b7db9f9f`, v2 + v3 verified) for in-place upgrade over `660311`/`660312` (to test first-time setup on an already-installed build, clear app data or clean install).
