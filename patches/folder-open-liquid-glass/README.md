# Open-Folder iOS 26 Liquid Glass Redesign & Icon-Pack Folder Isolation (`660316`)

Implements the iOS 26 Liquid Glass expanded-folder design (following `.claude/skills/apple-liquid-glass/SKILL.md`) for **opened folders ONLY** (both Home Screen and App Drawer folders), while keeping closed/outer folder tiles in their stock Smart Launcher appearance and isolating folders from third-party icon packs.

## Key Changes

1. **Closed/Outer Folders Reverted to Stock**
   - Removed `SLFolderTileGlass` and reverted all 16 outer-folder hooks (`LaunchableView`, `tj4`, `xva`, `tg5`, `IconGroupWidget`, `qd3`, `nnc`, `DrawerItemView`, `d`, `rh`, `lj4`, `su0`, `of3`, `b85`, `t86`, `hd3`) so closed folders on the Home Screen, Dock, Icon Group widgets, and App Drawer remain normal.

2. **Icon-Pack Isolation for Folders (`d.smali`, `a60.smali`, `ym3.smali`, `z15.smali`, `km9.smali`, `mn2.smali`)**
   - Prevents applied icon packs (Apex/ADW icon packs via `La60`, Icon Pack Studio via `Ld` `a=3` / `Lef0`, `:FOLDER` special category overrides via `Lz15(true)` and `Lkm9`, and `Lym3`) from replacing, masking, or theming folder containers (`Ldj4` / `:FOLDER`).
   - App icons (including the mini app icons previewed inside folders) still update with the applied icon pack, while folder containers always keep Smart Launcher's native folder rendering (`Ld(2)` / `Lrh` / `Llj4` and `Lz15(false)` for empty folders).
   - Bumped icon disk cache paths (`icons/home/cache_v2`, `icons/drawer/cache_v2` in `mn2.smali`) so any previously cached icon-pack-themed folder bitmaps are invalidated immediately on upgrade.

3. **iOS 26 Expanded Folder Layout (`immersive_folder.xml`, `folder_item_view.xml`, `cn5.smali`, `xm5.smali`, `h93.smali`, `v25.smali`, `o65.smali`)**
   - Unconditionally uses the immersive folder popup (`Lxm5` / `Lcn5`) when opening folders from either Home Screen (`v25`) or App Drawer (`h93`), hiding the compact-vs-immersive toggle (`o65`).
   - **Floating Title Header:** Large bold (`30sp`) white folder title (`#FFFFFFFF` with subtle text shadow) and `+` add button (`#FFFFFFFF`) sit outside and directly above the rounded Liquid Glass card inside `@id/folderSpace`, animating smoothly together with `ImmersivePopupAnimator` (`Lpl`) and preserving tap-outside-to-dismiss.
   - **3-Column Spacious Grid:** Configured `Lcn5.M()` to 3 columns (`v2 = 3`) with generous cell width (`max(iconDp + spacing, 93dp)`), `20dp` horizontal card padding, `18dp` vertical item spacing, subtle translucent white scrollbar (`0x44FFFFFF`), and crisp white app labels with subtle drop shadow (`>=4.5:1` contrast).

3. **Authentic Apple Liquid Glass Material (`SLFolderGlassPanel.smali` & `SLFolderBackdropDrawable.smali` in `smali_classes4`)**
   - **Full-Screen Blurred Backdrop:** `SLFolderBackdropDrawable` attaches to `Lcn5` to render a full-screen untinted blurred wallpaper (`r=22` on downscaled `Lr5a.o` with `currentWallpaper.png` / `WallpaperManager` fallbacks) + subtle `0x22000000` atmospheric wash synced with open/close alpha, plus hardware `RenderEffect.createBlurEffect` (`18dp`) on `HomeScreen.M` (`Lf58`) on Android 12+ (`SDK_INT >= 31`).
   - **Refractive Convex Lens Card:** `36dp` rounded card (`SLFolderGlassPanel`, `@id/card`) using AGSL `Lnkb` (`Ljkb.F` quarter-circle convex `LENS`, `refractionHeight = 24dp`, `refractionAmount = 32dp`, `chromaticAberration = 0.65f` 7-tap spectral dispersion) on Android 13+ (`SDK_INT >= 33`), `Lkkb` blurred wallpaper shader fallback on API 24–32, software-canvas fallback guard (`Canvas.isHardwareAccelerated()`), airy multi-stop frost & top-left sheen gradients, 4-stop diagonal specular rim + inner hairline, and exterior-clipped (`Region$Op.DIFFERENCE`) ambient drop shadow.
