# Remove Restart Smart Launcher from Troubleshooting (660316)

Based on `SmartLauncher-LiquidGlassFolders.apk`. Apply `remove-restart-option.patch` to its Apktool 2.9.3 decoded tree, set `versionCode` to 660316, then rebuild, align and sign.

The Troubleshooting list no longer constructs or displays its `restartSL` entry. Reset default launcher, FAQ, Report bug, Community and Restore remain. The separate recovery screen and internal restart resources/actions are unchanged.

`SmartLauncher-NoRestartOption.apk` was decoded and checked with `python3 patches/remove-restart-launcher/check.py <decoded-directory>`. Only `smali_classes2/ms1.smali` differs from the input code; version 660316, APK alignment and v2/v3 signatures were verified. No Android device test was performed.

The input signing key was unavailable. This APK uses a new local certificate (SHA-256 `7cd3685dbabccc63d57502c20536be44394bc269caa75c4aa4d1d93dd0143c1f`), not the input certificate (`1d142f83e0f7234ce5259fb0a49471169b3d20fbf9be34d60b3ce0562d2d4de2`), so Android cannot install it as an in-place update. Uninstalling the existing launcher may erase its settings and data; back up first. Signing material is not committed.
