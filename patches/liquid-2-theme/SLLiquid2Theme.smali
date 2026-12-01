.class public final Lginlemon/flower/glass/SLLiquid2Theme;
.super Ljava/lang/Object;

# interfaces
.implements Lzwa;


# instance fields
.field public final D:Lxc2;

.field public final e:Lg0c;

.field public final i:Lqt6;


# direct methods
.method public constructor <init>(Lg0c;)V
    .locals 3

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lginlemon/flower/glass/SLLiquid2Theme;->e:Lg0c;

    invoke-virtual {p1}, Lg0c;->a()Lqt6;

    move-result-object v0

    iput-object v0, p0, Lginlemon/flower/glass/SLLiquid2Theme;->i:Lqt6;

    new-instance v1, Lxc2;

    sget-object v2, Lqt6;->E:Lqt6;

    invoke-virtual {v0, v2}, Ljava/lang/Enum;->compareTo(Ljava/lang/Enum;)I

    move-result v0

    if-ltz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    invoke-direct {v1, p1, v0}, Lxc2;-><init>(Lg0c;Z)V

    iput-object v1, p0, Lginlemon/flower/glass/SLLiquid2Theme;->D:Lxc2;

    return-void
.end method


# virtual methods
.method public final a()Likb;
    .locals 8

    const v0, 0x3e4ccccd    # 0.2f

    const v1, 0x7f7f7f

    invoke-static {v1, v0}, Limc;->e(IF)I

    move-result v0

    iget-object p0, p0, Lginlemon/flower/glass/SLLiquid2Theme;->i:Lqt6;

    sget-object v1, Lqt6;->E:Lqt6;

    invoke-virtual {p0, v1}, Ljava/lang/Enum;->compareTo(Ljava/lang/Enum;)I

    move-result p0

    const/4 v1, 0x0

    sget-object v2, Lekb;->i:Lekb;

    sget-object v3, Lekb;->F:Lekb;

    const v4, 0xffffff

    const v5, 0xc8c8c8

    if-ltz p0, :cond_0

    new-instance p0, Likb;

    new-instance v6, Lhkb;

    invoke-direct {v6, v0, v3}, Lhkb;-><init>(ILekb;)V

    new-instance v0, Lhkb;

    const v3, 0x3f666666    # 0.9f

    invoke-static {v5, v3}, Limc;->e(IF)I

    move-result v3

    invoke-direct {v0, v3, v2}, Lhkb;-><init>(ILekb;)V

    filled-new-array {v6, v0}, [Lhkb;

    move-result-object v0

    invoke-static {v0}, Lhgb;->T([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    const v2, 0x3f19999a    # 0.6f

    invoke-static {v4, v2}, Limc;->e(IF)I

    move-result v2

    invoke-direct {p0, v1, v2, v0}, Likb;-><init>(IILjava/util/List;)V

    return-object p0

    :cond_0
    new-instance p0, Likb;

    new-instance v6, Lhkb;

    invoke-direct {v6, v0, v3}, Lhkb;-><init>(ILekb;)V

    new-instance v0, Lhkb;

    const/high16 v3, 0x3f000000    # 0.5f

    invoke-static {v5, v3}, Limc;->e(IF)I

    move-result v3

    invoke-direct {v0, v3, v2}, Lhkb;-><init>(ILekb;)V

    filled-new-array {v6, v0}, [Lhkb;

    move-result-object v0

    invoke-static {v0}, Lhgb;->T([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    const v2, 0x3df5c28f    # 0.12f

    invoke-static {v4, v2}, Limc;->e(IF)I

    move-result v2

    invoke-direct {p0, v1, v2, v0}, Likb;-><init>(IILjava/util/List;)V

    return-object p0
.end method

.method public final c()Lskb;
    .locals 26

    move-object/from16 v0, p0

    const/4 v1, -0x1

    const v2, 0x3ef5c28f    # 0.48f

    invoke-static {v1, v2}, Limc;->e(IF)I

    move-result v21

    iget-object v4, v0, Lginlemon/flower/glass/SLLiquid2Theme;->e:Lg0c;

    iget v5, v4, Lg0c;->h:I

    const/4 v6, 0x0

    const/4 v9, 0x4

    const/4 v10, 0x3

    const/4 v11, 0x2

    const/4 v12, 0x1

    const/16 v13, 0x50

    iget-object v14, v0, Lginlemon/flower/glass/SLLiquid2Theme;->i:Lqt6;

    if-ge v5, v13, :cond_3

    invoke-virtual {v14}, Ljava/lang/Enum;->ordinal()I

    move-result v2

    const v3, 0x191a1c

    if-eqz v2, :cond_1

    if-eq v2, v12, :cond_1

    if-eq v2, v11, :cond_1

    if-eq v2, v10, :cond_2

    if-ne v2, v9, :cond_0

    const v3, 0x222224

    const v5, 0x3e6147ae    # 0.22f

    goto :goto_0

    :cond_0
    invoke-static {}, Ly3;->p()V

    return-object v6

    :cond_1
    const v5, 0x3ee66666    # 0.45f

    goto :goto_0

    :cond_2
    const v5, 0x3ea3d70a    # 0.32f

    :goto_0
    invoke-static {v3, v5}, Limc;->e(IF)I

    move-result v18

    const v2, 0x3df5c28f    # 0.12f

    invoke-static {v1, v2}, Limc;->e(IF)I

    move-result v19

    sget-object v20, Lekb;->i:Lekb;

    goto :goto_3

    :cond_3
    invoke-virtual {v14}, Ljava/lang/Enum;->ordinal()I

    move-result v2

    const v3, 0xffffff

    if-eqz v2, :cond_6

    if-eq v2, v12, :cond_6

    if-eq v2, v11, :cond_7

    if-eq v2, v10, :cond_5

    if-ne v2, v9, :cond_4

    const/high16 v2, -0x1000000

    const v5, 0x3df5c28f    # 0.12f

    invoke-static {v2, v5}, Limc;->e(IF)I

    move-result v18

    const v5, 0x3e4ccccd    # 0.2f

    invoke-static {v3, v5}, Limc;->e(IF)I

    move-result v19

    sget-object v20, Lekb;->i:Lekb;

    goto :goto_3

    :cond_4
    invoke-static {}, Ly3;->p()V

    return-object v6

    :cond_5
    const v5, 0x3e4ccccd    # 0.2f

    goto :goto_1

    :cond_6
    const v5, 0x3df5c28f    # 0.12f

    goto :goto_1

    :cond_7
    const v5, 0x3e19999a    # 0.15f

    :goto_1
    invoke-static {v3, v5}, Limc;->e(IF)I

    move-result v18

    const v5, 0x9c9c9c

    const v6, 0x3da3d70a    # 0.08f

    invoke-static {v5, v6}, Limc;->e(IF)I

    move-result v19

    sget-object v20, Lekb;->D:Lekb;

    :goto_3
    new-instance v15, Lnkb;

    sget-object v22, Ljkb;->F:Ljkb;

    const/16 v16, 0x6

    const/16 v17, 0x32

    const/high16 v23, 0x41800000    # 16.0f

    const/high16 v24, 0x42300000    # 44.0f

    const/high16 v25, 0x3f800000    # 1.0f

    invoke-direct/range {v15 .. v25}, Lnkb;-><init>(IIIILekb;ILjkb;FFF)V

    const/4 v1, 0x1

    iput-boolean v1, v15, Lnkb;->k:Z

    new-instance v3, Lkkb;

    const/16 v5, 0x26

    const/16 v6, 0x32

    move/from16 v7, v18

    move/from16 v8, v19

    invoke-direct {v3, v5, v6, v7, v8}, Lkkb;-><init>(IIII)V

    invoke-virtual {v0}, Lginlemon/flower/glass/SLLiquid2Theme;->a()Likb;

    move-result-object v1

    iget-object v2, v0, Lginlemon/flower/glass/SLLiquid2Theme;->D:Lxc2;

    invoke-virtual {v2, v3, v1}, Lxc2;->d(Lpkb;Likb;)Lgkb;

    move-result-object v1

    new-instance v2, Lskb;

    invoke-static {v4}, Lul8;->e(Lg0c;)Lrkb;

    move-result-object v4

    new-instance v5, Ldkb;

    new-instance v6, Lqkb;

    invoke-virtual {v0}, Lginlemon/flower/glass/SLLiquid2Theme;->a()Likb;

    move-result-object v7

    invoke-direct {v6, v7, v1}, Lqkb;-><init>(Likb;Lgkb;)V

    invoke-direct {v5, v15, v1, v6}, Ldkb;-><init>(Lpkb;Lgkb;Lqkb;)V

    new-instance v3, Ldkb;

    new-instance v6, Lqkb;

    invoke-virtual {v0}, Lginlemon/flower/glass/SLLiquid2Theme;->a()Likb;

    move-result-object v0

    invoke-direct {v6, v0, v1}, Lqkb;-><init>(Likb;Lgkb;)V

    invoke-direct {v3, v15, v1, v6}, Ldkb;-><init>(Lpkb;Lgkb;Lqkb;)V

    sget-object v0, Lqt6;->E:Lqt6;

    invoke-virtual {v14, v0}, Ljava/lang/Enum;->compareTo(Ljava/lang/Enum;)I

    move-result v0

    if-ltz v0, :cond_8

    goto :goto_4

    :cond_8
    const/4 v12, 0x0

    :goto_4
    invoke-direct {v2, v4, v5, v3, v12}, Lskb;-><init>(Lrkb;Ldkb;Ldkb;Z)V

    return-object v2
.end method
