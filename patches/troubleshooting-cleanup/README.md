# Troubleshooting cleanup (660317)

Based on `SmartLauncher-NoRestartOption.apk` (660316). Apply `cleanup.patch` to its Apktool 2.9.3 decoded tree, set `versionCode` to 660317, then rebuild, align and sign.

Removes Frequently asked questions, Report Crash, Ask Community and Restore Smart Launcher; Restart Smart Launcher remains removed. The now-empty Help and Fixes headings are also removed. Reset default launcher is retained.

The specific click backends are removed as well: the Restart action no longer calls `System.exit`, the FAQ/Community URL intents and Restore reset-data confirmation are no-op paths, and Report Crash loses its launch action, app-graph binding and `ReportBugActivity` manifest registration. Shared crash detection and the independent RecoveryActivity safety flows are not deleted; the removed Troubleshooting entries can no longer invoke them.

`SmartLauncher-TroubleshootingClean.apk` was decoded and checked with `python3 patches/troubleshooting-cleanup/check.py <decoded-directory>`. Resources and unrelated DEX sources match the input; version 660317, APK alignment and v2/v3 signatures were verified. No Android device test was performed.

This uses the same local certificate as `SmartLauncher-NoRestartOption.apk` (SHA-256 `7cd3685dbabccc63d57502c20536be44394bc269caa75c4aa4d1d93dd0143c1f`), so it can update that build in place. Builds with a different certificate cannot be updated without uninstalling, which may erase launcher settings and data. Signing material is not committed.
