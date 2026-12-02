# Latest folders + startup-safe Troubleshooting UI cleanup (660320)

Base: `SmartLauncher-FolderGlassPanelTest.apk` (660316) from GitHub commit `0a0be2e3ee1211f849ca11840caa36a55a4a888d` on `arena/9d99a432-smrt`, containing the latest folder icon-pack isolation changes.

Apply `patches/remove-restart-launcher/remove-restart-option.patch` first and then `cleanup.patch` to the base's Apktool 2.9.3 decoded tree. Set `versionCode` to 660320, rebuild, align and sign.

Removes Frequently asked questions, Report Crash, Ask Community, Restore Smart Launcher and Restart Smart Launcher, plus the empty Help and Fixes headings. Reset default launcher is retained.

**Startup-crash isolation:** the user reported that both 660318 and 660319 crash while opening the app. All non-UI backend edits are therefore reverted in 660320. Only `smali_classes2/ms1.smali` and the version differ from the original 660316 folders code. The removed entries have no UI from which to invoke their original backends, but those backends are intentionally still present. This is a diagnostic/stability build, not a claim that backend code was deleted.

The latest folder implementation is retained, including icon-pack isolation, folder cache changes, `SLFolderGlassPanel`, `SLFolderBackdropDrawable`, expanded-folder layouts and related modified classes. The rebuilt APK was decoded and checked with `python3 patches/troubleshooting-cleanup/check.py <decoded-directory> 660320`; resources, all non-UI DEX sources, alignment and v2/v3 signatures were verified. No Android device test was available. If this startup-safe build also crashes, the next required diagnostic is the device logcat/fatal exception rather than another speculative patch.

`SmartLauncher-TroubleshootingClean.apk` uses the same local certificate as the previous cleanup builds (SHA-256 `7cd3685dbabccc63d57502c20536be44394bc269caa75c4aa4d1d93dd0143c1f`) and can update them directly. The original GitHub 660316 folders APK uses a different certificate whose private key is unavailable; updating that installation requires uninstalling, which may erase launcher settings and data. Back up first. Signing material is not committed.
