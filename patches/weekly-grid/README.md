# Weekly Schedule List grid (660325)

This patch replaces the selected-date-only Schedule List rows with a Monday–Friday grid: five date columns, stacked color-coded event chips, and horizontally spanning bars for multi-day system-calendar events clipped to the workweek. The grid has a 64 dp header, at least 220 dp of weekday columns, larger date/event text, and 44 dp event chips. Timed Calendar chips show compact start–end ranges such as `12–5 PM`, which fit within the narrow weekday columns. The daily progress ring and its label are removed. The existing panel header, countdown/prayer content, background and outer styling, add row, interview and expense sections remain. The old duplicate week strip is hidden.

## Existing item paths

- Tapping a date header uses the existing `SLAgendaPanel$4` listener to change the selected date.
- Tapping a chip uses the existing `SLAgendaPanel$8` path: user items open the app's edit flow, while system-calendar items open the corresponding calendar event.
- The compact completion mark appears only on user items that already use the app's completion control (`type == 2`). It uses `SLAgendaPanel$7` and `SLAgendaStore.toggleCompleted()` so completion is persisted through the app's existing item store. System-calendar events remain read-only.
- The store reads calendar instances from Android's `CalendarContract` provider, including Google calendars synced to the device. It reads event end times to identify multi-day events and populate the chip's time range; it does not write to the provider.

## Google Calendar sync

The prominent Calendar control sits immediately above the grid. It requests read permission when needed and refreshes the workweek when tapped. While the panel is attached, a `ContentObserver` re-queries after Android's calendar provider reports changes; the grid also refreshes when the panel returns to focus. Google Calendar events still require Calendar sync to be enabled on Android and this app's read permission. The provider query intentionally does not filter on `visible`, so OEM/provider visibility joins cannot silently suppress events; calendars hidden in the Calendar app may therefore appear here too. This reads the device provider; it does not force a Google cloud sync or use a separate Google OAuth/API connection. If the provider contains no events, enable Calendar sync in Android Settings → Accounts → Google → Account sync → Calendar.

## To-do demo cleanup

New installs no longer seed sample tasks. On an existing install, a one-time migration removes only reserved `seed_` demo task IDs from saved to-do data and preserves user-created tasks.

## Apply, assemble, align, and sign

Use the **660325** target APK, `SmartLauncher-SearchPolish (9).apk`, and Apktool 2.9.3. Decode with `-r` to preserve the target resources because this patch changes smali only. The source APK is left untouched; replacement files go into `smali_classes4`.

```sh
java -Xmx2g -jar apktool.jar d -f -r 'SmartLauncher-SearchPolish (9).apk' -o /tmp/weekly-grid
python3 patches/weekly-grid/apply.py /tmp/weekly-grid
python3 patches/weekly-grid/check_calendar_sync.py
java -Xmx2g -jar apktool.jar b -f /tmp/weekly-grid -o /tmp/weekly-grid-unsigned.apk
python3 patches/weekly-grid/align_apk.py /tmp/weekly-grid-unsigned.apk /tmp/weekly-grid-aligned-unsigned.apk
export WEEKLY_GRID_PASS="$(cat .signing/weekly-grid-release.password)"
java -jar apksigner.jar sign --ks .signing/weekly-grid-release.p12 --ks-type PKCS12 \
  --ks-key-alias weekly-grid-release --ks-pass env:WEEKLY_GRID_PASS \
  --key-pass env:WEEKLY_GRID_PASS --out /tmp/weekly-grid-signed.apk \
  /tmp/weekly-grid-aligned-unsigned.apk
unset WEEKLY_GRID_PASS
```

`align_apk.py` aligns stored entries to 4 bytes and native libraries to 16 KiB before signing.

## Signing and install notes

The current APK was signed with a new local key after the prior keystore was unavailable. Certificate SHA-256: `e669e35bfae85a16217fdfd71397f51a229f232c958e3ca90b96f2fe2bae49e1`. The keystore and password are in Git-ignored `.signing/weekly-grid-release.p12` and `.signing/weekly-grid-release.password`; keep both private and backed up for future updates. This signer differs from the original target and earlier unofficial APKs, so Android requires uninstalling an app installed with those signers before installing this build. Uninstall/reinstall can erase launcher settings and saved data; back up first.

## Verification status

The latest signed artifact is `SmartLauncher-SearchPolish-660325-weekly-grid-calendar-time-signed.apk` (SHA-256 `43baa25fd3d6e27ec59371ad25f2b75182b578fc430fe04fbac599be97622de8`). Static patch assertions, Apktool assembly/decode, APK ZIP integrity, 16-KiB native-library alignment, and `apksigner` v2/v3 verification passed; the decoded APK contains the compact range formatter. These checks do not prove end-to-end Calendar sync or visual rendering. No Android runtime, visual, or device/install test is available. The APK includes the unfiltered provider query and the new time-range UI, but I cannot confirm this will resolve missing events on the phone without device testing. Events still depend on the device provider containing synced calendars and the app being granted `READ_CALENDAR`.
