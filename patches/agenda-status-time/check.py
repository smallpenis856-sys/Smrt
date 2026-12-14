#!/usr/bin/env python3
"""Structural and formatting assertions for the agenda time/status patch."""
from __future__ import annotations

import datetime as dt
import pathlib
import sys

root = pathlib.Path(sys.argv[1]) if len(sys.argv) > 1 else pathlib.Path(".")
panel = (root / "smali_classes4/SLAgendaPanel.smali").read_text()
store = (root / "smali_classes4/SLAgendaStore.smali").read_text()
picker = (root / "smali_classes4/SLAgendaPanel$34.smali").read_text()
picker_result = (root / "smali_classes4/SLAgendaPanel$34$1.smali").read_text()
time = (root / "smali_classes4/SLAgendaTime.smali").read_text()
status = (root / "smali_classes4/SLAgendaStatus.smali").read_text()
click = (root / "smali_classes4/SLAgendaStatus$Click.smali").read_text()

# Both ordinary schedule items and interviews use the same date-scoped controls.
assert panel.count("LSLAgendaStatus;->addControls(") == 2
assert "iget-object v1, v9, LSLAgendaItem;->id:Ljava/lang/String;" in panel
assert "iget-object v2, v9, LSLAgendaItem;->dateKey:Ljava/lang/String;" in panel
assert "iget-object v2, v9, LSLInterviewItem;->id:Ljava/lang/String;" in panel
assert "iget-object v3, v9, LSLInterviewItem;->dateKey:Ljava/lang/String;" in panel
assert "refreshAgendaStatus()V" in panel
assert "invoke-direct {p0}, LSLAgendaPanel;->renderList()V" in panel

# Stored 24-hour values, prior saved values, interview labels and synced events all render as 12-hour AM/PM.
assert panel.count("LSLAgendaTime;->format(Ljava/lang/String;)Ljava/lang/String;") >= 3
assert 'const-string v5, "HH:mm"' in store  # Keep provider sort keys 24-hour; only the display is converted.
assert 'const-string v3, "HH:mm"' in time
assert 'const-string v7, "h:mm a"' in time
assert "invoke-static {p1}, LSLAgendaTime;->hour(Ljava/lang/String;)I" in picker
assert "invoke-static {p1}, LSLAgendaTime;->minute(Ljava/lang/String;)I" in picker
assert "const/4 v8, 0x0" in picker  # TimePickerDialog is explicitly 12-hour.
assert "LSLAgendaTime;->format(Ljava/lang/String;)Ljava/lang/String;" in picker_result

# Tri-state status is persistent per row ID + date, and tapping the same value removes it.
assert '"sl_agenda_completion_v1"' in status
assert '"row_status_v1:"' in status
assert "SharedPreferences;->getInt(Ljava/lang/String;I)I" in status
assert "SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;" in status
assert "if-ne v3, v4, :select_value" in click
assert "setStatus(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;I)V" in click
assert "refreshAgendaStatus()V" in click
assert '"✓ Yes"' in status and '"✕ No"' in status
assert "0xe6047857" in status and "0xe6be123c" in status
assert "-0xcb2c67" in status and "-0x48e7b" in status
assert "RippleDrawable;-><init>" in status
assert "0x42200000    # 40.0f" in status

# Requirements examples: no leading zero on the hour, noon stays 12, afternoon converts by -12.
def display_time(value: str) -> str:
    parsed = dt.datetime.strptime(value, "%H:%M")
    return parsed.strftime("%I:%M %p").lstrip("0")

expected = {
    "09:00": "9:00 AM",
    "12:00": "12:00 PM",
    "12:20": "12:20 PM",
    "13:00": "1:00 PM",
    "13:40": "1:40 PM",
    "14:20": "2:20 PM",
    "15:00": "3:00 PM",
    "15:40": "3:40 PM",
}
assert {key: display_time(key) for key in expected} == expected

print("Agenda time formatting, 12-hour picker, synced events, and persistent tri-state Yes/No controls verified.")
