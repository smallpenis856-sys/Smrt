# Launcher Settings "Layout" Section & Home Apps Mode (`660321`)

Cumulative patch built on `660320` (`SmartLauncher-SearchPolish.apk`). Adds a **"Layout"** section inside **Launcher Settings** (`PrefMenuActivity`) with two single-tap radio options (**All Apps** and **Home Apps**). Leaves the existing All Apps page/drawer completely unmodified and adds no extra dock, search pill, buttons, or unrelated widgets.

## Settings UI (`SLHomeLayoutSettings`)

Injected into `PrefMenuActivity.o()` right before the bottom `"Other"` header (reusing Smart Launcher's existing `Lip8` header, `Lnp8` divider, and `Lgp8` auto-tinted icon rows, plus framework radio drawables `btn_radio_on_mtrl` `0x7f080113` / `btn_radio_off_mtrl` `0x7f080111`):

1. **All Apps (`sl_layout_all_apps`, default):** Preserves standard launcher behavior where swiping up opens the unmodified All Apps drawer/page.
2. **Home Apps (`sl_layout_home_apps`):** Automatically populates all installed launchable apps across paginated horizontal Home Screen pages (4 columns × 5 rows on `<700dp` tall screens or 6 rows otherwise, `cellWidthDp` clamped to `[52, 60]` default `58dp`, default squircle icon shape `se5`, centered 1-line `12sp` labels).

Selecting either option persists the mode in `SharedPreferences("sl_home_layout")`, refreshes the settings list radio state (`o()`), shows a brief confirmation toast (`Layout: All Apps` / `Layout: Home Apps`), and dispatches the transition to `SLHomeLayoutManager`.

## Runtime & Database Behavior

- **Hooks (3 files, 5 call sites):**
  - `PrefMenuActivity.smali`: `o()` calls `SLHomeLayoutSettings.injectLayoutSection`, `p(String)` checks `SLHomeLayoutSettings.handleAction` first.
  - `f75.smali`: `onAttachedToWindow()` registers `SLHomeLayoutManager.onHomeAttached`, `onDetachedFromWindow()` clears via `SLHomeLayoutManager.onHomeDetached`.
  - `HomeScreen.smali`: `onResume()` invokes `SLHomeLayoutManager.onHomeResumed` for debounced (`2500ms`, `sl-layout-check` thread) install/uninstall reconciliation while in **Home Apps** mode.
- **Enable (`Home Apps`):** Snapshots original `Laz4`/`Lrb6` grid settings and `sl_edit_pages` minimum page count; clears hidden page indices so populated pages are immediately reachable; enumerates installed launchable apps across user profiles (`LauncherApps` + `UserManager`, fallback `PackageManager`); deduplicates against existing Home and Dock standalone icons, folder children, and icon-group widget children; clamps oversized widgets/items to 4 columns × `rows` (saving original geometry in `saved_clamped`); writes missing apps sequentially into open 1×1 slots inside a Room write transaction (`Ljk2;->d`); saves created `Launchable.id` values in `inserted_ids`; updates page count (`SLEditPagesStore.saveMinPages`, `vm.N.n`) and forces pager refresh (immediately and at `+350ms`). All generated pages remain swipeable left/right and manageable in the Edit Pages overlay.
- **Disable (`All Apps`):** Deletes only the launcher-created `inserted_ids` rows (`HomeItem`, `Action`, `Launchable`), restores clamped item geometry from `saved_clamped`, restores original `Laz4`/`Lrb6` grid settings and `min_pages`, and refreshes the pager — restoring the standard Home Screen without duplicating apps.
- **Reconcile:** When resuming in **Home Apps** mode after the installed-app signature (`last_pkg_sig`) changes, prunes uninstalled auto-placed apps and places newly installed apps into the first open slots without touching user items.

## DEX & ZIP Scope

All 7 new classes (`ginlemon.flower.glass.SLHomeLayout{App,Manager,ReconcileRun,RefreshRun,Settings,Sql,Task}`) reside in `classes.dex` (`40,396 / 65,536` methods, `25,140` free). Only `AndroidManifest.xml` (`versionCode: 660321`) and `classes.dex` change relative to `660320`; `classes2.dex` (`65,530 / 65,536`), `classes3.dex`, `classes4.dex` (`SLModSettings`), resources, and all All Apps drawer/page code remain byte-for-byte untouched.

## Artifacts

- `home-apps-layout.patch` — unified diff against decoded `660320` (4 modified files + 7 new smali classes).
- `check.py` — automated verifier against a round-trip decoded tree (and optional APK for DEX/alignment/ZIP checks).
