#!/usr/bin/env python3
"""Verify Launcher Settings 'Layout' section & Home Apps mode (660324)."""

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
    "SLHomeLayoutMetrics.smali",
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
    must(m is not None and int(m.group(1)) >= 660324, f"versionCode < 660324 in apktool.yml")

    glass = root / "smali/ginlemon/flower/glass"
    for name in EXPECTED_CLASSES:
        p = glass / name
        must(p.is_file() and p.stat().st_size > 0, f"missing {p}")

    # Hooks in PrefMenuActivity / SLModSettings (moved into Mod Settings in 660326), f75, HomeScreen
    ver_code = int(m.group(1))
    pm = (root / "smali/ginlemon/flower/preferences/prefMenu/PrefMenuActivity.smali").read_text()
    if ver_code >= 660326:
        must(
            "SLHomeLayoutSettings;->injectLayoutSection" not in pm,
            "PrefMenuActivity.o() still injects Layout section in >= 660326",
        )
        mod_set = (root / "smali_classes4/SLModSettings.smali").read_text()
        must(
            "LSLModLayoutSection;->add(Landroid/widget/LinearLayout;Landroid/content/Context;LSLAgendaTheme;III)V"
            in mod_set,
            "SLModSettings.openControlCenter() missing SLModLayoutSection.add hook",
        )
        must((root / "smali_classes4/SLModLayoutSection.smali").is_file(), "missing SLModLayoutSection.smali")
    else:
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
        "sPendingClampPages:I",
        "sPendingTargetScreen:I",
        "sCachedHomeApps:Z",
        "sModeReady:Z",
        '"layout_ver"',
        "LAYOUT_VER:I = 0x4",
        "public static isHomeAppsCached(Landroid/content/Context;)Z",
        "public static clampDisablePages(Lf75;I)V",
        "SLHomeLayoutMetrics;->reapplyHomeMetrics(Lf75;)V",
        "Landroid/content/Intent;->toUri(I)Ljava/lang/String;",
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

    # targetRows must be 5 (4 on compact <720dp) in 660324 — never crammed 6 rows
    ti = mgr_src.index(" targetRows(")
    te = mgr_src.index(".end method", ti)
    tbody = mgr_src[ti:te]
    must("const/4 v0, 0x5" in tbody, "targetRows default must be 5")
    must("const/16 v1, 0x2d0" in tbody, "targetRows compact threshold must be 720dp (0x2d0)")
    must("const/4 v0, 0x4" in tbody, "targetRows compact fallback must be 4")

    # Home grid metrics hooks (strictly scoped to Home widgetPager 0x7f0a035b on E==0xa)
    l18_src = (root / "smali/l18.smali").read_text()
    must(
        l18_src.count(
            "SLHomeLayoutMetrics;->adjustHomeMetrics(Lginlemon/flower/panels/superWidgetPanel/WidgetPager;Ljl1;)Ljl1;"
        )
        == 2,
        "l18.smali must call adjustHomeMetrics in both <init> and i(Ljl1;)",
    )
    r65_src = (root / "smali/r65.smali").read_text()
    must(
        "SLHomeLayoutMetrics;->adjustHomeDragMetrics(Lf75;Lq75;)Lq75;" in r65_src,
        "r65.smali missing adjustHomeDragMetrics hook",
    )
    lv_src = (root / "smali/ginlemon/flower/launchable/view/LaunchableView.smali").read_text()
    must(
        "SLHomeLayoutMetrics;->labelGapDp(Landroid/view/View;)F" in lv_src,
        "LaunchableView.onLayout missing labelGapDp hook",
    )
    met_src = (glass / "SLHomeLayoutMetrics.smali").read_text()
    for token in (
        "0x7f0a035b",
        "0x7f0a017f",
        '"home_dock_pill"',
        '"sl_pill_settings"',
        '"home_pill_size"',
        "Lf75;->E:I",
        "Lf75;->N:Lginlemon/flower/panels/superWidgetPanel/WidgetPager;",
        "0x40c00000",  # 6.0f dp label gap
        "0x40800000",  # 4.0f dp stock fallback
        "0x430c0000",  # 140.0f dp pill base margin
        "0x42840000",  # 66.0f dp 5-row vGap cap
        "0x42980000",  # 76.0f dp 4-row vGap cap
    ):
        must(token in met_src, f"SLHomeLayoutMetrics missing {token}")

    # Ensure SLHomeLayoutRefreshRun forwards clampPages to clampDisablePages and reapplies metrics
    rr_src = (glass / "SLHomeLayoutRefreshRun.smali").read_text()
    must(
        "SLHomeLayoutManager;->clampDisablePages(Lf75;I)V" in rr_src,
        "SLHomeLayoutRefreshRun missing clampDisablePages call",
    )
    must(
        "SLHomeLayoutMetrics;->reapplyHomeMetrics(Lf75;)V" in rr_src,
        "SLHomeLayoutRefreshRun missing reapplyHomeMetrics call",
    )

    # Strict ART wide-pair & type-lattice bytecode verification across all 8 SLHomeLayout* classes
    for name in EXPECTED_CLASSES:
        errs = verify_smali_art(glass / name)
        must(not errs, f"ART verifier errors in {name}: {errs[:3]}")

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

    # Public XML confirms radio icon & Home pager/content IDs exist
    pub = (root / "res/values/public.xml").read_text()
    must('name="btn_radio_off_mtrl" id="0x7f080111"' in pub, "0x7f080111 mismatch in public.xml")
    must('name="btn_radio_on_mtrl" id="0x7f080113"' in pub, "0x7f080113 mismatch in public.xml")
    must('name="homeContent" id="0x7f0a017f"' in pub, "0x7f0a017f mismatch in public.xml")
    must('name="widgetPager" id="0x7f0a035b"' in pub, "0x7f0a035b mismatch in public.xml")
    must('name="dockPager" id="0x7f0a0102"' in pub, "0x7f0a0102 mismatch in public.xml")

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


def verify_smali_art(path: Path) -> list[str]:
    """Exact-ART register-type & wide-pair clobber verifier for a smali file."""
    txt = path.read_text()
    cm_cls = re.search(r"\.class .*? (L[^;]+;)", txt)
    if not cm_cls:
        return ["missing .class directive"]
    cls = cm_cls.group(1)

    def parse_params(sig: str, is_static: bool, owner: str) -> tuple[list[str], str]:
        p = sig[sig.index("(") + 1 : sig.index(")")]
        res = [] if is_static else [owner]
        i = 0
        while i < len(p):
            c = p[i]
            if c == "L":
                j = p.index(";", i)
                res.append(p[i : j + 1])
                i = j + 1
            elif c == "[":
                st = i
                i += 1
                while p[i] == "[":
                    i += 1
                i = p.index(";", i) + 1 if p[i] == "L" else i + 1
                res.append(p[st:i])
            elif c == "J":
                res.extend(["J_LO", "J_HI"])
                i += 1
            elif c == "D":
                res.extend(["D_LO", "D_HI"])
                i += 1
            elif c == "F":
                res.append("F")
                i += 1
            else:
                res.append("I")
                i += 1
        return res, sig[sig.index(")") + 1 :]

    def is_ref(t: str) -> bool:
        return t.startswith(("L", "["))

    def merge(a: str, b: str) -> str:
        if a == b:
            return a
        if a in ("UNDEF", "CONFLICT") or b in ("UNDEF", "CONFLICT"):
            return "CONFLICT"
        pair = {a, b}
        if "ZERO" in pair:
            o = b if a == "ZERO" else a
            return o if (o in ("CONST", "I", "F") or is_ref(o)) else "CONFLICT"
        if "CONST" in pair:
            o = b if a == "CONST" else a
            return o if o in ("I", "F") else "CONFLICT"
        if "WZ_LO" in pair or "WC_LO" in pair:
            if a in ("WZ_LO", "WC_LO", "J_LO", "D_LO") and b in ("WZ_LO", "WC_LO", "J_LO", "D_LO"):
                return "J_LO" if "J_LO" in pair else ("D_LO" if "D_LO" in pair else "WC_LO")
            return "CONFLICT"
        if "WZ_HI" in pair or "WC_HI" in pair:
            if a in ("WZ_HI", "WC_HI", "J_HI", "D_HI") and b in ("WZ_HI", "WC_HI", "J_HI", "D_HI"):
                return "J_HI" if "J_HI" in pair else ("D_HI" if "D_HI" in pair else "WC_HI")
            return "CONFLICT"
        return "Ljava/lang/Object;" if (is_ref(a) and is_ref(b)) else "CONFLICT"

    def set_s(st: list[str], r: int, val: str) -> None:
        if st[r] in ("J_LO", "D_LO", "WZ_LO", "WC_LO") and r + 1 < len(st):
            st[r + 1] = "CONFLICT"
        if st[r] in ("J_HI", "D_HI", "WZ_HI", "WC_HI") and r - 1 >= 0:
            st[r - 1] = "CONFLICT"
        st[r] = val

    def set_w(st: list[str], r: int, lo: str, hi: str) -> None:
        if st[r] in ("J_HI", "D_HI", "WZ_HI", "WC_HI") and r - 1 >= 0:
            st[r - 1] = "CONFLICT"
        if r + 1 < len(st) and st[r + 1] in ("J_LO", "D_LO", "WZ_LO", "WC_LO") and r + 2 < len(st):
            st[r + 2] = "CONFLICT"
        st[r] = lo
        st[r + 1] = hi

    errs: list[str] = []
    for mm in re.finditer(r"\.method ([^\n]+)\n(.*?)\.end method", txt, re.S):
        hdr, body = mm.group(1), mm.group(2)
        if " abstract " in f" {hdr} " or " native " in f" {hdr} ":
            continue
        mname = hdr.split()[-1]
        locs = int(re.search(r"\.locals (\d+)", body).group(1))
        ptypes, rtype = parse_params(mname, " static " in f" {hdr} ", cls)
        total = locs + len(ptypes)

        def rn(tok: str) -> int:
            tok = tok.strip().rstrip(",")
            return int(tok[1:]) if tok[0] == "v" else locs + int(tok[1:])

        insns: list[str] = []
        lbls: dict[str, int] = {}
        catches: list[tuple[str, str, str]] = []
        for rl in body.splitlines():
            ls = rl.strip()
            if not ls:
                continue
            if ls.startswith(":"):
                lbls[ls.split()[0]] = len(insns)
            elif ls.startswith(".catch"):
                cm = re.search(r"\{(:[^ ]+) \.\. (:[^}]+)\} (:[A-Za-z0-9_]+)", ls)
                if cm:
                    catches.append((cm.group(1), cm.group(2), cm.group(3)))
            elif ls.startswith("."):
                continue
            else:
                insns.append(ls)
        if not insns:
            continue
        init = ["UNDEF"] * total
        for i, t in enumerate(ptypes):
            init[locs + i] = "I" if t in ("Z", "B", "S", "C") else t
        if mname.startswith("<init>"):
            init[locs] = "UNINIT:" + cls
        states: list[list[str] | None] = [None] * len(insns)
        states[0] = init
        wl = [0]
        cranges = [(lbls[a], lbls[b], lbls[h]) for a, b, h in catches]

        def prop(tgt: int, st: list[str], is_exc: bool = False) -> None:
            if tgt >= len(insns):
                return
            if not is_exc and insns[tgt].startswith("move-exception"):
                errs.append(f"{mname}@{tgt}: non-exception edge to move-exception")
            if states[tgt] is None:
                states[tgt] = list(st)
                wl.append(tgt)
            else:
                ch = False
                cur = states[tgt]
                for i in range(total):
                    nv = merge(cur[i], st[i])
                    if nv != cur[i]:
                        cur[i] = nv
                        ch = True
                if ch:
                    wl.append(tgt)

        while wl:
            pc = wl.pop()
            st = list(states[pc])
            line = insns[pc]
            parts = line.split()
            op = parts[0]
            can_throw = not op.startswith(
                ("move", "const/4", "const/16", "const ", "const/high", "const-wide", "goto", "if-", "nop", "return", "add-", "sub-", "mul-", "and-", "or-", "xor-", "shl-", "shr-", "ushr-", "neg-", "not-", "int-to-", "long-to-", "float-to-", "double-to-", "cmp")
            )
            if can_throw:
                for cs, ce, ch in cranges:
                    if cs <= pc < ce:
                        prop(ch, st, True)

            def need(r: int, exp: str) -> None:
                if r >= total:
                    errs.append(f"{mname}@{pc}: reg {r} OOB: {line}")
                    return
                g = st[r]
                if g in ("UNDEF", "CONFLICT"):
                    errs.append(f"{mname}@{pc}: {g} r{r} (need {exp}): {line}")
                elif exp == "REF" and not (is_ref(g) or g == "ZERO" or g.startswith("UNINIT:")):
                    errs.append(f"{mname}@{pc}: need REF got {g} r{r}: {line}")
                elif exp == "INIT_REF" and not (is_ref(g) or g == "ZERO"):
                    errs.append(f"{mname}@{pc}: need INIT_REF got {g} r{r}: {line}")
                elif exp == "I" and g not in ("I", "ZERO", "CONST"):
                    errs.append(f"{mname}@{pc}: need I got {g} r{r}: {line}")
                elif exp == "F" and g not in ("F", "ZERO", "CONST"):
                    errs.append(f"{mname}@{pc}: need F got {g} r{r}: {line}")
                elif exp == "J" and (r + 1 >= total or g not in ("J_LO", "WZ_LO", "WC_LO") or st[r + 1] not in ("J_HI", "WZ_HI", "WC_HI")):
                    errs.append(f"{mname}@{pc}: need J got ({g},{st[r+1] if r+1<total else 'OOB'}) r{r}: {line}")
                elif exp == "D" and (r + 1 >= total or g not in ("D_LO", "WZ_LO", "WC_LO") or st[r + 1] not in ("D_HI", "WZ_HI", "WC_HI")):
                    errs.append(f"{mname}@{pc}: need D got ({g},{st[r+1] if r+1<total else 'OOB'}) r{r}: {line}")

            if op == "nop":
                prop(pc + 1, st)
            elif op == "return-void":
                pass
            elif op == "return":
                need(rn(parts[1]), "F" if rtype == "F" else "I")
            elif op == "return-object":
                need(rn(parts[1]), "INIT_REF")
            elif op == "return-wide":
                need(rn(parts[1]), rtype)
            elif op == "throw":
                need(rn(parts[1]), "INIT_REF")
            elif op.startswith("goto"):
                prop(lbls[parts[1]], st)
            elif op in ("move", "move/from16", "move/16"):
                d, s = rn(parts[1]), rn(parts[2])
                set_s(st, d, st[s])
                prop(pc + 1, st)
            elif op in ("move-object", "move-object/from16", "move-object/16"):
                d, s = rn(parts[1]), rn(parts[2])
                need(s, "REF")
                set_s(st, d, st[s])
                prop(pc + 1, st)
            elif op in ("move-wide", "move-wide/from16", "move-wide/16"):
                d, s = rn(parts[1]), rn(parts[2])
                lo, hi = st[s], st[s + 1]
                if lo not in ("J_LO", "D_LO", "WZ_LO", "WC_LO") or hi not in ("J_HI", "D_HI", "WZ_HI", "WC_HI"):
                    errs.append(f"{mname}@{pc}: bad move-wide ({lo},{hi}): {line}")
                set_w(st, d, lo, hi)
                prop(pc + 1, st)
            elif op == "move-exception":
                set_s(st, rn(parts[1]), "Ljava/lang/Throwable;")
                prop(pc + 1, st)
            elif op == "move-result":
                rt = insns[pc - 1].split(")")[-1]
                set_s(st, rn(parts[1]), "F" if rt == "F" else "I")
                prop(pc + 1, st)
            elif op == "move-result-wide":
                rt = insns[pc - 1].split(")")[-1]
                set_w(st, rn(parts[1]), rt + "_LO", rt + "_HI")
                prop(pc + 1, st)
            elif op == "move-result-object":
                set_s(st, rn(parts[1]), insns[pc - 1].split(")")[-1])
                prop(pc + 1, st)
            elif op in ("const/4", "const/16", "const", "const/high16"):
                set_s(st, rn(parts[1]), "ZERO" if int(parts[2], 16) == 0 else "CONST")
                prop(pc + 1, st)
            elif op.startswith("const-wide"):
                v = int(parts[2].rstrip("L"), 16)
                set_w(st, rn(parts[1]), "WZ_LO" if v == 0 else "WC_LO", "WZ_HI" if v == 0 else "WC_HI")
                prop(pc + 1, st)
            elif op in ("const-string", "const-string/jumbo"):
                set_s(st, rn(parts[1]), "Ljava/lang/String;")
                prop(pc + 1, st)
            elif op == "const-class":
                set_s(st, rn(parts[1]), "Ljava/lang/Class;")
                prop(pc + 1, st)
            elif op == "new-instance":
                set_s(st, rn(parts[1]), "UNINIT:" + parts[2])
                prop(pc + 1, st)
            elif op == "new-array":
                need(rn(parts[2]), "I")
                set_s(st, rn(parts[1]), parts[3])
                prop(pc + 1, st)
            elif op == "array-length":
                need(rn(parts[2]), "INIT_REF")
                set_s(st, rn(parts[1]), "I")
                prop(pc + 1, st)
            elif op == "check-cast":
                need(rn(parts[1]), "INIT_REF")
                set_s(st, rn(parts[1]), parts[2])
                prop(pc + 1, st)
            elif op == "instance-of":
                need(rn(parts[2]), "INIT_REF")
                set_s(st, rn(parts[1]), "I")
                prop(pc + 1, st)
            elif op.startswith("if-"):
                tgt = lbls[parts[-1]]
                if op.endswith("z"):
                    if op in ("if-eqz", "if-nez"):
                        if st[rn(parts[1])] in ("UNDEF", "CONFLICT"):
                            errs.append(f"{mname}@{pc}: if on {st[rn(parts[1])]}: {line}")
                    else:
                        need(rn(parts[1]), "I")
                elif op in ("if-eq", "if-ne"):
                    if merge(st[rn(parts[1])], st[rn(parts[2])]) == "CONFLICT":
                        errs.append(f"{mname}@{pc}: if-eq conflict: {line}")
                else:
                    need(rn(parts[1]), "I")
                    need(rn(parts[2]), "I")
                prop(pc + 1, st)
                prop(tgt, st)
            elif op.startswith(("iget", "sget")):
                if op.startswith("iget"):
                    need(rn(parts[2]), "INIT_REF")
                ft = parts[-1].split(":")[-1]
                d = rn(parts[1])
                if ft in ("J", "D"):
                    set_w(st, d, ft + "_LO", ft + "_HI")
                elif ft == "F":
                    set_s(st, d, "F")
                elif ft in ("I", "Z", "B", "S", "C"):
                    set_s(st, d, "I")
                else:
                    set_s(st, d, ft)
                prop(pc + 1, st)
            elif op.startswith(("iput", "sput")):
                if op.startswith("iput"):
                    need(rn(parts[2]), "REF")
                ft = parts[-1].split(":")[-1]
                need(rn(parts[1]), ft if ft in ("J", "D", "F") else ("I" if ft in ("I", "Z", "B", "S", "C") else "INIT_REF"))
                prop(pc + 1, st)
            elif op.startswith("aget"):
                need(rn(parts[2]), "INIT_REF")
                need(rn(parts[3]), "I")
                arrt = st[rn(parts[2])]
                if op == "aget-wide":
                    ft = "D" if arrt == "[D" else "J"
                    set_w(st, rn(parts[1]), ft + "_LO", ft + "_HI")
                elif op == "aget-object":
                    set_s(st, rn(parts[1]), arrt[1:] if arrt.startswith("[") else "Ljava/lang/Object;")
                else:
                    set_s(st, rn(parts[1]), "I")
                prop(pc + 1, st)
            elif op.startswith("aput"):
                need(rn(parts[2]), "INIT_REF")
                need(rn(parts[3]), "I")
                prop(pc + 1, st)
            elif op in ("int-to-long", "int-to-double"):
                need(rn(parts[2]), "I")
                ft = "J" if op.endswith("long") else "D"
                set_w(st, rn(parts[1]), ft + "_LO", ft + "_HI")
                prop(pc + 1, st)
            elif op in ("long-to-double", "double-to-long"):
                src = "J" if op.startswith("long") else "D"
                dst = "D" if src == "J" else "J"
                need(rn(parts[2]), src)
                set_w(st, rn(parts[1]), dst + "_LO", dst + "_HI")
                prop(pc + 1, st)
            elif op in ("long-to-int", "double-to-int"):
                need(rn(parts[2]), "J" if op.startswith("long") else "D")
                set_s(st, rn(parts[1]), "I")
                prop(pc + 1, st)
            elif op == "int-to-float":
                need(rn(parts[2]), "I")
                set_s(st, rn(parts[1]), "F")
                prop(pc + 1, st)
            elif op == "float-to-int":
                need(rn(parts[2]), "F")
                set_s(st, rn(parts[1]), "I")
                prop(pc + 1, st)
            elif op == "neg-float":
                need(rn(parts[2]), "F")
                set_s(st, rn(parts[1]), "F")
                prop(pc + 1, st)
            elif op == "neg-int":
                need(rn(parts[2]), "I")
                set_s(st, rn(parts[1]), "I")
                prop(pc + 1, st)
            elif op.startswith(("add-float", "sub-float", "mul-float", "div-float", "rem-float")):
                if op.endswith("/2addr"):
                    need(rn(parts[1]), "F")
                    need(rn(parts[2]), "F")
                else:
                    need(rn(parts[2]), "F")
                    need(rn(parts[3]), "F")
                set_s(st, rn(parts[1]), "F")
                prop(pc + 1, st)
            elif op in ("cmpl-float", "cmpg-float", "cmpl-double", "cmpg-double", "cmp-long"):
                tp = "F" if "float" in op else ("D" if "double" in op else "J")
                need(rn(parts[2]), tp)
                need(rn(parts[3]), tp)
                set_s(st, rn(parts[1]), "I")
                prop(pc + 1, st)
            elif op.startswith(("add-double", "sub-double", "mul-double", "div-double")):
                if op.endswith("/2addr"):
                    need(rn(parts[1]), "D")
                    need(rn(parts[2]), "D")
                else:
                    need(rn(parts[2]), "D")
                    need(rn(parts[3]), "D")
                set_w(st, rn(parts[1]), "D_LO", "D_HI")
                prop(pc + 1, st)
            elif op.startswith(("add-long", "sub-long")):
                if op.endswith("/2addr"):
                    need(rn(parts[1]), "J")
                    need(rn(parts[2]), "J")
                else:
                    need(rn(parts[2]), "J")
                    need(rn(parts[3]), "J")
                set_w(st, rn(parts[1]), "J_LO", "J_HI")
                prop(pc + 1, st)
            elif op.startswith(("add-int", "sub-int", "mul-int", "div-int", "rem-int", "and-int", "or-int", "xor-int")):
                if op.endswith("/2addr"):
                    need(rn(parts[1]), "I")
                    need(rn(parts[2]), "I")
                elif "/lit" in op:
                    need(rn(parts[2]), "I")
                else:
                    need(rn(parts[2]), "I")
                    need(rn(parts[3]), "I")
                set_s(st, rn(parts[1]), "I")
                prop(pc + 1, st)
            elif op.startswith("invoke-"):
                tcls, sig = parts[-1].split("->")
                ep, _ = parse_params(sig, "invoke-static" in op, tcls)
                rm = re.search(r"\{([^}]*)\}", line).group(1).strip()
                regs = (
                    list(range(rn(rm.split("..")[0]), rn(rm.split("..")[1]) + 1))
                    if "/range" in op
                    else [rn(x) for x in rm.split(",") if x.strip()]
                )
                i = 0
                while i < len(ep):
                    et, r = ep[i], regs[i]
                    if et in ("J_LO", "D_LO"):
                        need(r, et[0])
                        i += 2
                    elif et in ("F", "I"):
                        need(r, et)
                        i += 1
                    else:
                        need(r, "REF" if (i == 0 and sig.startswith("<init>")) else "INIT_REF")
                        i += 1
                if sig.startswith("<init>") and regs and st[regs[0]].startswith("UNINIT:"):
                    u = st[regs[0]]
                    for k in range(total):
                        if st[k] == u:
                            st[k] = u[7:]
                prop(pc + 1, st)
            else:
                errs.append(f"{mname}@{pc}: unhandled op {line}")
                prop(pc + 1, st)
    return errs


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
    print("OK: home-apps-layout (660324) checks passed")


if __name__ == "__main__":
    main()
