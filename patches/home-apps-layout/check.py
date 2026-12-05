#!/usr/bin/env python3
"""Verify Launcher Settings 'Layout' section & Home Apps mode (660322)."""

import math
import re
import sqlite3
import struct
import sys
import zipfile
from pathlib import Path

EXPECTED_CLASSES = [
    "SLHomeLayoutApp.smali",
    "SLHomeLayoutManager.smali",
    "SLHomeLayoutReconcileRun.smali",
    "SLHomeLayoutRefreshRun.smali",
    "SLHomeLayoutSettings.smali",
    "SLHomeLayoutSql.smali",
    "SLHomeLayoutTask.smali",
]


def must(cond: bool, msg: str) -> None:
    if not cond:
        print(f"FAIL: {msg}", file=sys.stderr)
        sys.exit(1)


def verify_decoded(root: Path) -> None:
    yml = (root / "apktool.yml").read_text()
    m = re.search(r"versionCode:\s*'?(\d+)'?", yml)
    must(m is not None and int(m.group(1)) >= 660322, f"versionCode < 660322 in apktool.yml")

    glass = root / "smali/ginlemon/flower/glass"
    for name in EXPECTED_CLASSES:
        p = glass / name
        must(p.is_file() and p.stat().st_size > 0, f"missing {p}")

    # Hooks in PrefMenuActivity, f75, HomeScreen
    pm = (root / "smali/ginlemon/flower/preferences/prefMenu/PrefMenuActivity.smali").read_text()
    must(
        "Lginlemon/flower/glass/SLHomeLayoutSettings;->injectLayoutSection(Landroid/content/Context;Ljava/util/ArrayList;)V"
        in pm,
        "PrefMenuActivity.o() missing injectLayoutSection hook",
    )
    must(
        "Lginlemon/flower/glass/SLHomeLayoutSettings;->handleAction(Landroid/app/Activity;Ljava/lang/String;)Z"
        in pm,
        "PrefMenuActivity.p() missing handleAction hook",
    )
    must(
        pm.index("SLModSettings;->injectNativeMenuItem") < pm.index("SLHomeLayoutSettings;->injectLayoutSection"),
        "injectLayoutSection must run after SLModSettings.injectNativeMenuItem",
    )

    f75 = (root / "smali/f75.smali").read_text()
    must("SLHomeLayoutManager;->onHomeAttached(Lf75;)V" in f75, "f75 missing onHomeAttached hook")
    must("SLHomeLayoutManager;->onHomeDetached(Lf75;)V" in f75, "f75 missing onHomeDetached hook")

    hs = (root / "smali/ginlemon/flower/HomeScreen.smali").read_text()
    must("SLHomeLayoutManager;->onHomeResumed(Landroid/content/Context;)V" in hs, "HomeScreen missing onHomeResumed hook")

    # Settings labels, keys, re-tap sync, and radio drawables
    settings_src = (glass / "SLHomeLayoutSettings.smali").read_text()
    for token in (
        '"Layout"',
        '"All Apps"',
        '"Home Apps"',
        '"sl_layout_all_apps"',
        '"sl_layout_home_apps"',
        "0x7f080111",
        "0x7f080113",
        "SLHomeLayoutManager;->forceSyncOrReconcile(Landroid/content/Context;)V",
        '"SLLayout"',
    ):
        must(token in settings_src, f"SLHomeLayoutSettings missing {token}")

    # Panel 0xa guards in SLHomeLayoutManager and SLEditPagesStore (fixes panel 0x1e overwrite)
    mgr_src = (glass / "SLHomeLayoutManager.smali").read_text()
    for token in (
        "sHomeScreenRef:Ljava/lang/ref/WeakReference;",
        "sNeedsRefresh:Z",
        "sPendingTargetScreen:I",
        '"layout_ver"',
        "private static findHomePanel(Landroid/view/View;)Lf75;",
        "private static unwrapActivity(Landroid/content/Context;)Landroid/app/Activity;",
        "private static needsSync(Landroid/content/SharedPreferences;Lf75;)Z",
        "public static forceSyncOrReconcile(Landroid/content/Context;)V",
        "Landroid/view/View;->isAttachedToWindow()Z",
        "SLEditPagesStore;->forceRefreshPager(Lf75;I)V",
        '"SLLayout"',
    ):
        must(token in mgr_src, f"SLHomeLayoutManager missing {token}")
    for mname in ("onHomeAttached", "onHomeDetached", "getHost", "findHomePanel"):
        mi = mgr_src.index(f" {mname}(")
        me = mgr_src.index(".end method", mi)
        mbody = mgr_src[mi:me]
        must("Lf75;->E:I" in mbody and "0xa" in mbody, f"SLHomeLayoutManager.{mname} missing E==0xa guard")

    # Per-profile try/catch around LauncherApps.getActivityList
    qi = mgr_src.index(" queryInstalledApps(")
    qe = mgr_src.index(".end method", qi)
    qbody = mgr_src[qi:qe]
    must(
        qbody.count(".catch Ljava/lang/Throwable;") >= 4,
        "queryInstalledApps missing per-profile try/catch guard",
    )

    eps_src = (glass / "SLEditPagesStore.smali").read_text()
    for mname in ("filterAndSyncPages", "restoreSavedPageCount", "visibleCount", "visibleIndexForScreen"):
        mi = eps_src.index(f" {mname}(")
        me = eps_src.index(".end method", mi)
        mbody = eps_src[mi:me]
        must("Lf75;->E:I" in mbody and "0xa" in mbody, f"SLEditPagesStore.{mname} missing E==0xa guard")

    # SLHomeLayoutTask hardening: k85.e.g.c DB path, Lo43.a dock check, mask 0x8, 64f cellWidth, layout_ver=2
    task_src = (glass / "SLHomeLayoutTask.smali").read_text()
    for token in (
        "Lk85;->e:Ln65;",
        "Ln65;->g:Lv35;",
        "Lv35;->c:Luh9;",
        "Laz4;->k:Lo43;",
        "Lo43;->a:Z",
        '"layout_ver"',
        "0x42600000",
        "0x42880000",
        "0x42800000",
        '"SLLayout"',
    ):
        must(token in task_src, f"SLHomeLayoutTask missing {token}")
    ei = task_src.index(" applyEnableGrid(")
    ee = task_src.index(".end method", ei)
    ebody = task_src[ei:ee]
    must("const/16 v15, 0x8" in ebody, "applyEnableGrid must pass mask 0x8 to rb6.a (sets defaultPage=0)")
    must("const/16 v15, 0xa" not in ebody, "applyEnableGrid still using old mask 0xa")

    # Ensure no move-exception immediately follows a non-branching instruction across SLHomeLayout*
    for name in EXPECTED_CLASSES:
        src_lines = [l.strip() for l in (glass / name).read_text().splitlines()]
        for idx, line in enumerate(src_lines):
            if line.startswith("move-exception"):
                prev = ""
                for back in range(idx - 1, -1, -1):
                    t = src_lines[back]
                    if t and not t.startswith((":", ".", "#")):
                        prev = t
                        break
                must(
                    prev.startswith(("return", "goto", "throw")),
                    f"{name}:{idx+1} move-exception preceded by fallthrough insn: {prev!r}",
                )

    # Public XML confirms radio icon IDs exist
    pub = (root / "res/values/public.xml").read_text()
    must('name="btn_radio_off_mtrl" id="0x7f080111"' in pub, "0x7f080111 mismatch in public.xml")
    must('name="btn_radio_on_mtrl" id="0x7f080113"' in pub, "0x7f080113 mismatch in public.xml")

    # Live SQLite3 schema dry-run against v44.smali DDL
    v44 = (root / "smali/v44.smali").read_text()
    con = sqlite3.connect(":memory:")
    con.execute("PRAGMA foreign_keys = ON")
    for tbl in ("`Widget`", "`Launchable`", "`Action`", "`HomeItem`"):
        i = v44.index(f"CREATE TABLE IF NOT EXISTS {tbl}")
        j = v44.index('"', i)
        con.execute(v44[i:j].replace("\\n", "\n"))

    sql_src = (glass / "SLHomeLayoutSql.smali").read_text()
    rei = sql_src.index(" runEnable(")
    ree = sql_src.index(".end method", rei)
    rebody = sql_src[rei:ree]
    must("deleteIdList(Lrn9;Ljava/lang/String;)V" in rebody, "runEnable missing deleteIdList")
    must("restoreClamped(Lrn9;Ljava/lang/String;)V" in rebody, "runEnable missing restoreClamped")
    must(
        rebody.index("deleteIdList") < rebody.index("restoreClamped") < rebody.index("buildOccupancy"),
        "runEnable must deleteIdList -> restoreClamped -> buildOccupancy",
    )
    sqls = [
        mm.group(1)
        for mm in re.finditer(r'const-string [^,]+, "((?:SELECT|INSERT|UPDATE|DELETE) [^"]+)"', sql_src)
    ]
    sel_occ = [s for s in sqls if s.startswith("SELECT id, screen, cellX")][0]
    collect = [s for s in sqls if s.startswith("SELECT a.intentUri")][0]
    must(collect.count("screen >= 0") == 3, "collectExistingKeys must guard screen >= 0 on all 3 subqueries")
    ins_l = [s for s in sqls if s.startswith("INSERT INTO Launchable")][0]
    sel_id = [s for s in sqls if s.startswith("SELECT last_insert_rowid")][0]
    ins_a = [s for s in sqls if s.startswith("INSERT OR REPLACE INTO Action")][0]
    ins_h = [s for s in sqls if s.startswith("INSERT INTO HomeItem")][0]
    q_key = [s for s in sqls if s.startswith("SELECT intentUri, userId FROM Action")][0]
    q_max = [s for s in sqls if s.startswith("SELECT MAX(screen)")][0]
    del_h = [s for s in sqls if s.startswith("DELETE FROM HomeItem")][0]
    del_a = [s for s in sqls if s.startswith("DELETE FROM Action")][0]
    del_l = [s for s in sqls if s.startswith("DELETE FROM Launchable")][0]
    upd_h = [s for s in sqls if s.startswith("UPDATE HomeItem")][0]

    # Seed clock widget, oversized 5x1 icon group widget, home icon, dock icon, folder + child, icon-group child
    con.execute("INSERT INTO Widget(id,type,appWidgetId,parentId,positionIndex,provider,userId) VALUES (1,1,101,-1,0,'clock',0)")
    con.execute("INSERT INTO Widget(id,type,appWidgetId,parentId,positionIndex,provider,userId) VALUES (2,4,-1,-1,0,'icongrp',0)")
    con.execute("INSERT INTO HomeItem(idWidget,screen,configId,cellX,cellY,spanX,spanY,zIndex) VALUES (1,0,10,0,0,4,2,0)")
    con.execute("INSERT INTO HomeItem(idWidget,screen,configId,cellX,cellY,spanX,spanY,zIndex) VALUES (2,0,10,0,2,5,1,0)")
    con.execute("INSERT INTO Launchable(id,iconGroupId,idParentFolderLaunchable,position) VALUES (1,NULL,NULL,-1)")
    con.execute("INSERT INTO Action VALUES (1,1,7,'#Intent;component=com.ex.a0/.Main;end',0,'App 0',0,NULL,0,NULL,NULL,NULL)")
    con.execute("INSERT INTO HomeItem(idLaunchable,screen,configId,cellX,cellY,spanX,spanY,zIndex) VALUES (1,0,10,0,3,1,1,1)")
    con.execute("INSERT INTO Launchable(id,iconGroupId,idParentFolderLaunchable,position) VALUES (2,NULL,NULL,-1)")
    con.execute("INSERT INTO Action VALUES (2,1,7,'#Intent;component=com.ex.a1/.Main;end',0,'App 1',0,NULL,0,NULL,NULL,NULL)")
    con.execute("INSERT INTO HomeItem(idLaunchable,screen,configId,cellX,cellY,spanX,spanY,zIndex) VALUES (2,0,12,0,0,1,1,1)")
    con.execute("INSERT INTO Launchable(id,iconGroupId,idParentFolderLaunchable,position) VALUES (3,NULL,NULL,-1)")
    con.execute("INSERT INTO HomeItem(idLaunchable,screen,configId,cellX,cellY,spanX,spanY,zIndex) VALUES (3,0,10,1,3,1,1,1)")
    con.execute("INSERT INTO Launchable(id,iconGroupId,idParentFolderLaunchable,position) VALUES (4,NULL,3,0)")
    con.execute("INSERT INTO Action VALUES (4,1,7,'#Intent;component=com.ex.a2/.Main;end',0,'App 2',0,NULL,0,NULL,NULL,NULL)")
    con.execute("INSERT INTO Launchable(id,iconGroupId,idParentFolderLaunchable,position) VALUES (5,2,NULL,0)")
    con.execute("INSERT INTO Action VALUES (5,1,7,'#Intent;component=com.ex.a3/.Main;end',0,'App 3',0,NULL,0,NULL,NULL,NULL)")

    # Hidden/off-screen item (screen=-1) and 660321 stale panel-0x1e (configId=11) widget + insert
    con.execute("INSERT INTO Launchable(id,iconGroupId,idParentFolderLaunchable,position) VALUES (6,NULL,NULL,-1)")
    con.execute("INSERT INTO Action VALUES (6,1,7,'#Intent;component=com.ex.hidden/.Main;end',0,'Hidden',0,NULL,0,NULL,NULL,NULL)")
    con.execute("INSERT INTO HomeItem(idLaunchable,screen,configId,cellX,cellY,spanX,spanY,zIndex) VALUES (6,-1,10,0,0,1,1,1)")
    con.execute("INSERT INTO Widget(id,type,appWidgetId,parentId,positionIndex,provider,userId) VALUES (3,1,102,-1,0,'wpanel',0)")
    con.execute("INSERT INTO HomeItem(idWidget,screen,configId,cellX,cellY,spanX,spanY,zIndex) VALUES (3,0,11,0,0,4,1,0)")  # clamped from 5x1 in 660321
    con.execute("INSERT INTO Launchable(id,iconGroupId,idParentFolderLaunchable,position) VALUES (7,NULL,NULL,-1)")
    con.execute("INSERT INTO Action VALUES (7,1,7,'#Intent;component=com.ex.stale/.Main;end',0,'Stale',0,NULL,0,NULL,NULL,NULL)")
    con.execute("INSERT INTO HomeItem(idLaunchable,screen,configId,cellX,cellY,spanX,spanY,zIndex) VALUES (7,0,11,0,1,1,1,1)")

    # Migrate stale 660321 panel-0x1e rows by ID (deleteIdList + restoreClamped)
    con.execute(del_h, (7,))
    con.execute(del_a, (7,))
    con.execute(del_l, (7,))
    con.execute(upd_h, (0.0, 0.0, 5.0, 1.0, 7))  # row id=7 is widget 3 on configId=11
    must(con.execute("SELECT spanX FROM HomeItem WHERE idWidget=3").fetchone()[0] == 5.0, "panel-0x1e widget restore failed")
    must(con.execute("SELECT COUNT(*) FROM HomeItem WHERE configId=11").fetchone()[0] == 1, "stale panel-0x1e insert not deleted")

    # Disabled dock (-1) must NOT skip dock icon (a1) and must ignore screen=-1 (hidden)
    must(len(con.execute(collect, (10, -1, 10, -1, 10, -1)).fetchall()) == 3, "disabled-dock dedupe count mismatch")

    for _ in range(2):
        must(len(con.execute(collect, (10, 12, 10, 12, 10, 12)).fetchall()) == 4, "dedupe query count mismatch")
        con.execute(upd_h, (0.0, 2.0, 4.0, 1.0, 2))
        occ: dict[int, list[bool]] = {}
        for _, sc, cx, cy, sx, sy in con.execute(sel_occ, (10,)).fetchall():
            g = occ.setdefault(sc, [False] * 24)
            for yy in range(max(0, math.floor(cy + 0.01)), min(6, math.ceil(cy + sy - 0.01))):
                for xx in range(max(0, math.floor(cx + 0.01)), min(4, math.ceil(cx + sx - 0.01))):
                    g[yy * 4 + xx] = True
        inserted: list[int] = []
        sc = r = c = 0
        for k in range(4, 60):
            while occ.setdefault(sc, [False] * 24)[r * 4 + c]:
                c += 1
                if c >= 4:
                    c = 0
                    r += 1
                    if r >= 6:
                        r = 0
                        sc += 1
            con.execute(ins_l)
            lid = con.execute(sel_id).fetchone()[0]
            con.execute(ins_a, (lid, f"#Intent;component=com.ex.a{k}/.Main;end", 0, f"App {k}"))
            con.execute(ins_h, (lid, sc, 10, float(c), float(r)))
            occ[sc][r * 4 + c] = True
            inserted.append(lid)
        must(con.execute(q_max, (10,)).fetchone()[0] == 2, "expected 3 pages (maxScreen=2)")
        must(con.execute(q_key, (inserted[0],)).fetchone() == ("#Intent;component=com.ex.a4/.Main;end", 0), "queryActionKey mismatch")
        for lid in inserted:
            con.execute(del_h, (lid,))
            con.execute(del_a, (lid,))
            con.execute(del_l, (lid,))
        con.execute(upd_h, (0.0, 2.0, 5.0, 1.0, 2))
        must(con.execute("SELECT COUNT(*) FROM HomeItem").fetchone()[0] == 7, "HomeItem restore count mismatch")
        must(con.execute("SELECT COUNT(*) FROM Launchable").fetchone()[0] == 6, "Launchable restore count mismatch")
        must(con.execute("SELECT COUNT(*) FROM Action").fetchone()[0] == 5, "Action restore count mismatch")
        must(con.execute("SELECT spanX FROM HomeItem WHERE id=2").fetchone()[0] == 5.0, "widget spanX restore mismatch")


def verify_apk(apk: Path) -> None:
    with zipfile.ZipFile(apk) as zf:
        for dex in ("classes.dex", "classes2.dex", "classes3.dex", "classes4.dex"):
            data = zf.read(dex)
            methods = struct.unpack_from("<I", data, 88)[0]
            must(methods <= 65536, f"{dex} method count overflow: {methods}")


def main() -> None:
    if len(sys.argv) < 2:
        print(f"Usage: {sys.argv[0]} <decoded_dir> [apk_path]", file=sys.stderr)
        sys.exit(2)
    verify_decoded(Path(sys.argv[1]))
    if len(sys.argv) >= 3:
        verify_apk(Path(sys.argv[2]))
    print("OK: home-apps-layout (660322) checks passed")


if __name__ == "__main__":
    main()
