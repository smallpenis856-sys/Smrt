# Independent All Apps search surface (660308)

Based on `SmartLauncher-ClockResponsiveTilt.apk` (660307). Apply `drawer.patch` to a decoded APK, set versionCode to 660308, rebuild, align and sign.

The drawer and active search surface no longer create the dock `q33` view or copy the home search widget's ViewModel, appearance, glass strength or enable flag. Their own already-present `SearchBarWidget` remains visible and uses its own default widget state and the launcher's native theme; the existing home theme callback refreshes the widget. Search layout, search/microphone behavior, home pill and clock were not changed. This removes the dock-specific shading, but the built-in widget does not capture and blur the live scrolling app icons behind it; exact per-pixel matching to the drawer background is not guaranteed.

`check.py` confirms native widget and theme routing on a decoded signed APK; signature v2/v3 and alignment passed. No device/emulator was available to test glass appearance, contrast, theme changes, search or keyboard interaction.

**Signing incompatibility:** the 660307 private key was unavailable in this workspace, so the supplied APK is signed with a new certificate `517f31d860bfe7cf910ac13ff185ea22536a778052e15cce2b327f6d79626f73` rather than the 660307 certificate `abce463834f19c7dcf982396f06f3807f99bb321b1684d69d273875904df0676`. Android will reject an in-place update. Uninstalling the old app can erase its data and settings; verify a backup first. The old-key-signed APK can alternatively be rebuilt from this patch by whoever retains that key. Signing keys are not included in Git.
