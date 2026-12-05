# iOS-Style Home Screen "Edit Pages" View (`660320`)

Cumulative patch built on `660318` (`SmartLauncher-SearchPolish.apk`; `660320` fixes an ART `VerifyError` in `SLEditPagesStore.captureThumb` from `660319`). Adds a Liquid Glass iOS-style Home Screen page-management overlay where users can inspect live page previews, hide/show pages, add blank pages, remove hidden pages with confirmation, and drag-and-drop reorder pages.

## Entry Points

1. **Long-press Home Search pill** (`SLDockSearchPill` `searchRow` → `SLEditPagesTrigger`).
2. **Long-press page indicator dots** (`SLPillDotsView`, `420ms` press when dots are visible, preserving tap-to-jump and canceling on move/detach).
3. **Home screen long-press menu → `"Page N"` card → `EditPages` (`ic_page`) button** (`La25;->J`, `p85.smali`, `d75.smali`).

## Design & Behavior

- **Frosted Wallpaper Backdrop:** Derived from `HomeScreen.L0`'s live wallpaper bitmap, heavily blurred via `RenderEffect.createBlurEffect` on Android 12+ (isolated in `SLEditPagesApi31`) with a multi-pass software box-blur fallback on API 24–30 and subtle frosted scrim.
- **Responsive Grid:** Centered scrollable 2-column grid in portrait (4 columns in landscape) with generous spacing and safe-area window insets (`SLEditPagesApi31`).
- **Page Cards (`SLEditPagesCardView`):** Rounded `24dp` (`SLEditPagesRoundOutline`) portrait cards showing scaled live thumbnails of each `WidgetPage` (with cached disk thumbnails in app cache for offscreen/hidden pages), framed with a specular translucent glass rim. Tapping a visible card commits changes and jumps straight to that page.
- **Visibility Toggle (`SLEditPagesToggleView`):** Centered `28dp` circular toggle inside a `44dp` hit target directly below each card — solid white circle with dark checkmark (`✓`) when visible, translucent frosted outline ring when hidden. Guards against hiding the last remaining visible page (shakes the toggle instead).
- **Remove Page Badge (`SLEditPagesMinusView`):** Circular minus (`−`) badge pinned to the top-left corner of unchecked/hidden cards (when more than one page exists). Tapping opens Smart Launcher's native confirmation dialog (`Lng` with `remove_widget_page` / `remove_widget_page_message` / `remove` / Cancel) before removing via `Lp45;->c` (`SLEditPagesDeleteTask`), shifting thumbnails and remaining screen indices, and keeping `defaultHomePage` valid.
- **Add Page Card (`SLEditPagesAddCardView`):** Dashed translucent `"+"` card appended at the end of the grid to add and focus a new blank page with spring entrance animation and smooth scroll into view.
- **Top-Right `"Done"` Pill:** Frosted warm-white pill rendered in `inter_medium` (`0x7f090017`, API 26+ guarded in `SLEditPagesApi31`) that commits order/visibility and animates out. Hardware/gesture Back (`KEYCODE_BACK` and `Lf75;->c()Z`) also dismisses cleanly.
- **Drag-and-Drop Reordering & Springs:** `220ms` long-press on a card picks it up with scale/elevation spring feedback (`SLEditPagesSpring`), live slot reflow, and edge auto-scroll. On commit, `SLEditPagesReorderSql` remaps `HomeItem.screen` atomically inside a Room write transaction (`Ljk2;->d`) using a two-phase negative offset (`-(newIdx + 1000)` → `newIdx`), updates `defaultHomePage` (`Lrb6`), and remaps cached thumbnails.
- **Persistence & Safe Pager Sync:** Hidden page indices and minimum page count are stored in `SharedPreferences("sl_edit_pages")`. Hooks in `w65.smali`, `st1.smali`, and `f75.smali` filter hidden pages out of `WidgetPager` (always preserving at least one visible page), map visible indicator dot counts and default home page index, restore saved page counts on attach, and resolve actual screen index inside `f75.t()`.

## DEX Budget

All 22 new classes (`ginlemon.flower.glass.SLEditPages*`) live in `classes.dex` (`40,337 / 65,536` methods). `smali_classes2/` receives only the single `SLEditPagesOverlay;->open(Lf75;)V` reference in `d75.smali`, keeping `classes2.dex` at `65,530 / 65,536` methods (`6` free).

## Artifacts

- `ios-edit-pages.patch` — unified diff against decoded `660318` (9 modified files + 22 new smali classes).
- `check.py` — automated verifier against a round-trip decoded tree (and optional APK for DEX/alignment checks).
