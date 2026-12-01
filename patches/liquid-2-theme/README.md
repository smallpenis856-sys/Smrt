# Liquid 2 Global Theme — Launcher OS Glass Port (`660313`)

Ports the liquid-glass pipeline from **Launcher OS 6.11.7** (`com.grice.easylauncher`, `710700`) into **Smart Launcher** (`SmartLauncher-FolderGlassPanelTest.apk`, `660312` -> `660313`) as a selectable Global Theme named **`Liquid 2`**, while keeping Smart Launcher's stock `Liquid Glass` theme completely intact.

## What Was Ported from Launcher OS (`com.grice.easylauncher`)

1. **AGSL Liquid Lens Refraction + Corner RGB Dispersion + Rim Shader (`SLLiquid2Shader.smali`)**
   - Ported from Launcher OS `jb7` / `oz2` (`refractionWithDispersionShaderString`) and `cd2` / `fd2` / `gd2` / `id2`:
     - **Circular-map lens profile (`Ljkb.F` / `edgeProfile = 0`):** `circleMap(x) = 1.0 - sqrt(1.0 - x*x)` with Fine Tune support for all three edge profiles (`LENS`, `SOFT_EDGE`, `SHARP_EDGE`).
     - **3D Radial Depth + Rounded-Rect SDF Normal (`depthEffect = 1.0`):** `safeNormalize(gradSdRoundedRect(...) + depthEffect * safeNormalize(centeredCoord))` with safe zero-length guards (`max(cornerCoord, 0.0001)`) and clamped sampling (`clamp(coord, 0.5, size)`).
     - **Corner-Weighted RGB Chromatic Dispersion:** `dispersionIntensity = chromaMag * ((centeredCoord.x * centeredCoord.y) / (halfSize.x * halfSize.y))` sampling red (`+dispersedCoord`), green (`0`), and blue (`-dispersedCoord`) channels along `d * normalizedGrad`.
     - **45° Directional + Ambient Glass Rim (`applyLauncherOsRim`):** `pow(|dot(grad, (0.7071, 0.7071))|, 1/highlightConcentration)` combined with `0.38` ambient rim across a `2.2px` smoothstep edge band.
2. **Launcher OS Blur, Vibrancy & Clear/Dark-Clear Tints (`SLLiquid2Theme.smali`)**
   - Ported from Launcher OS `aq5` / `xs5` (`lens = 0.50f`, `blur = 0.22f`), `bb2` presets, `cm4.k`, `rd0` (`saturation = 1.5f` -> Smart Launcher `blurVibrancy = 50`), and `ax` (`dark_clear` colors `#222224` / `#191A1C`):
     - `blurRadius = 6` (~`5.3dp` Launcher OS default blur), `blurVibrancy = 50` (`1.5x` wallpaper color saturation), `edgeProfile = LENS` (`Ljkb.F`), `refractionHeight = 16.0f` dp, `refractionAmount = 44.0f` dp, `chromaticAberration = 1.0f`, `strokeColor = 48% white`, adaptive light/dark wallpaper surface tints, and `Lnkb.k = true`.
3. **Global Theme Picker & Fine Tune Integration**
   - Added `Lzb6.K` (`LIQUID_2`, key `"liquid_2"`, ordinal `5`) and string resources `liquid_2` (`0x7f13085a`, `"Liquid 2"`) + `liquid_2_descr` (`0x7f13085b`).
   - Wired `Lkt2.a()`, `Lhr5.a0()`, `Lm5b.g()`, `Lm5b.i()`, `Lzq5.p()`, `Ll8b.invoke()`, `Lys8.invoke()`, `Lnkb` (`k:Z` flag preserved across `Lnkb.g()` Fine Tune copies), `Lt7b.C()`, and `Lzs0` (`<init>` + `b()`).
   - Every native `Lzs0` / `Ltq6` / Compose glass surface in Smart Launcher (Launcher surfaces, Widget surfaces, Dock/Drawer Search Pill, Folder Glass Panel, Tall Glass Clock, Icon Group widgets) automatically renders `Liquid 2` when selected.

## Rebuilding & Verifying

1. Decode `SmartLauncher-FolderGlassPanelTest.apk` (`660312`) with `apktool 2.9.3`:
   ```bash
   java -jar apktool_2.9.3.jar d -f SmartLauncher-FolderGlassPanelTest.apk -o /tmp/work/sl_dec
   ```
2. Apply the patch:
   ```bash
   python3 patches/liquid-2-theme/apply.py /tmp/work/sl_dec
   ```
3. Rebuild, 16 KiB-align, and sign (`v2` + `v3`):
   ```bash
   java -Xmx4g -jar apktool_2.9.3.jar b /tmp/work/sl_dec -o /tmp/work/sl_unsigned.apk
   python3 patches/all-apps-search/align_apk.py /tmp/work/sl_unsigned.apk /tmp/work/sl_aligned.apk
   java -jar apksigner.jar sign --ks .signing/test.jks --ks-key-alias launcher_test \
     --ks-pass pass:android --key-pass pass:android \
     --v1-signing-enabled true --v2-signing-enabled true --v3-signing-enabled true \
     --out SmartLauncher-FolderGlassPanelTest.apk /tmp/work/sl_aligned.apk
   ```
4. Run assert-based verification:
   ```bash
   python3 patches/liquid-2-theme/check.py SmartLauncher-FolderGlassPanelTest.apk
   ```

## Notes & Limitations

- Requires Android 13+ (API 33+) for `RuntimeShader` / AGSL (`Liquid 2` follows the same API 33+ gate as stock `Liquid Glass` and falls back cleanly on older Android versions).
- Verified statically via `apktool` rebuild, ZIP/16 KiB `.so` + 4-byte `resources.arsc` alignment checks, `apksigner verify` (v2 + v3), and `androguard` DEX bytecode inspection; not runtime-tested on a physical Android device in this environment.
