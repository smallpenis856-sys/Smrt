# Remove privacy telemetry options

Based on `SmartLauncher-AllAppsSearch-NoFlash.apk` (660288). Apply `remove-telemetry-options.patch` to its Apktool 2.9.3 decoded tree, set `versionCode` to 660289, rebuild, align and sign. The security/privacy list retains its first seven entries; the empty telemetry heading and the two switches are removed.

This is a UI-only change: it does not disable analytics or crash reporting, change their saved values, or remove related data collection code. Do not interpret the absent switches as privacy protection.

`SmartLauncher-PrivacyOptionsRemoved.apk` was signed with a newly generated local key because the prior build's key was unavailable. It cannot update the prior APK in place; uninstalling the old app may erase launcher data. Back up first. The temporary signing key is not included, so future builds require a new key or the original key.

The rebuilt APK was decoded and checked for the seven retained entries, the absence of both option IDs and the telemetry heading, and version 660289. Its v2/v3 signature and alignment were verified. No Android device or emulator test was performed.
