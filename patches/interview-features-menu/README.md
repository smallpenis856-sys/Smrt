# Interview Features Mod Settings Category & Sub-Screen

Built on top of `SmartLauncher-CleanSettings.apk` (`versionCode: 660311`, `6.6 build 026`), bumping `versionCode` to **`660312`**.

## Summary of Changes

Updated `LSLModSettings` (`smali_classes4/SLModSettings.smali` + `smali_classes4/SLModSettings$InterviewMenuClick.smali`) so all interview & WhatsApp Business workflow settings live inside a dedicated category and full-screen sub-page instead of being mixed into **Smart search** and **Today panel modules**:

### Main `Mod Settings` screen (`openControlCenter`)
- **Smart search** — kept `Home search pill size`; moved `WhatsApp Business Dialer` and `Default Country Code` out.
- **Today panel modules** — kept `Day Countdown`, `Namaz / Prayer Times Bar`, `Daily Progress Ring`, `PKR Expenses Micro-Log`, and `Namaz Timetable & City`; moved `Interviews & WhatsApp Business`, `10-Min Pre-Interview Alerts`, and `WA Message Templates` out.
- **Interview Features** *(new separate category)* — added hairline divider, section header **`Interview Features`**, and dedicated menu button **`Interview Features`** (`Open` pill, subtitle `"Interviews, alerts, WA Business dialer, country code & templates"`).

### Dedicated `Interview Features` screen (`openInterviewFeatures`)
Tapping the **Interview Features** menu button opens a native full-screen `Dialog` matching `Mod Settings` (light/dark palette, status/nav bar colors, `BackArrowView`, capsule switches, amber action pills), containing two grouped subsections reusing the existing listeners and `SLAgendaStore` keys:
1. **Interviews & alerts**
   - `Interviews & WhatsApp Business` toggle (`isShowInterviews` / `SLModSettings$14`)
   - `10-Min Pre-Interview Alerts` toggle (`isInterviewAlertsEnabled` / `SLModSettings$15`)
2. **WhatsApp Business & dialer**
   - `WhatsApp Business Dialer` toggle (`isSearchWaDialerEnabled` / `SLModSettings$9`)
   - `Default Country Code` action with live `+<code` badge update (`getDefaultCountryCode` / `SLModSettings$10`)
   - `WA Message Templates` action (`Open` / `SLModSettings$17`)

All existing `SharedPreferences` keys (`sl_mod_settings`, `sl_pill_settings`, `sl_agenda_panel_v1`, `sl_agenda_prefs_v1`) and `SLModBackupRestore` compatibility are preserved unchanged.

## Verification

```bash
python3 patches/interview-features-menu/check.py /path/to/decoded-apk
```

Also includes all prior `patches/clean-troubleshooting-hotkeys` removals.

## Output APK
- File: `SmartLauncher-InterviewFeatures.apk` (`23,621,579` B, `versionCode: 660312`)
- SHA-256: `dab6f55ff10ddac47f080fddca11c9936b298ebb692962d29ddbfce5be54c1b4`
- Signed with the same local test keystore (`CN=Launcher Test Build`, SHA-256 `7c4f53c042efc3875b9a27936dcc15d50b1addbfba76f966ad189c50b7db9f9f`, v2 + v3 verified) for in-place upgrade over `660311`.
