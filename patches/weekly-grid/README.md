# Weekly Schedule List grid (660325)

This patch replaces the selected-date-only Schedule List rows with a compact Monday–Sunday grid: date headers, stacked color-coded event chips, and horizontally spanning bars for multi-day system-calendar events. It keeps the existing panel header, countdown/prayer content, background and outer styling, add row, interview and expense sections, permission footer, and progress ring. The old duplicate week strip is hidden.

## Existing item paths

- Tapping a date header uses the existing `SLAgendaPanel$4` listener to change the selected date.
- Tapping a chip uses the existing `SLAgendaPanel$8` path: user items open the app's edit flow, while system-calendar items open the corresponding calendar event.
- The compact completion mark appears only on user items that already use the app's completion control (`type == 2`). It uses `SLAgendaPanel$7` and `SLAgendaStore.toggleCompleted()` so completion is persisted through the app's existing item store. System-calendar events remain read-only.
- The store now reads calendar instance end times to identify multi-day events and populate the chip's time range. It does not write to the Android calendar provider.

## Apply and assemble

Use the **660325** target APK, `SmartLauncher-SearchPolish (9).apk`, and Apktool 2.9.3. The target's full resource rebuild is not compatible with this Apktool version; decode with `-r` because this patch changes smali only.

```sh
java -Xmx2g -jar apktool.jar d -f -r 'SmartLauncher-SearchPolish (9).apk' -o /tmp/weekly-grid
python3 patches/weekly-grid/apply.py /tmp/weekly-grid
java -Xmx2g -jar apktool.jar b /tmp/weekly-grid -o /tmp/weekly-grid-unsigned.apk
```

The source APK is left untouched. The replacement files are for `smali_classes4`.

## Signed fresh-install build

`SmartLauncher-SearchPolish-660325-weekly-grid-fresh-signed.apk` is signed with a newly generated, unofficial key. It is intended for a clean/fresh install only; Android will reject it as an update over the official Smart Launcher because its signing certificate differs. Uninstalling the official app can erase its data and settings. The matching password-protected keystore is provided separately and is deliberately not committed to GitHub; keep it secure if you want future builds signed with this same key.

## Verification status

The patched tree assembled with Apktool 2.9.3. All four DEX files parsed with Androguard, APK ZIP integrity passed, and `apksigner` verified the fresh-install APK with v2 and v3 signatures. This is static/build verification only: no Android runtime, visual, or device/install test was available. The original official signing key was not available.
