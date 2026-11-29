# Skyline and Tall Glass only (660302)

Starting from `SmartLauncher-TallGlassClock.apk` (660301), apply both patches, change versionCode to 660302, rebuild, align and sign. Glass Finish exposes only Skyline (3) and Tall Glass (6). Saved removed/invalid styles are rendered as Skyline; loading does not overwrite the old preference, and selecting one of the two saves it normally. Other finish rendering code remains in the APK but is inaccessible through the clock selector or style setter.

The clock's default time format is 12-hour when no format was saved. An explicitly saved Auto or 24-hour setting is preserved; changing the default does not reset existing user choices. Other clock settings and home search pill remain unchanged.

Signed-APK decode checks cover both selector values, fallback logic, the 12-hour default and prior search label; v2/v3 signatures and alignment passed. No device or emulator was available for a settings, upgrade, live preview or time-format test. The APK has the same local signing certificate as 660301.
