# Agenda 12-hour times and Yes/No completion status

Apply to a decoded **660326** APK containing `SLAgendaPanel`, `SLAgendaStore`, and `SLInterviewHelper` in `smali_classes4` (the checked-in `SmartLauncher-SearchPolish.apk` is the current base):

```sh
patch -p1 < patches/agenda-status-time/agenda-status-time.patch
cp patches/agenda-status-time/SLAgendaTime.smali smali_classes4/
cp patches/agenda-status-time/SLAgendaStatus.smali smali_classes4/
cp 'patches/agenda-status-time/SLAgendaStatus$Click.smali' smali_classes4/
```

Then increment `versionCode` to **660327**, rebuild with a current Apktool, align, and sign with the app's existing signing key.

## Changes

- Every schedule row formats stored `HH:mm` values as `h:mm AM/PM`; imported Calendar Provider events use the same row formatter. Provider values remain stored in 24-hour form so chronological sorting stays correct. `All day` and non-time labels are left alone, and date suffixes on interview rows are preserved.
- The schedule-item time picker is now 12-hour. Existing saved 24-hour values are parsed when opening it; the picker still persists its selected time as `HH:mm` for backward compatibility. The edit dialog's time label is formatted as AM/PM.
- Each ordinary schedule row and interview row gets a compact Yes/No pair below the time/details. Unmarked buttons are translucent with a hairline rim; selected Yes is green and selected No is rose, each with a small check/cross. The controls have a 40dp minimum height and Android ripple press feedback. Selected fills use a darker emerald/rose tint than the sample values to keep white labels legible.
- Selection is stored in private SharedPreferences under `row_status_v1:<item-id>:<date-key>`. This keeps status separate for each date and each imported calendar occurrence. Tapping the selected value removes that key, returning the row to unmarked. Re-rendering uses the existing agenda list refresh and leaves the week header, glass backdrop, prayer bar, icons, and dotted dividers untouched.

## Verification

`python3 patches/agenda-status-time/check.py <decoded-apk-directory>` checks the feature hooks, persistence/reset path, calendar-event formatter, 12-hour picker, and the requested time examples. The changed Smali assembled successfully and the resulting `classes4.dex` parses. A full Apktool resource rebuild is blocked by pre-existing compatibility problems in the checked-in APK: Apktool 2.4.1's aapt rejects private framework color references in `ic_themed_icon.xml`, while Apktool 2.9.3 rejects legacy animator values. The downloadable `SmartLauncher-AgendaStatus.apk` was therefore made by replacing only `classes4.dex` in the checked-in **660326** APK; its manifest and resources are unchanged, stored entries remain aligned, and APK Signature Schemes v2/v3 verify. No emulator/device visual interaction test was available.

The original APK signing key is not in this repository. The downloadable APK uses a fresh local signing key, so Android will **not** install it as an update over an existing install; back up launcher/agenda data, uninstall the old app, then install this APK. That signing key is not included, so future builds cannot update this one in place. For a normal in-place update, rebuild/sign with the original key.
