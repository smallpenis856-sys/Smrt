#!/usr/bin/env python3
"""Static assertions for the workweek grid and Android calendar-provider path."""
from pathlib import Path

ROOT = Path(__file__).resolve().parent
store = (ROOT / "SLAgendaStore.smali").read_text()
panel = (ROOT / "SLAgendaPanel.smali").read_text()
click = (ROOT / "SLAgendaPanel$24.smali").read_text()
observer = (ROOT / "SLAgendaPanel$39.smali").read_text()
grid = (ROOT / "SLAgendaGrid.smali").read_text()
apply_script = (ROOT / "apply.py").read_text()

assert 'Landroid/provider/CalendarContract$Instances;->CONTENT_URI' in store
assert 'android.permission.READ_CALENDAR' in store
assert 'LSLAgendaStore;->getItemsForDate(Ljava/util/Calendar;)Ljava/util/List;' in grid
assert '->buildUtilityFooter(Landroid/content/Context;)Landroid/view/View;' in panel
assert '"Refresh Calendar"' in panel and '"Allow Calendar Access"' in panel
render = panel[panel.index('.method private renderList()V'):panel.index('.end method', panel.index('.method private renderList()V'))]
assert 'buildUtilityFooter(Landroid/content/Context;)Landroid/view/View;' in render
assert 'hasCalendarPermission()Z' not in render
assert 'LSLAgendaStore;->hasCalendarPermission()Z' in click
assert 'LSLAgendaPanel;->access$9(LSLAgendaPanel;)LSLAgendaStore;' in click
assert 'LSLAgendaPanel;->access$10(LSLAgendaPanel;)V' in click
assert 'LSLAgendaPanel;->access$16(LSLAgendaPanel;)V' in click
accessor_store = panel[panel.index('.method static synthetic access$9('):panel.index('.end method', panel.index('.method static synthetic access$9('))]
assert 'iget-object p0, p0, LSLAgendaPanel;->store:LSLAgendaStore;' in accessor_store
accessor_refresh = panel[panel.index('.method static synthetic access$10('):panel.index('.end method', panel.index('.method static synthetic access$10('))]
assert 'invoke-direct {p0}, LSLAgendaPanel;->renderList()V' in accessor_refresh
assert 'SLAgendaPanel$24.smali' in apply_script and 'SLAgendaPanel$39.smali' in apply_script
permission_refresh = panel[panel.index('.method protected onWindowFocusChanged(Z)V'):panel.index('.end method', panel.index('.method protected onWindowFocusChanged(Z)V'))]
permission_request = panel[panel.index('.method private requestCalendarPermission()V'):panel.index('.end method', panel.index('.method private requestCalendarPermission()V'))]
attached = panel[panel.index('.method protected onAttachedToWindow()V'):panel.index('.end method', panel.index('.method protected onAttachedToWindow()V'))]
detached = panel[panel.index('.method protected onDetachedFromWindow()V'):panel.index('.end method', panel.index('.method protected onDetachedFromWindow()V'))]
register_observer = panel[panel.index('.method private registerCalendarObserver()V'):panel.index('.end method', panel.index('.method private registerCalendarObserver()V'))]
unregister_observer = panel[panel.index('.method private unregisterCalendarObserver()V'):panel.index('.end method', panel.index('.method private unregisterCalendarObserver()V'))]
assert 'pendingCalendarPermission:Z' not in panel
assert 'hasCalendarPermission()Z' in register_observer
assert 'CalendarContract;->CONTENT_URI' in register_observer
assert 'registerContentObserver' in register_observer
assert 'unregisterContentObserver' in unregister_observer
assert 'registerCalendarObserver()V' in attached and 'renderList()V' in attached
assert 'unregisterCalendarObserver()V' in detached
assert 'registerCalendarObserver()V' in permission_refresh and 'renderList()V' in permission_refresh
assert 'android.permission.READ_CALENDAR' in permission_request
assert '->onChange(Z)V' in observer and 'access$10(LSLAgendaPanel;)V' in observer
assert render.index('buildUtilityFooter(Landroid/content/Context;)Landroid/view/View;') < render.index('LSLAgendaGrid;->build(')
seed = store[store.index('.method private seedIfFirstLaunch()V'):store.index('.end method', store.index('.method private seedIfFirstLaunch()V'))]
cleanup = store[store.index('.method private removeDemoTodoItems()V'):store.index('.end method', store.index('.method private removeDemoTodoItems()V'))]
load_items = store[store.index('.method public loadUserItems()Ljava/util/List;'):store.index('.end method', store.index('.method public loadUserItems()Ljava/util/List;'))]
assert 'new-instance v11, LSLAgendaItem;' not in seed
assert 'Wake up' not in store and 'Finish assignment' not in store and 'Make pasta' not in store
assert 'todo_demo_items_removed_v1' in cleanup
assert 'loadUserItems()Ljava/util/List;' in cleanup and 'saveUserItems(Ljava/util/List;)V' in cleanup
assert 'invoke-direct {p0}, LSLAgendaStore;->removeDemoTodoItems()V' in store
assert 'invoke-virtual {v7, v6}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z' in load_items
assert 'seed_' in load_items
assert all(f'"{day}"' in grid for day in ('Mon', 'Tue', 'Wed', 'Thu', 'Fri'))
assert '"Sat"' not in grid and '"Sun"' not in grid
assert ':collect_days\n    const/4 v15, 0x5' in grid
assert ':build_headers\n    const/4 v12, 0x5' in grid
assert ':build_columns\n    move/from16 v11, v18\n    const/4 v12, 0x5' in grid
assert 'const/4 v14, 0x4\n    if-le v13, v14, :span_end_ready' in grid
assert 'const/16 v17, 0x4\n    sub-int v17, v17, v13' in grid
assert 'ProgressRing' not in panel and 'renderDailyProgressRing' not in panel
header = grid[grid.index('.method private static makeHeaderCell('):grid.index('.end method', grid.index('.method private static makeHeaderCell('))]
block = grid[grid.index('.method private static makeBlock('):grid.index('.end method', grid.index('.method private static makeBlock('))]
stack = grid[grid.index('.method private static addStackedBlock('):grid.index('.end method', grid.index('.method private static addStackedBlock('))]
assert '0x40c00000    # 6.0f' in header
assert '0x41400000    # 12.0f' in header and '0x41700000    # 15.0f' in header
assert '0x40a00000    # 5.0f' in block and '0x42300000    # 44.0f' in block
assert '0x41400000    # 12.0f' in block and '0x41500000    # 13.0f' in block
assert '0x40200000    # 2.5f' in stack
assert '0x42800000    # 64.0f' in grid and '0x435c0000    # 220.0f' in grid
event_time = grid[grid.index('.method private static formatEventTime('):grid.index('.end method', grid.index('.method private static formatEventTime('))]
compact_time = grid[grid.index('.method private static compactTimeRange('):grid.index('.end method', grid.index('.method private static compactTimeRange('))]
assert 'endTimeText:Ljava/lang/String;' in event_time and 'compactTimeRange' in event_time
assert '" AM"' in compact_time and '" PM"' in compact_time and '"–"' in compact_time
query = store[store.index('.method private queryCalendarEvents('):store.index('.end method', store.index('.method private queryCalendarEvents('))]
assert 'Calendar;->add(II)V' in query and 'const-wide/32 v4, 0x5265c00' not in query
assert 'visible = 1' not in query
print("Static patch assertions passed: Calendar provider query/observer hooks, compact event time ranges, larger Monday-Friday grid, demo cleanup, and progress-ring removal. This is not an Android runtime sync test.")
