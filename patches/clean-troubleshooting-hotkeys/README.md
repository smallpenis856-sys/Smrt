# Remove Troubleshooting options, backend links, and Gestures Hot keys

Based on `SmartLauncher-BackupRestoreTest.apk` (660310). Apply `remove-troubleshooting-and-hotkeys.patch` to its Apktool 2.9.3 decoded tree, set `versionCode` to `660311` in `apktool.yml`, rebuild, align with `patches/all-apps-search/align_apk.py`, and sign with `apksigner` (producing `SmartLauncher-CleanSettings.apk`).

## Changes

- **Troubleshooting (`ms1.smali` `:pswitch_2`):** Removed `restartSL` (Restart Smart Launcher), `faq` (Frequently asked questions), `report_bug` (Report Crash), `community` (Ask the community), `restoreSL` (Restore Smart Launcher), and the now-empty `help` and `fixes` dividers. Retained `resetDefaultLauncher` (Reset default launcher).
- **Troubleshooting brick menu subtitle (`pw0.smali`):** Changed `0x7f130161` (`"Restart, FAQ, report a problem"`) to `0x7f130679` (`"Reset default launcher"`, localized across existing translations).
- **Removed backend links & handlers:**
  - `xy3.smali`: stubbed `:pswitch_0` (`https://www.reddit.com/r/smartlauncher`), `:pswitch_1` (`https://www.smartlauncher.net/faq/`), and `:pswitch_2` (reset confirmation dialog / `clearApplicationUserData` trigger).
  - `j6a.smali`: stubbed `:pswitch_e` (`System.exit(0)` for `restartSL`).
  - `f5.smali`: stubbed default branch (case `2`, launching `ReportBugActivity`).
  - `ReportBugActivity.smali` & `r8.smali`: removed `team+bugreport@smartlauncher.net` (`ACTION_SEND`) and `mailto:support@smartlauncher.net` email client query; `ReportBugActivity.onCreate` finishes immediately.
  - `ExportedActivities$LaunchFAQ.smali`: removed `https://docs.smartlauncher.net/` and `ACTION_VIEW`; `onCreate` finishes immediately.
  - `AndroidManifest.xml` & `res/xml/shortcuts.xml`: removed `ReportBugActivity`, `ExportedActivities$LaunchFAQ`, and the `faq` launcher shortcut.
- **Gestures → Hot keys:**
  - `ms1.smali`: removed the `Hot keys` (`Lz4a;->P`, `0x7f130366`) row while preserving `const/16 v5, 0x8` for following items.
  - `l6a.smali`: `:pswitch_0` returns an empty `LinkedList`.
  - `nv0.smali` & `HomeScreen.smali`: disabled runtime hotkey handlers `o0` (`BACK_LONG_PRESS`), `p0` (`HOME_BUTTON_DOUBLE_PRESS`), and `q0` (`HOME_BUTTON_WHEN_FOREGROUND`), and let `onKeyLongPress` delegate directly to `super`.
  - `en9.smali`, `d6a.smali`, `uo8.smali`, `mf5.smali`, `z18.smali`, `res/values/strings.xml`: removed `0x7f130366` from settings search keywords, replaced `0x7f130325` (`"Gestures and hot keys"`) with `0x7f130328` (`"Gestures"`), and updated English `brick_menu_gestures_description` to `"Double tap, swipes"`.

## Signing note

`SmartLauncher-CleanSettings.apk` was signed with a newly generated local RSA-2048 key (`CN=Launcher Test Build`, SHA-256 `7c4f53c042efc3875b9a27936dcc15d50b1addbfba76f966ad189c50b7db9f9f`) because the base build's private key is not stored in this repo. It cannot update the prior APK in place; back up settings before uninstalling the old build. The temporary keystore is kept outside the repo and not committed.

## Verification

Decoded rebuilt APK and checked via `python3 patches/clean-troubleshooting-hotkeys/check.py <decoded_dir>`, `align_apk.py`, and `apksigner verify --verbose` (v2/v3 verified). Not tested on a live Android device/emulator.
