"""Structural checks for the decoded, signed agenda build (no device required)."""
import sys
from pathlib import Path

root = Path(sys.argv[1]) / 'smali_classes4'
panel = (root / 'SLAgendaPanel.smali').read_text()
status = (root / 'SLAgendaStatus.smali').read_text()
store = (root / 'SLAgendaStore.smali').read_text()
for method, model in [('buildItemRow', 'SLAgendaItem'), ('buildInterviewRow', 'SLInterviewItem')]:
    body = panel.split('.method private ' + method, 1)[1].split('.end method', 1)[0]
    assert f'{model};->id:Ljava/lang/String;' in body
    assert f'{model};->dateKey:Ljava/lang/String;' in body
    assert 'LSLAgendaStatus;->wrap(' in body
assert 'SharedPreferences;->getInt' in status
assert 'SharedPreferences$Editor;->putInt' in status
assert 'if-ne v0, v1, :cond_1\n\n    move v0, v3' in status
assert '0x42400000' in status  # 48dp targets
query = store.split('.method private queryCalendarEvents(', 1)[1].split('.end method', 1)[0]
assert '"h:mm a"' in query and 'Locale;->US:' in query
assert '"All day"' in query
print('Agenda status hooks, persistence, toggle/reset, targets and calendar format verified structurally')
