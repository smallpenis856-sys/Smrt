# Closed Folder Liquid Glass Tiles (`folder-closed-glass`)

Brings iOS 26-inspired live Liquid Glass squircle tiles to closed folder icons across the Home grid, Dock / Icon Group widgets, and App Drawer, matching the expanded `SLFolderGlassPanel` popup (`folder-native-glass`) and 3x3 preview grid (`folder-preview-grid`).

## What Changed

1. **`Lginlemon/flower/glass/SLFolderTileGlass;` (`smali_classes4/ginlemon/flower/glass/SLFolderTileGlass.smali`)**
   - Attaches a live `Ltq6` wallpaper surface restricted via `Ltq6.L` (`subRect`) to the exact folder tile bounds inside the host view, tracking screen-space movement automatically via `Li61` (`OnPreDrawListener`) and `ViewPager` page-scroll callbacks.
   - Upgrades any available blurred wallpaper (`Lr5a.m` / `Lr5a.l`) — or lazily downscales and blurs raw wallpaper `Lr5a.o` via `Llm5.b(...)` when the active theme is non-glass (`Lmkb` / `Lokb`) — into a real `Lnkb` + `Lzs0` AGSL `RuntimeShader` liquid-glass lens (`Ljkb.F`, `edgeWidth=10dp`, `refraction=18dp`, `aberration=0.8`) on Android 13+ (`SDK_INT >= 33`), with `Lkkb` bitmap-shader fallback on older API levels.
   - Clips and strokes the exact active Smart Launcher icon shape path (`Lcf5.c()` on Home, `Lcf5.b()` in Drawer, scaled by `Lnv0.e0().i` to match `Lrh.b`) with exterior-clipped drop shadow (`Region$Op.DIFFERENCE`), subtle milky frost glaze, top-half glass sheen, and a 4-stop diagonal top-left / bottom-right specular rim.
   - **Drag-and-Drop / Software-Canvas Safety (`660314`):** Guards `RuntimeShader` (`Lzs0.e`) drawing behind `Canvas.isHardwareAccelerated() && hostView.isShown()` and falls back to a software-safe translucent frosted gradient (`dragGlassPaint`) whenever Smart Launcher captures drag shadow bitmaps onto a software `Canvas` (`q1.smali`, `DndLayer` / `nv0.Q`, `xr9`, `DragShadowBuilder`), preventing `IllegalArgumentException: Software rendering doesn't support RuntimeShader` during long-press and folder dragging. Also added `isHardwareAccelerated()` + `try/catch` guards to `SLFolderGlassPanel` and `SLGlassClockView`.

2. **Home Screen, Dock & Icon Group Folders (`Ltj4`, `LaunchableView`, `Lxva`, `Ltg5`, `IconGroupWidget`)**
   - Added `Ltj4.<init>(Context)` and hooked `dispatchDraw`, `onAttachedToWindow`, `onDetachedFromWindow`, `b(Lp7b)`, `s(F, Drawable)`, and `onSizeChanged` so closed folder tiles render live wallpaper glass directly behind the 3x3 mini-icon grid (unless a custom per-folder background color `Lt86.I` is set).
   - Forwarded theme updates in `IconGroupWidget.b(Lp7b)` to child `LaunchableView` instances.

3. **App Drawer Folders (`DrawerItemView`, `Lqd3`, `Lnnc.q`)**
   - Added `Lqd3.h` (`isDefaultGlassFolder`) populated in `Lnnc.q` when `Lhd3` is an `Lmj4` without a custom `S` (`folderColor`), and rendered `SLFolderTileGlass` behind the top compound drawable in `DrawerItemView.onDraw`.

4. **Transparent Plate & Inset 3x3 Mini-Icons (`Ld`, `Lrh`, `Llj4`, `Lsu0.b0`, `Lt86.c`, `Lhd3.c`)**
   - Omitted opaque solid white/black folder plates (`b = 0` when `Ldj4.i == null`) in `Ld` and `Lrh.b`, inset the 3x3 mini-icon grid (`Lrh.h = 0.17f`, `Llj4.a()` `d = 0.85f`, `Lsu0.b0` `0.274f`), and bumped folder disk-cache filenames (`ic_fg2_*`) so cached opaque folder PNGs refresh automatically on install.
