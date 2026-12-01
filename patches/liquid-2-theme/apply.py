#!/usr/bin/env python3
"""
Apply the Launcher OS -> Smart Launcher 'Liquid 2' global theme patch to a
decoded apktool tree (default: /tmp/work/sl_dec).

Idempotent: safe to run on a clean decode of SmartLauncher-FolderGlassPanelTest.apk
(versionCode 660312 -> 660313).
"""
from __future__ import annotations

import pathlib
import shutil
import sys

HERE = pathlib.Path(__file__).resolve().parent


def replace_once(path: pathlib.Path, old: str, new: str) -> None:
    text = path.read_text(encoding="utf-8")
    if new in text and old not in text:
        print(f"  [skip] already patched: {path.name}")
        return
    count = text.count(old)
    assert count == 1, f"{path}: expected 1 match, found {count} for:\n{old[:200]}"
    path.write_text(text.replace(old, new, 1), encoding="utf-8")
    print(f"  [ok] patched {path.name}")


def apply_patch(dec_dir: pathlib.Path) -> None:
    assert dec_dir.is_dir(), f"Decoded APK directory not found: {dec_dir}"

    # 1. Copy new Launcher OS shader + theme classes into smali_classes4
    glass_dir = dec_dir / "smali_classes4" / "ginlemon" / "flower" / "glass"
    glass_dir.mkdir(parents=True, exist_ok=True)
    for fname in ("SLLiquid2Shader.smali", "SLLiquid2Theme.smali"):
        shutil.copyfile(HERE / fname, glass_dir / fname)
        print(f"  [ok] copied {fname} -> smali_classes4/ginlemon/flower/glass/")

    # 2. Add string resources liquid_2 (0x7f13085a) & liquid_2_descr (0x7f13085b)
    replace_once(
        dec_dir / "res" / "values" / "strings.xml",
        '    <string name="liquid_glass">Liquid Glass</string>\n'
        '    <string name="liquid_glass_descr">Dynamic translucent surfaces with flowing highlights for a fluid effect.</string>',
        '    <string name="liquid_glass">Liquid Glass</string>\n'
        '    <string name="liquid_glass_descr">Dynamic translucent surfaces with flowing highlights for a fluid effect.</string>\n'
        '    <string name="liquid_2">Liquid 2</string>\n'
        '    <string name="liquid_2_descr">Launcher OS liquid lens refraction with corner dispersion and rim highlights.</string>',
    )

    replace_once(
        dec_dir / "res" / "values" / "public.xml",
        '    <public type="string" name="your_launcher_has_been_update" id="0x7f130859" />',
        '    <public type="string" name="your_launcher_has_been_update" id="0x7f130859" />\n'
        '    <public type="string" name="liquid_2" id="0x7f13085a" />\n'
        '    <public type="string" name="liquid_2_descr" id="0x7f13085b" />',
    )

    # 3. Patch Lzb6 enum (add LIQUID_2 = K, ordinal 5, pref key "liquid_2")
    replace_once(
        dec_dir / "smali" / "zb6.smali",
        """.field public static final enum H:Lzb6;

.field public static final synthetic I:[Lzb6;""",
        """.field public static final enum H:Lzb6;

.field public static final enum K:Lzb6;

.field public static final synthetic I:[Lzb6;""",
    )

    replace_once(
        dec_dir / "smali" / "zb6.smali",
        """.method static constructor <clinit>()V
    .locals 8""",
        """.method static constructor <clinit>()V
    .locals 9""",
    )

    replace_once(
        dec_dir / "smali" / "zb6.smali",
        """    sput-object v4, Lzb6;->H:Lzb6;

    filled-new-array {v0, v1, v2, v3, v4}, [Lzb6;""",
        """    sput-object v4, Lzb6;->H:Lzb6;

    new-instance v5, Lzb6;

    const/4 v6, 0x5

    const-string v7, "liquid_2"

    const-string v8, "LIQUID_2"

    invoke-direct {v5, v8, v6, v7}, Lzb6;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v5, Lzb6;->K:Lzb6;

    filled-new-array/range {v0 .. v5}, [Lzb6;""",
    )

    # 4. Patch Lkt2.a() to resolve LIQUID_2 -> SLLiquid2Theme
    replace_once(
        dec_dir / "smali" / "kt2.smali",
        """    if-ne v0, v4, :cond_1

    const/4 v8, 0x4

    iget-boolean v0, v1, Lg0c;->l:Z

    if-eqz v0, :cond_5

    const/4 v8, 0x7

    sget-object v3, Lzb6;->H:Lzb6;

    const/4 v8, 0x1

    goto :goto_0

    :cond_1
    invoke-static {}, Ly3;->p()V

    const/4 v8, 0x7

    return-object v2""",
        """    if-eq v0, v4, :cond_liq1

    const/4 v8, 0x5

    if-ne v0, v8, :cond_1

    iget-boolean v0, v1, Lg0c;->l:Z

    if-eqz v0, :cond_5

    sget-object v3, Lzb6;->K:Lzb6;

    goto :goto_0

    :cond_liq1
    iget-boolean v0, v1, Lg0c;->l:Z

    if-eqz v0, :cond_5

    sget-object v3, Lzb6;->H:Lzb6;

    goto :goto_0

    :cond_1
    invoke-static {}, Ly3;->p()V

    return-object v2""",
    )

    replace_once(
        dec_dir / "smali" / "kt2.smali",
        """    if-ne v0, v4, :cond_6

    new-instance p0, Lrm6;

    const/4 v8, 0x0

    invoke-direct {p0, v1}, Lrm6;-><init>(Lg0c;)V

    goto :goto_2

    :cond_6
    invoke-static {}, Ly3;->p()V

    return-object v2""",
        """    if-eq v0, v4, :cond_liq1_inst

    const/4 v8, 0x5

    if-ne v0, v8, :cond_6

    new-instance p0, Lginlemon/flower/glass/SLLiquid2Theme;

    invoke-direct {p0, v1}, Lginlemon/flower/glass/SLLiquid2Theme;-><init>(Lg0c;)V

    goto :goto_2

    :cond_liq1_inst
    new-instance p0, Lrm6;

    invoke-direct {p0, v1}, Lrm6;-><init>(Lg0c;)V

    goto :goto_2

    :cond_6
    invoke-static {}, Ly3;->p()V

    return-object v2""",
    )

    # 5. Patch Lhr5.a0(Lzb6;)I -> title string res ID for Liquid 2 (0x7f13085a)
    replace_once(
        dec_dir / "smali_classes2" / "hr5.smali",
        """    const/4 v0, 0x4

    const/4 v1, 0x0

    if-ne p0, v0, :cond_0

    const p0, 0x7f1303ef

    const/4 v1, 0x4

    return p0

    :cond_0
    invoke-static {}, Ly3;->p()V""",
        """    const/4 v0, 0x4

    if-eq p0, v0, :cond_liq1_title

    const/4 v0, 0x5

    if-ne p0, v0, :cond_0

    const p0, 0x7f13085a

    return p0

    :cond_liq1_title
    const p0, 0x7f1303ef

    return p0

    :cond_0
    invoke-static {}, Ly3;->p()V""",
    )

    # 6. Patch Lm5b.g (description subtitle in Fine Tune card) and Lm5b.i (Global Theme picker list)
    replace_once(
        dec_dir / "smali_classes2" / "m5b.smali",
        """    const/4 v2, 0x3

    if-eq v0, v2, :cond_7

    if-ne v0, v7, :cond_6

    const v0, 0x7f1303f0

    goto :goto_5

    :cond_6
    invoke-static {}, Ly3;->p()V

    return-void""",
        """    const/4 v2, 0x3

    if-eq v0, v2, :cond_7

    if-eq v0, v7, :cond_liq1_descr

    const/4 v2, 0x5

    if-ne v0, v2, :cond_6

    const v0, 0x7f13085b

    goto :goto_5

    :cond_liq1_descr
    const v0, 0x7f1303f0

    goto :goto_5

    :cond_6
    invoke-static {}, Ly3;->p()V

    return-void""",
    )

    replace_once(
        dec_dir / "smali_classes2" / "m5b.smali",
        """    :goto_e
    sget-object v7, Lzb6;->H:Lzb6;

    invoke-interface {v12, v7}, Les4;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ljava/lang/Boolean;

    invoke-virtual {v12}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v22

    new-instance v18, Lz29;

    const/16 v23, 0x10

    move-object/from16 v19, v7

    move-object/from16 v19, v7

    invoke-direct/range {v18 .. v23}, Lz29;-><init>(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/String;ZI)V

    move-object/from16 v7, v18

    move-object/from16 v7, v18

    filled-new-array {v1, v15, v10, v4, v7}, [Lz29;

    move-result-object v1""",
        """    :goto_e
    sget-object v7, Lzb6;->H:Lzb6;

    invoke-interface {v12, v7}, Les4;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v16

    check-cast v16, Ljava/lang/Boolean;

    invoke-virtual/range {v16 .. v16}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v22

    new-instance v18, Lz29;

    const/16 v23, 0x10

    move-object/from16 v19, v7

    invoke-direct/range {v18 .. v23}, Lz29;-><init>(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/String;ZI)V

    move-object/from16 v7, v18

    const v16, 0x7f13085a

    move/from16 v8, v16

    invoke-static {v8, v13}, Lag8;->r(ILc52;)Ljava/lang/String;

    move-result-object v20

    sget-object v8, Lzb6;->K:Lzb6;

    invoke-interface {v12, v8}, Les4;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ljava/lang/Boolean;

    invoke-virtual {v12}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v22

    new-instance v18, Lz29;

    const/16 v23, 0x10

    move-object/from16 v19, v8

    invoke-direct/range {v18 .. v23}, Lz29;-><init>(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/String;ZI)V

    move-object/from16 v12, v18

    const/4 v8, 0x6

    new-array v8, v8, [Lz29;

    const/16 v16, 0x0

    aput-object v1, v8, v16

    const/16 v16, 0x1

    aput-object v15, v8, v16

    const/16 v16, 0x2

    aput-object v10, v8, v16

    const/16 v16, 0x3

    aput-object v4, v8, v16

    const/16 v16, 0x4

    aput-object v7, v8, v16

    const/16 v16, 0x5

    aput-object v12, v8, v16

    move-object v1, v8

    const/4 v8, 0x0""",
    )

    # 7. Patch Lzq5.p(Lzb6;ZZZ)Z (theme availability check)
    replace_once(
        dec_dir / "smali_classes2" / "zq5.smali",
        """    const/4 v2, 0x4

    if-ne v0, v2, :cond_0

    goto :goto_0

    :cond_0
    const/4 v4, 0x4

    invoke-static {}, Ly3;->p()V

    const/4 v4, 0x1

    return v3

    :cond_1
    :goto_0
    sget-object v0, Lzb6;->H:Lzb6;

    const/4 v4, 0x4

    if-ne p0, v0, :cond_2""",
        """    const/4 v2, 0x4

    if-eq v0, v2, :cond_1

    const/4 v2, 0x5

    if-ne v0, v2, :cond_0

    goto :goto_0

    :cond_0
    const/4 v4, 0x4

    invoke-static {}, Ly3;->p()V

    const/4 v4, 0x1

    return v3

    :cond_1
    :goto_0
    sget-object v0, Lzb6;->H:Lzb6;

    if-eq p0, v0, :cond_need_agsl

    sget-object v0, Lzb6;->K:Lzb6;

    if-ne p0, v0, :cond_2

    :cond_need_agsl""",
    )

    # 8. Patch Ll8b.invoke (API 33+ badge in theme picker)
    replace_once(
        dec_dir / "smali_classes2" / "l8b.smali",
        """    sget-object p3, Lzb6;->H:Lzb6;

    if-ne p1, p3, :cond_3""",
        """    sget-object p3, Lzb6;->H:Lzb6;

    if-eq p1, p3, :cond_is_liquid

    sget-object p3, Lzb6;->K:Lzb6;

    if-ne p1, p3, :cond_3

    :cond_is_liquid""",
    )

    # 9. Patch Lys8.invoke (click gate for API 33+ themes)
    replace_once(
        dec_dir / "smali_classes2" / "ys8.smali",
        """    sget-object v0, Lzb6;->H:Lzb6;

    const/4 v4, 0x5

    if-ne p1, v0, :cond_0""",
        """    sget-object v0, Lzb6;->H:Lzb6;

    if-eq p1, v0, :cond_is_liq_click

    sget-object v0, Lzb6;->K:Lzb6;

    if-ne p1, v0, :cond_0

    :cond_is_liq_click""",
    )

    # 10. Patch Lnkb (add public k:Z field, preserve in g(), include in equals() and hashCode())
    replace_once(
        dec_dir / "smali" / "nkb.smali",
        """.field public final j:F


# direct methods""",
        """.field public final j:F

.field public k:Z


# direct methods""",
    )

    replace_once(
        dec_dir / "smali" / "nkb.smali",
        """    new-instance v0, Lnkb;

    invoke-direct/range {v0 .. v10}, Lnkb;-><init>(IIIILekb;ILjkb;FFF)V

    return-object v0""",
        """    iget-boolean p0, p0, Lnkb;->k:Z

    new-instance v0, Lnkb;

    invoke-direct/range {v0 .. v10}, Lnkb;-><init>(IIIILekb;ILjkb;FFF)V

    iput-boolean p0, v0, Lnkb;->k:Z

    return-object v0""",
    )

    replace_once(
        dec_dir / "smali" / "nkb.smali",
        """    iget p0, p0, Lnkb;->j:F

    const/4 v4, 0x1

    iget p1, p1, Lnkb;->j:F

    invoke-static {p0, p1}, Ljava/lang/Float;->compare(FF)I

    move-result p0

    const/4 v4, 0x2

    if-eqz p0, :cond_b

    return v2

    :cond_b
    const/4 v4, 0x2

    return v0""",
        """    iget v1, p0, Lnkb;->j:F

    iget v3, p1, Lnkb;->j:F

    invoke-static {v1, v3}, Ljava/lang/Float;->compare(FF)I

    move-result v1

    if-eqz v1, :cond_b

    return v2

    :cond_b
    iget-boolean p0, p0, Lnkb;->k:Z

    iget-boolean p1, p1, Lnkb;->k:Z

    if-eq p0, p1, :cond_c

    return v2

    :cond_c
    return v0""",
    )

    replace_once(
        dec_dir / "smali" / "nkb.smali",
        """    iget p0, p0, Lnkb;->j:F

    invoke-static {p0}, Ljava/lang/Float;->hashCode(F)I

    move-result p0

    const/4 v3, 0x0

    add-int/2addr p0, v0

    const/4 v3, 0x6

    return p0""",
        """    iget v2, p0, Lnkb;->j:F

    invoke-static {v0, v2, v1}, Ldl2;->c(IFI)I

    move-result v0

    iget-boolean p0, p0, Lnkb;->k:Z

    invoke-static {p0}, Ljava/lang/Boolean;->hashCode(Z)I

    move-result p0

    add-int/2addr p0, v0

    return p0""",
    )

    # 11. Patch Lt7b.C so Fine Tune shows Liquid 2's actual default height/amount (16dp / 44dp)
    replace_once(
        dec_dir / "smali_classes2" / "t7b.smali",
        """    invoke-static {p1}, Lt7b;->B(Lk8b;)V

    iget-object p0, p1, Lk8b;->k:Lgyb;""",
        """    invoke-static {p1}, Lt7b;->B(Lk8b;)V

    iget-object p0, p1, Lk8b;->i:Lgyb;

    iget v1, v0, Lnkb;->h:F

    invoke-static {v1}, Lsy6;->P(F)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    iput-object v1, p0, Lgyb;->c:Ljava/lang/Object;

    iget-object p0, p1, Lk8b;->j:Lgyb;

    iget v1, v0, Lnkb;->i:F

    invoke-static {v1}, Lsy6;->P(F)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    iput-object v1, p0, Lgyb;->c:Ljava/lang/Object;

    iget-object p0, p1, Lk8b;->k:Lgyb;""",
    )

    # 12. Patch Lzs0.<init> and Lzs0.b to route Liquid 2 (Lnkb.k == true) to SLLiquid2Shader
    replace_once(
        dec_dir / "smali" / "zs0.smali",
        """    new-instance p1, Landroid/graphics/BitmapShader;

    sget-object v2, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    invoke-direct {p1, v0, v2, v2}, Landroid/graphics/BitmapShader;-><init>(Landroid/graphics/Bitmap;Landroid/graphics/Shader$TileMode;Landroid/graphics/Shader$TileMode;)V

    invoke-static {p1}, Lmm;->m(Landroid/graphics/BitmapShader;)V

    invoke-static {v6, v7}, Lta5;->t(J)Landroid/graphics/RuntimeShader;

    move-result-object v0""",
        """    iget-object p1, p0, Lzs0;->a:Lws0;

    iget-object p1, p1, Lws0;->a:Lpkb;

    check-cast p1, Lnkb;

    iget-boolean v2, p1, Lnkb;->k:Z

    new-instance p1, Landroid/graphics/BitmapShader;

    sget-object v3, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    invoke-direct {p1, v0, v3, v3}, Landroid/graphics/BitmapShader;-><init>(Landroid/graphics/Bitmap;Landroid/graphics/Shader$TileMode;Landroid/graphics/Shader$TileMode;)V

    invoke-static {p1}, Lmm;->m(Landroid/graphics/BitmapShader;)V

    if-eqz v2, :cond_stock_shader

    invoke-static {v6, v7}, Lginlemon/flower/glass/SLLiquid2Shader;->create(J)Landroid/graphics/RuntimeShader;

    move-result-object v0

    goto :goto_shader_ready

    :cond_stock_shader
    invoke-static {v6, v7}, Lta5;->t(J)Landroid/graphics/RuntimeShader;

    move-result-object v0

    :goto_shader_ready""",
    )

    replace_once(
        dec_dir / "smali" / "zs0.smali",
        """    :cond_4
    iget-wide v0, v0, Lzs0;->f:J

    iget-object v2, v2, Lnkb;->g:Ljkb;

    move-wide/from16 v25, v0

    move-object/from16 v27, v2

    move-object/from16 v27, v2

    move-object/from16 v18, v3

    move-object/from16 v18, v3

    invoke-static/range {v15 .. v27}, Lcs5;->h0(Landroid/graphics/Shader;J[FFFJJJLjkb;)V

    return-void""",
        """    :cond_4
    iget-wide v0, v0, Lzs0;->f:J

    iget-boolean v4, v2, Lnkb;->k:Z

    iget-object v2, v2, Lnkb;->g:Ljkb;

    move-wide/from16 v25, v0

    move-object/from16 v27, v2

    move-object/from16 v18, v3

    invoke-static/range {v15 .. v27}, Lcs5;->h0(Landroid/graphics/Shader;J[FFFJJJLjkb;)V

    if-eqz v4, :cond_not_liq2

    invoke-static {v15}, Lginlemon/flower/glass/SLLiquid2Shader;->bindExtras(Landroid/graphics/Shader;)V

    :cond_not_liq2
    return-void""",
    )

    # 13. Bump versionCode 660312 -> 660314 in apktool.yml
    replace_once(
        dec_dir / "apktool.yml",
        "  versionCode: 660312",
        "  versionCode: 660314",
    )


if __name__ == "__main__":
    target = pathlib.Path(sys.argv[1]) if len(sys.argv) > 1 else pathlib.Path("/tmp/work/sl_dec")
    print(f"Applying Liquid 2 theme patch to {target} ...")
    apply_patch(target)
    print("Done.")
