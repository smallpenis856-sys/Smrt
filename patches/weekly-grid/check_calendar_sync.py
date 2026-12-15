#!/usr/bin/env python3
"""Static assertions for the workweek grid and Android calendar-provider path."""
from pathlib import Path

ROOT = Path(__file__).resolve().parent
store = (ROOT / "SLAgendaStore.smali").read_text()
panel = (ROOT / "SLAgendaPanel.smali").read_text()
click = (ROOT / "SLAgendaPanel$24.smali").read_text()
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
assert 'SLAgendaPanel$24.smali' in apply_script
permission_refresh = panel[panel.index('.method protected onWindowFocusChanged(Z)V'):panel.index('.end method', panel.index('.method protected onWindowFocusChanged(Z)V'))]
permission_request = panel[panel.index('.method private requestCalendarPermission()V'):panel.index('.end method', panel.index('.method private requestCalendarPermission()V'))]
assert 'pendingCalendarPermission:Z' in panel
assert 'hasCalendarPermission()Z' in permission_refresh
assert 'invoke-direct {p0}, LSLAgendaPanel;->renderList()V' in permission_refresh
assert 'iput-boolean v2, p0, LSLAgendaPanel;->pendingCalendarPermission:Z' in permission_request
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
assert '0x41300000    # 11.0f' in header and '0x41500000    # 13.0f' in header
assert '0x40400000    # 3.0f' in block
assert '0x41300000    # 11.0f' in block and '0x41400000    # 12.0f' in block
assert '0x3fc00000    # 1.5f' in stack
print("Calendar permission refresh, Monday-Friday grid, demo cleanup, and progress-ring checks passed.")
