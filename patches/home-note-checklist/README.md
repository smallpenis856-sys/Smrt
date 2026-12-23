# Home note widget → checklist

Patch for `SmartLauncher-BackupRestoreTest.apk` (versionCode 660310 → 660316).
Turns the Just In home-screen note widget (top-right, 2x2, glass) into a
checklist, keeping the launcher's existing glass host styling untouched.

## Behaviour

- Every line of the old note becomes its own checklist item (lossless
  migration: title first, then each body line; nothing is dropped).
- Each row has a round tick button; tapping it plays a short
  fade/scale animation (200 ms) and removes the row.
- After removal an **Undo** pill appears at the bottom for 3.5 s; tapping it
  reinserts the item at its original index. Tapping tick again during the
  animation is ignored.
- **+** (bottom-right) opens an inline input bar; the keyboard **Enter**
  (IME_ACTION_DONE / KEYCODE_ENTER) commits the text as a new item, **+**
  commits or closes the bar.
- Items persist in SharedPreferences `sl_checklist_v1`, key `items_<widgetId>`
  (joined with `\n`), so they survive restarts and are per-widget.
- The list scrolls internally (`ScrollView`); a bottom pad keeps the last row
  clear of the Undo pill.
- Design stays glass: translucent white panel (`0x2EFFFFFF`), 16 dp rounded
  corners, 1 px white stroke, white text, rounded clip.

## Why it lives here

The note widget is first-party (`ginlemon.flower.widgets.note.NoteWidget`),
but `classes2.dex` is at the hard dex method-id limit (65535/65535), so no
new cross-class references can be added there. The three hooks therefore go
into `ViewWidgetComposableLayout` (`classes.dex`, which has slack), and the
migration reads the note through the widget's own `NoteWidgetViewModel`
fields from the new view class.

## Files

- `SLChecklistView.smali` — the checklist view: install, bind/migrate,
  storage, render, tick/undo/plus/enter handling. Copy into
  `smali_classes4/` (root package, resource-id free — all UI is programmatic).
- `SLChecklistView$TickView.smali` — round tick button (drawn circle + check).
- `SLChecklistView$Act.smali` — click / editor-action / delayed-run adapter.
- `widget.patch` — the only edit to an existing class
  (`smali/ginlemon/flower/widgetUtils/compose/ViewWidgetComposableLayout.smali`):
  - `d(cl5)`: call `SLChecklistView.onAttach()` after `v(I)` (install before
    the first compose pass) and again after storing widget info (bind).
  - `t()`: return early while the checklist view is attached, so the
    ComposeView behind it never renders (avoids bleed-through the glass).
- `check.py` — asserts all of the above against a freshly decoded tree.

## Apply

```sh
apktool d SmartLauncher-BackupRestoreTest.apk -o decoded
cd decoded
patch -p1 < ../widget.patch
cp ../SLChecklistView*.smali smali_classes4/
sed -i 's/versionCode: 660310/versionCode: 660316/' apktool.yml
apktool b -o out-unsigned.apk
zipalign -f -p 4 out-unsigned.apk aligned.apk   # or any 4/4096 aligner
apksigner sign --ks my.keystore aligned.apk
python3 ../check.py .                          # optional verification
```

## Verify a built APK

```sh
apktool d the.apk -o verify && cp check.py verify/ && (cd verify && python3 check.py)
```

## Output APK (this branch)

https://raw.githubusercontent.com/smallpenis856-sys/Smrt/arena/9ba270a6-smrt/home-note-checklist.apk
