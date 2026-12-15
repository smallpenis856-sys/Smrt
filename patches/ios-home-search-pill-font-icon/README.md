# iOS Home Search Pill Font & Magnifying Glass (`660316`)

Cumulative resource-only patch on top of `SmartLauncher-SearchPolish.apk` (`660315`, updated in place in `SmartLauncher-SearchPolish.apk` to stay under the repository snapshot size budget; `660315` remains preserved in git history at commit `6a43b78`).

Matches the **font** and **magnifying glass icon** of the Home Screen Search Pill (`SLDockSearchPill`) to the iOS Home Screen `"Search"` pill reference screenshot **without modifying the pill background, shape, or size presets**.

## Changes (`660315` → `660316`)

1. **Font (`res/font/inter_medium.ttf`, `0x7f090017`)**
   - Bundled **Inter Medium (500)** v4.001 Latin subset (`66,692` B, `sha256: ec2687752ce1665c96529826f8b7ec131aedaf7dc683c02945eb01e70ad168f2`), converted from `@fontsource/inter@5.3.0` (`inter-latin-500-normal.woff2`), licensed under **SIL OFL 1.1** (see `OFL-1.1.txt`).
   - Recommended non-Apple visual match for SF Pro Text Medium per `.claude/skills/apple-liquid-glass/references/typography.md` (double-story `a`, round `e`/`c`, matched x-height `0.75 × capHeight`, stroke weight `~13%` of cap-height).
   - Balanced vertical metrics (`(hhea.ascent + hhea.descent) / 2 == sCapHeight / 2 == 745/2048`), giving `0.00 dp` vertical centering offset with `android:includeFontPadding="false"`.
   - Non-Latin locales automatically fall back per-glyph to Android's system font.

2. **Magnifying Glass (`res/drawable/ic_home_pill_search.xml`, `0x7f08003a`)**
   - Two-path vector matching Apple SF Symbols `magnifyingglass` Medium proportions measured from the reference pill (`79.4%` outer lens diameter, `20.6%` stubby 45° rounded handle):
     - Lens circle: `cx=9.75, cy=9.75, r=7.05`, `strokeWidth="2.75"` (outer diameter `79.0%` of total span).
     - Handle: `(15.25, 15.25) → (21.15, 21.15)`, `strokeWidth="3.0"`, `strokeLineCap="round"` (start cap buried inside lens stroke ring with no inward bleed; outer protrusion `21.0%` of total span).

3. **Layout (`res/layout/home_panel.xml`)**
   - `<ImageView>`: `10.5dip × 10.5dip` (drawn span `9.33 dp` ≈ `capHeight` `9.46 dp`, matching the `1:1` reference ratio), `tint="#fff5f1ed"`.
   - `<TextView>`: `13.0sp`, `android:fontFamily="@font/inter_medium"` + `app:fontFamily="@font/inter_medium"` (API 24–36 compatibility), `letterSpacing="-0.01"`, `includeFontPadding="false"`, `layout_marginStart="3.5dip"` (visible edge-to-edge gap `4.75 dp` = `0.502 × capHeight`, matching reference `0.500`), `textColor="#fff5f1ed"`.
   - `<SLDockSearchPill>`, `SLDockSearchPill.smali`, `q33.smali`, `home_search_pill_surface`, and `home_search_pill_dim` are **completely untouched** (zero smali changes).

## Artifact & Signing

- File: `SmartLauncher-SearchPolish.apk` (`23,527,614` B, `versionCode 660316`, `versionName 6.6 build 026`)
- APK SHA-256: `cd36974e8d1e615f9cb8a65e5786c533cae6719c86e4c96b4f5ca977e346304a`
- Signing: APK Signature Scheme **v2 + v3** (v1 disabled), freshly generated ephemeral RSA-2048 keystore (`SHA-256: 4e828b5ebfeda9d4671d71f328c0e4b60669c179a5c5f34e43d484d6a6481f6d`) because the sandbox restart cleared the previous `/tmp` keystore. Back up settings and uninstall any older test build before installing.

## Verification

```bash
python3 patches/ios-home-search-pill-font-icon/check.py /tmp/verify6
```
