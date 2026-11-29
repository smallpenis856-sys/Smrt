# Tall Glass date in native glass (660306)

Based on `SmartLauncher-DrawerNativeGlass.apk` (660305). Apply `date.patch` to its Apktool 2.9.3 decoded tree, bump versionCode to 660306, build, align and sign.

For the Tall Glass style, the day/date/month text path is clipped to the same native theme renderer used for the digits. Position, font, date toggle and other styles are unchanged. The settings preview and an unavailable renderer keep the original text. The tilt effect remains on the digits; the date stays stationary.

`check.py <decoded-apk>` verifies the date routing, shared native renderer, fallback and version. APK alignment and v2/v3 signing pass. The previous signing key was unavailable in this environment: this APK is signed by a **different certificate**, SHA-256 `abce463834f19c7dcf982396f06f3807f99bb321b1684d69d273875904df0676`, and cannot update 660305 in place. Uninstalling the existing app can erase launcher settings and data; back up and verify the backup first. The original certificate was `d6d7b0d4330c5dca0da1beed0923fb0131fe0172275f80ad62e3c8305978b2dc`. Signing keys are not included in the repository.

No device/emulator test was available; date alignment, readability and live glass rendering need hardware verification. The separate settings preview will not show the live native glass.
