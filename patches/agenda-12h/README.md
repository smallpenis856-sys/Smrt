# Agenda Yes/No and calendar time

Apply `calendar-time.patch` and `status-hooks.patch` to an Apktool-decoded `SmartLauncher-SearchPolish (9).apk`, and copy `SLAgendaStatus.smali` into `smali_classes4`. Rebuild, align and sign. `check.py <decoded-signed-apk>` checks the hooks, status persistence/reset instructions, target dimensions and the calendar format after round-tripping.

Agenda items and interview rows each get Yes/No controls beneath the original row, with 48dp targets. Tap the selected option again to clear it. A private SharedPreferences store uses item type, item date and ID as the key. The selection survives screen refresh and date switching but is local to the installation, is not included in the launcher's custom backup, and is independent of the launcher's pre-existing completed flag and progress ring. Android Calendar itself is not modified.

Synced calendar event times use `h:mm a` with English AM/PM; all-day events are unchanged. Existing manually entered 24-hour times and time picker are not converted by this patch.

The APK was rebuilt, aligned and signed with a new local certificate; v2/v3 verification and structural disassembly checks passed. There was no device or visual test. The different signing key prevents updating the original installation; uninstalling could erase its data. Back up and verify the backup first. The build uses the same local signing key as the earlier partial build in this session.
