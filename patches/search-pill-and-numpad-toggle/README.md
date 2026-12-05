# Home Search Pill Polish & Search Bar Numeric Keypad Toggle (`660315`)

Cumulative patch on top of `SmartLauncher-LiquidGlassOnly.apk` (`versionCode: 660314`, bumping to `660315`), producing `SmartLauncher-SearchPolish.apk`.

## Changes

### Part 1 — Home Search Pill (`ic_home_pill_search.xml` & `home_panel.xml`)
- **`res/drawable/ic_home_pill_search.xml`:** Refined the 24×24 magnifier vector (`cx=10.3, cy=10.3, r=6.6`, handle `(15.0,15.0)→(20.3,20.3)`, `strokeWidth="2.1"`, round cap/join) with exact outer bounds `[2.65, 21.35]` centered at `(12.0, 12.0)`.
- **`res/layout/home_panel.xml`:**
  - Reduced the pill magnifying glass `ImageView` from `14.0dip` → **`11.0dip`** (`scaleType="fitCenter"`, `layout_gravity="center_vertical"`). Optical drawn span drops from `11.9dp` → `8.6dp` (~28% smaller/cleaner), with stroke weight matching `14sp` Roboto Medium.
  - Balanced label `TextView` from `15.0sp` → **`14.0sp`** for cleaner fit across all 4 `SLDockSearchPill` sizes (including Extra Small `72×28dp` and Small `80×32dp`).
  - Removed the legacy `android:translationY="-1.0dip"` offset hack, enabled **`android:includeFontPadding="false"`** and `android:gravity="center"` / `android:layout_gravity="center_vertical"` on the label, and added `android:baselineAligned="false"` plus symmetrical `6.0dip` horizontal padding on the `LinearLayout` so icon and text sit optically centered horizontally and vertically.

### Part 2 — Search Bar Numeric Keypad (`123`) Toggle
- **`res/drawable/ic_search_numpad.xml` (`0x7f080463`):** Clean 10-dot (3×3 + `0`) monochrome dialpad/numpad vector icon centered at `(12.0, 12.0)`.
- **`res/drawable/ic_search_keyboard_outline.xml` (`0x7f080464`):** Matching outline keyboard icon (`strokeWidth="1.7"`) displayed while numeric mode is active so tapping again returns to ABC/QWERTY.
- **`res/layout/search_panel.xml`, `res/values/ids.xml`, `res/values/public.xml`:**
  - Added `<ImageButton android:id="@id/active_search_numpad" android:tag="active_search_numpad" />` (`38×40dp`, `22dp` icon, borderless ripple press state) right between `clear_button` (`⊗`) and `active_search_mic` (`🎤`), keeping both Clear and Voice search fully functional and keeping the numpad toggle visible even before text is typed.
  - Tightened `clear_button` (`36×40dp`) and `active_search_mic` (`40×40dp`, same `22dp` icon) and increased `searchEditText`/`ghostText` `paddingEnd` from `100.0dip` → `124.0dip` to avoid text overlap.
- **`smali/ginlemon/flower/glass/SLDrawerSearchLayout.smali`:** Added `active_search_numpad` to `updateIconTints()` so it dynamically adapts to the Liquid Glass wallpaper contrast color (`Lgkb;->a`).
- **`smali/ginlemon/flower/glass/SLSearchNumpadToggle.smali` & `smali/ginlemon/flower/searchPanel/SearchPanel.smali`:**
  - Tapping switches `searchEditText` via **`setRawInputType(0x3002)`** (`TYPE_CLASS_NUMBER | TYPE_NUMBER_FLAG_SIGNED | TYPE_NUMBER_FLAG_DECIMAL`) + `InputMethodManager.restartInput()` + `showSoftInput()`, preserving cursor selection, existing typed text, math operators (`+ - * / % =`), and letter typing if the user switches back via the IME's own `ABC` key (because `setRawInputType` keeps `TextKeyListener` intact).
  - Tapping again restores the original text `inputType`; closing `SearchPanel` (`y()`) automatically resets back to QWERTY text mode and restores `ic_search_numpad`.

## Verification
- Built with Apktool 2.9.3, aligned with `patches/all-apps-search/align_apk.py`, signed (v2 + v3) with the local test keystore (`CN=Launcher Test Build`, SHA-256 `7c4f53c042efc3875b9a27936dcc15d50b1addbfba76f966ad189c50b7db9f9f`).
- Round-trip decoded to `/tmp/verify5` and verified against `check.py` plus all prior cumulative checks (`liquid-glass-only-and-clock-cleanup`, `streamlined-onboarding`, `interview-features-menu`, `clean-troubleshooting-hotkeys`, `home-search-extra-small`, `n90.smali` / `SearchPanel.R` invariants, uncompressed `resources.arsc`, 4/4096-byte ZIP alignment, and v2/v3 signatures).
- Not tested on a physical Android device or emulator (static bytecode/layout & signature checks only).
