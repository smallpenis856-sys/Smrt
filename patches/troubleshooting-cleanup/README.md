# Latest icon-pack-isolated folders + Troubleshooting cleanup hotfix (660319)

Base: `SmartLauncher-FolderGlassPanelTest.apk` (660316) from GitHub commit `0a0be2e3ee1211f849ca11840caa36a55a4a888d` on `arena/9d99a432-smrt`. That post-merge commit contains the latest folder icon-pack isolation changes.

Apply `patches/remove-restart-launcher/remove-restart-option.patch` first and then `cleanup.patch` to the base's Apktool 2.9.3 decoded tree. Set `versionCode` to 660319, rebuild, align and sign.

Removes Frequently asked questions, Report Crash, Ask Community, Restore Smart Launcher and Restart Smart Launcher, plus the empty Help and Fixes headings. Reset default launcher is retained. Their specific click actions are disabled: Restart no longer calls `System.exit`; FAQ/Community URL intents and Restore reset-data confirmation are no-op paths; Report Crash's Troubleshooting launch action is a no-op.

**Crash-risk hotfix:** 660318 also removed ReportBugActivity's manifest and app-graph registration. Those unrelated startup/runtime registrations are restored in 660319. Only the four Troubleshooting smali files and version differ from the original 660316 folders code; ReportBugActivity remains registered but cannot be launched from the removed Troubleshooting entry. Shared crash detection and RecoveryActivity safety flows are unchanged.

The latest folder implementation is retained, including icon-pack isolation, folder cache changes, `SLFolderGlassPanel`, `SLFolderBackdropDrawable`, expanded-folder layouts and related modified classes. The rebuilt APK was decoded and checked with `python3 patches/troubleshooting-cleanup/check.py <decoded-directory> 660319`; resources, unrelated DEX sources, alignment and v2/v3 signatures were verified. No Android device test was available, so the crash fix still needs confirmation on the affected device.

`SmartLauncher-TroubleshootingClean.apk` uses the same local certificate as the previous cleanup builds (SHA-256 `7cd3685dbabccc63d57502c20536be44394bc269caa75c4aa4d1d93dd0143c1f`) and can update them directly. The original GitHub 660316 folders APK uses a different certificate whose private key is unavailable; updating that installation requires uninstalling, which may erase launcher settings and data. Back up first. Signing material is not committed.
