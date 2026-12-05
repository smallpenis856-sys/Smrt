# Launcher Settings "Layout" Section & Home Apps Mode (`660323`)

Cumulative patch built on `660320` (`SmartLauncher-SearchPolish.apk`, superseding `660321` and `660322`). Adds a **"Layout"** section inside **Launcher Settings** (`PrefMenuActivity`) with two single-tap radio options (**All Apps** and **Home Apps**). Leaves the existing All Apps page/drawer completely unmodified and adds no extra dock, search pill, buttons, or unrelated widgets.

## Settings UI (`SLHomeLayoutSettings`)

Injected into `PrefMenuActivity.o()` right before the bottom `"Other"` header (reusing Smart Launcher's existing `Lip8` header, `Lnp8` divider, and `Lgp8` auto-tinted icon rows, plus framework radio drawables `btn_radio_on_mtrl` `0x7f080113` / `btn_radio_off_mtrl` `0x7f080111`):

1. **All Apps (`sl_layout_all_apps`, default):** Preserves standard launcher behavior where swiping up opens the unmodified All Apps drawer/page.
2. **Home Apps (`sl_layout_home_apps`):** Automatically populates all installed launchable apps across paginated horizontal Home Screen pages (4 columns × 5 rows on `<700dp` tall screens or 6 rows otherwise, `cellWidthDp` clamped to `[56, 68]` default `64dp` matching stock 4-column `Lj89`, default squircle icon shape `se5`, centered 1-line `12sp` labels, `defaultPage = 0` via `Lrb6.a` mask `0x8`).

Selecting either option persists the mode in `SharedPreferences("sl_home_layout")`, refreshes the settings list radio state (`o()`), shows a brief confirmation toast (`Layout: All Apps` / `Layout: Home Apps`), and dispatches the transition to `SLHomeLayoutManager`. Re-tapping an already-selected option invokes `forceSyncOrReconcile` so pending upgrades/migrations or newly installed apps sync immediately.

## Runtime & Database Behavior

- **Hooks (4 modified smali files):**
  - `PrefMenuActivity.smali`: `o()` calls `SLHomeLayoutSettings.injectLayoutSection`, `p(String)` checks `SLHomeLayoutSettings.handleAction` first.
  - `f75.smali`: `onAttachedToWindow()` calls `SLHomeLayoutManager.onHomeAttached`, `onDetachedFromWindow()` calls `SLHomeLayoutManager.onHomeDetached`.
  - `HomeScreen.smali`: `onResume()` calls `SLHomeLayoutManager.onHomeResumed` to record the activity ref, apply any pending sync or deferred pager refresh, and schedule debounced (`2500ms`, `sl-layout-check` thread) install/uninstall reconciliation while in **Home Apps** mode.
  - `SLEditPagesStore.smali`: guards `filterAndSyncPages`, `restoreSavedPageCount`, `visibleCount`, and `visibleIndexForScreen` strictly on `p0.E == 0xa` (Home panel) so the extra Widgets panel (`E == 0x1e`) is unaffected.
- **Home Panel Resolution (`660322` fix):** Smart Launcher instantiates `Lf75` for both Home (`E = 0xa`, `configId = screenConfig * 10`) and Widgets (`E = 0x1e`, `configId = screenConfig * 10 + 1`), attaching `0x1e` after `0xa`. Both `onHomeAttached`/`onHomeDetached` and `getHost()` filter strictly on `E == 0xa` and require an attached view with non-null `W:Lk85;`, falling back to a recursive `findHomePanel` decorView traversal on `sHomeScreenRef` (`WeakReference<Activity>`).
- **ART Wide-Pair `VerifyError` & Disable Page-Count Race (`660323` fix):**
  - Fixed a hard Android ART bytecode verifier error (`VERIFY_ERROR_BAD_CLASS_HARD`) in `SLHomeLayoutSql.buildOccupancy`: `const-wide/high16 v0, 0x4010000000000000L` (`4.0`, wide pair `v0..v1`) was immediately followed by `cmpl-double v1, v4, v0`, which overwrote the high register `v1` with an integer before `sub-double v6, v0, v10`. ART rejected the entire `SLHomeLayoutSql` class with `java.lang.VerifyError`, which `SLHomeLayoutTask.invokeSuspend`'s `catch (Throwable)` swallowed so neither **Home Apps** nor **All Apps** SQL ever ran. Changed the destination to dead `v4` (`cmpl-double v4, v4, v0` / `if-lez v4, :cond_3`).
  - Added `SLHomeLayoutManager.sPendingClampPages` + `clampDisablePages(Lf75;I)V` (forwarded through `SLHomeLayoutRefreshRun(Lf75;II)V` at `0ms`, `+150ms`, `+450ms`, `+900ms`, and `onHomeResumed` + `+250ms`) so stale in-flight `p45.m` emissions processed by stock `h45`'s monotonic `max(cur, incoming)` collector cannot revert `applyDisableGrid`'s `p45.n` reset and leave empty extra pages when switching back to **All Apps**.
  - Bumped `LAYOUT_VER` from `2` to `3` (triggering automatic re-sync on upgrade) and replaced deprecated `Intent.toURI()` with `Intent.toUri(0)`.
- **Enable (`Home Apps`):** Snapshots original `Laz4`/`Lrb6` grid settings and `sl_edit_pages` minimum page count; clears any stale `inserted_ids` and restores `saved_clamped` (cleaning up rows inserted into `0x1e` by `660321`); clears hidden page indices; enumerates installed launchable apps across user profiles (`LauncherApps` + `UserManager` with per-profile `try/catch` so locked work/private profiles cannot abort scanning, fallback `PackageManager`); deduplicates against visible (`screen >= 0`) Home and enabled-Dock (`Lo43.a == true`, otherwise `dockConfigId = -1`) standalone icons, folder children, and icon-group widget children; clamps oversized widgets/items to 4 columns × `rows` (saving original geometry in `saved_clamped`); writes missing apps sequentially into open 1×1 slots inside a Room write transaction (`Ljk2;->d`) against `k85.e.g.c`; records `inserted_ids`, `saved_clamped`, `config_id`, `last_pkg_sig`, `layout_ver = 3`, and `applied_mode = 1`; updates page count (`SLEditPagesStore.saveMinPages`, `vm.N.n`) and forces pager refresh (`0ms`, `+150ms`, `+450ms`, plus immediate and `+250ms` in `onHomeResumed` via `sNeedsRefresh`). All generated pages remain swipeable left/right and manageable in the Edit Pages overlay.
- **Disable (`All Apps`):** Deletes only the launcher-created `inserted_ids` rows (`HomeItem`, `Action`, `Launchable`), restores clamped item geometry from `saved_clamped`, restores original `Laz4`/`Lrb6` grid settings (including `orig_default_page`) and `min_pages`, resets `config_id = -1` / `last_pkg_sig = 0` / `layout_ver = 3` / `applied_mode = 0`, records `sPendingClampPages`, and refreshes the pager — restoring the standard Home Screen without duplicating apps or leaving empty pages.
- **Upgrade & Reconcile:** `needsSync` triggers automatically on `mode != applied_mode`, upgrades from `layout_ver < 3`, `config_id != host.W.N.d`, or leftover `inserted_ids` / `saved_clamped` / `saved_grid` while in `mode == 0`. Failures log under tag `"SLLayout"`. When resuming in **Home Apps** mode after `last_pkg_sig` changes, `runReconcile` prunes uninstalled auto-placed apps and places newly installed apps into open slots without touching user items.

## DEX & ZIP Scope

All 7 new classes (`ginlemon.flower.glass.SLHomeLayout{App,Manager,ReconcileRun,RefreshRun,Settings,Sql,Task}`) reside in `classes.dex` (`40,401 / 65,536` methods, `25,135` free; `23,914 / 65,536` fields). Only `AndroidManifest.xml` (`versionCode: 660323`) and `classes.dex` change relative to `660320`; `classes2.dex` (`65,530 / 65,536`), `classes3.dex`, `classes4.dex` (`SLModSettings`), resources, and all All Apps drawer/page code remain byte-for-byte untouched.

## Artifacts

- `home-apps-layout.patch` — unified diff against decoded `660320` (5 modified files + 7 new smali classes).
- `check.py` — automated verifier against a round-trip decoded tree (and optional APK for DEX/alignment/ZIP checks), including strict ART wide-pair bytecode verification, SQLite3 migration, and 2-cycle restore tests.
