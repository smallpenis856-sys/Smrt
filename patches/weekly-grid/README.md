# Weekly Schedule List grid (660325)

This patch replaces the selected-date-only Schedule List rows with a Monday–Friday grid: five date columns, stacked color-coded event chips, and horizontally spanning bars for multi-day system-calendar events clipped to the workweek. Header/date text, event-chip text, padding, and spacing are slightly enlarged for a roomier, easier-to-read grid. The daily progress ring and its label are removed. The existing panel header, countdown/prayer content, background and outer styling, add row, interview and expense sections, and permission footer remain. The old duplicate week strip is hidden.

## Existing item paths

- Tapping a date header uses the existing `SLAgendaPanel$4` listener to change the selected date.
- Tapping a chip uses the existing `SLAgendaPanel$8` path: user items open the app's edit flow, while system-calendar items open the corresponding calendar event.
- The compact completion mark appears only on user items that already use the app's completion control (`type == 2`). It uses `SLAgendaPanel$7` and `SLAgendaStore.toggleCompleted()` so completion is persisted through the app's existing item store. System-calendar events remain read-only.
- The store reads calendar instances from Android's `CalendarContract` provider, including Google calendars that are synced to the device. It reads event end times to identify multi-day events and populate the chip's time range; it does not write to the provider.

## Google Calendar sync

Google Calendar events appear here when the Google account's Calendar sync is enabled on Android, the calendar is visible, and this app has Calendar read permission. The always-visible footer requests permission when needed or re-queries the current week when tapped. That refresh reads the device calendar provider; it does not force a Google cloud sync or use a separate Google OAuth/API connection. If events are missing, check Android Settings → Accounts → Google → Account sync → Calendar, Google Calendar's calendar visibility, and the app's Calendar permission.

## Apply and assemble

Use the **660325** target APK, `SmartLauncher-SearchPolish (9).apk`, and Apktool 2.9.3. The target's full resource rebuild is not compatible with this Apktool version; decode with `-r` because this patch changes smali only.

```sh
java -Xmx2g -jar apktool.jar d -f -r 'SmartLauncher-SearchPolish (9).apk' -o /tmp/weekly-grid
python3 patches/weekly-grid/apply.py /tmp/weekly-grid
python3 patches/weekly-grid/check_calendar_sync.py
java -Xmx2g -jar apktool.jar b /tmp/weekly-grid -o /tmp/weekly-grid-unsigned.apk
```

The source APK is left untouched. The replacement files are for `smali_classes4`.

## Signed build

`SmartLauncher-SearchPolish-660325-weekly-grid-workweek-larger-signed.apk` is the roomier Monday–Friday build with the calendar refresh flow, signed with the same newly generated, unofficial key as the prior fresh-install build. It is signature-compatible with that modified build, but Android will reject it as an update over the official Smart Launcher because its signing certificate differs. Uninstalling the official app can erase its data and settings. The matching password-protected keystore is provided separately and is deliberately not committed to GitHub; keep it secure for future builds signed with this key.

## Verification status

The patched tree assembled with Apktool 2.9.3. All four DEX files parsed with Androguard in the prior grid build; the latest build assembled successfully, APK ZIP integrity passed, and `apksigner` verified the APK with v2 and v3 signatures. This is static/build verification only: no Android runtime, visual, or device/install test was available. The original official signing key was not available.
