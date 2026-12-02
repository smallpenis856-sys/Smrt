.class public final Lym3;
.super Ljava/lang/Object;

# interfaces
.implements Ldk5;


# instance fields
.field public final synthetic a:I

.field public final b:Ljava/lang/Object;


# direct methods
.method public constructor <init>()V
    .locals 2

    const/4 v0, 0x0

    iput v0, p0, Lym3;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Len0;

    sget-object v1, Lginlemon/flower/shell/android/SingletonApp;->e:Lginlemon/flowerfree/Hilt_SLApp;

    invoke-static {}, Ljf8;->d()Lginlemon/flower/shell/android/SingletonApp;

    const/16 v1, 0xb

    invoke-direct {v0, v1}, Len0;-><init>(I)V

    iput-object v0, p0, Lym3;->b:Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>(Lmf1;)V
    .locals 1

    const/4 v0, 0x1

    iput v0, p0, Lym3;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lym3;->b:Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public final a(Lel;Lnk5;Lqk5;Landroid/content/Context;)Landroid/graphics/Bitmap;
    .locals 19

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p3

    move-object/from16 v9, p4

    iget v3, v0, Lym3;->a:I

    iget-object v0, v0, Lym3;->b:Ljava/lang/Object;

    const/4 v4, 0x0

    const/4 v10, 0x0

    packed-switch v3, :pswitch_data_0

    iget-boolean v3, v2, Lqk5;->h:Z

    invoke-virtual {v9}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    check-cast v0, Lmf1;

    instance-of v5, v1, Ldj4;

    if-nez v5, :cond_1d

    if-eqz v3, :cond_1d

    sget v11, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v12, 0x1a

    if-le v11, v12, :cond_1d

    invoke-virtual {v9}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v6

    invoke-virtual {v6}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v6

    iget v6, v6, Landroid/content/res/Configuration;->uiMode:I

    and-int/lit8 v6, v6, 0x30

    const/16 v7, 0x20

    sget-object v13, Lhpb;->E:Lhpb;

    sget-object v14, Lhpb;->D:Lhpb;

    if-eq v6, v7, :cond_0

    move-object v15, v14

    move-object v15, v14

    goto :goto_0

    :cond_0
    move-object v15, v13

    move-object v15, v13

    :goto_0
    invoke-virtual {v15}, Lhpb;->g()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v0, v1, v6}, Lmf1;->v(Lel;Ljava/lang/String;)Ljava/io/File;

    move-result-object v6

    invoke-static {v6}, Lmw5;->h0(Ljava/io/File;)Landroid/graphics/Bitmap;

    move-result-object v6

    if-eqz v6, :cond_1

    new-instance v7, Landroid/graphics/drawable/BitmapDrawable;

    invoke-virtual {v9}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v8

    invoke-direct {v7, v8, v6}, Landroid/graphics/drawable/BitmapDrawable;-><init>(Landroid/content/res/Resources;Landroid/graphics/Bitmap;)V

    goto :goto_1

    :cond_1
    move-object v7, v10

    move-object v7, v10

    :goto_1
    if-nez v7, :cond_1e

    const/16 v6, 0x10

    if-ge v11, v12, :cond_3

    :cond_2
    move-object v3, v10

    move-object v3, v10

    goto :goto_3

    :cond_3
    iget-boolean v7, v2, Lqk5;->d:Z

    invoke-static {v9, v1, v7, v3, v6}, Lzm2;->Q(Landroid/content/Context;Lel;ZZI)Landroid/graphics/drawable/Drawable;

    move-result-object v3

    instance-of v7, v3, Lsn;

    if-eqz v7, :cond_4

    check-cast v3, Lsn;

    goto :goto_2

    :cond_4
    move-object v3, v10

    :goto_2
    if-eqz v3, :cond_2

    iget-object v3, v3, Lsn;->c:Landroid/graphics/drawable/Drawable;

    :goto_3
    if-nez v3, :cond_a

    instance-of v3, v1, Lginlemon/library/models/AppModel;

    if-eqz v3, :cond_5

    move-object v3, v1

    move-object v3, v1

    check-cast v3, Lginlemon/library/models/AppModel;

    iget-object v3, v3, Lginlemon/library/models/AppModel;->e:Ljava/lang/String;

    goto :goto_5

    :cond_5
    instance-of v3, v1, Luq2;

    if-eqz v3, :cond_6

    move-object v3, v1

    check-cast v3, Luq2;

    iget-object v3, v3, Luq2;->e:Ljava/lang/String;

    goto :goto_5

    :cond_6
    if-eqz v5, :cond_7

    :goto_4
    move-object v3, v10

    goto :goto_5

    :cond_7
    instance-of v3, v1, Lginlemon/library/models/ShortcutModel;

    if-eqz v3, :cond_9

    goto :goto_4

    :goto_5
    if-nez v3, :cond_8

    move-object v3, v10

    move-object v3, v10

    goto :goto_6

    :cond_8
    new-instance v5, Lj87;

    const/16 v7, 0x13

    invoke-direct {v5, v7}, Lj87;-><init>(I)V

    invoke-virtual {v5, v9, v3}, Lj87;->s(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/drawable/InsetDrawable;

    move-result-object v3

    goto :goto_6

    :cond_9
    invoke-static {}, Ly3;->p()V

    goto/16 :goto_16

    :cond_a
    :goto_6
    if-eqz v3, :cond_b

    new-instance v15, Lmj5;

    invoke-direct {v15, v9, v3}, Lmj5;-><init>(Landroid/content/Context;Landroid/graphics/drawable/Drawable;)V

    const/4 v7, 0x0

    const/16 v8, 0x1fd5

    move-object v4, v3

    const/16 v3, 0x100

    move-object v5, v4

    move-object v5, v4

    const/4 v4, 0x0

    move-object v6, v5

    move-object v6, v5

    const/4 v5, 0x0

    move-object/from16 v16, v6

    const/4 v6, 0x0

    invoke-static/range {v2 .. v8}, Lqk5;->a(Lqk5;IZZZLmi5;I)Lqk5;

    move-result-object v3

    invoke-virtual {v15, v3}, Lmj5;->b(Lqk5;)Landroid/graphics/Bitmap;

    move-result-object v3

    invoke-virtual {v14}, Lhpb;->g()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v1, v3, v4}, Lmf1;->H(Lel;Landroid/graphics/Bitmap;Ljava/lang/String;)V

    invoke-virtual {v13}, Lhpb;->g()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v1, v3, v4}, Lmf1;->H(Lel;Landroid/graphics/Bitmap;Ljava/lang/String;)V

    move-object/from16 v7, v16

    move-object/from16 v7, v16

    goto/16 :goto_11

    :cond_b
    move-object/from16 v3, p2

    iget-object v3, v3, Lnk5;->b:Ljava/lang/Integer;

    if-nez v3, :cond_c

    goto :goto_7

    :cond_c
    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v5

    if-nez v5, :cond_d

    const v3, 0x7f0800b2

    goto :goto_d

    :cond_d
    :goto_7
    if-nez v3, :cond_e

    goto :goto_8

    :cond_e
    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v5

    const/4 v7, 0x2

    if-ne v5, v7, :cond_f

    const v3, 0x7f0800b0

    goto :goto_d

    :cond_f
    :goto_8
    if-nez v3, :cond_10

    goto :goto_9

    :cond_10
    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v5

    const/4 v7, 0x6

    if-ne v5, v7, :cond_11

    const v3, 0x7f0800b4

    goto :goto_d

    :cond_11
    :goto_9
    if-nez v3, :cond_12

    goto :goto_a

    :cond_12
    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v5

    const/4 v7, 0x4

    if-ne v5, v7, :cond_13

    const v3, 0x7f0800b9

    goto :goto_d

    :cond_13
    :goto_a
    if-nez v3, :cond_14

    goto :goto_b

    :cond_14
    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v5

    const/4 v7, 0x1

    if-ne v5, v7, :cond_15

    const v3, 0x7f0800bb

    goto :goto_d

    :cond_15
    :goto_b
    if-nez v3, :cond_16

    goto :goto_c

    :cond_16
    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v5

    const/4 v7, 0x5

    if-ne v5, v7, :cond_17

    const v3, 0x7f0800bd

    goto :goto_d

    :cond_17
    :goto_c
    if-nez v3, :cond_18

    goto :goto_e

    :cond_18
    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    const/4 v5, 0x3

    if-ne v3, v5, :cond_19

    const v3, 0x7f0800b7

    :goto_d
    invoke-virtual {v9, v3}, Landroid/content/Context;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v3}, Le2b;->l(Landroid/graphics/drawable/Drawable;)Landroid/graphics/drawable/InsetDrawable;

    move-result-object v3

    goto :goto_f

    :cond_19
    :goto_e
    move-object v3, v10

    :goto_f
    if-eqz v3, :cond_1a

    :goto_10
    move-object v7, v3

    move-object v7, v3

    goto :goto_11

    :cond_1a
    iget-boolean v3, v2, Lqk5;->i:Z

    if-eqz v3, :cond_1b

    invoke-static {v9, v1, v4, v4, v6}, Lzm2;->Q(Landroid/content/Context;Lel;ZZI)Landroid/graphics/drawable/Drawable;

    move-result-object v3

    if-nez v3, :cond_1c

    :cond_1b
    move-object v7, v10

    goto :goto_11

    :cond_1c
    new-instance v13, Lmj5;

    invoke-direct {v13, v9, v3}, Lmj5;-><init>(Landroid/content/Context;Landroid/graphics/drawable/Drawable;)V

    const/4 v7, 0x0

    const/16 v8, 0x1fd7

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x1

    const/4 v6, 0x0

    invoke-static/range {v2 .. v8}, Lqk5;->a(Lqk5;IZZZLmi5;I)Lqk5;

    move-result-object v3

    invoke-virtual {v13, v3}, Lmj5;->b(Lqk5;)Landroid/graphics/Bitmap;

    move-result-object v3

    invoke-virtual {v15}, Lhpb;->f()Le04;

    move-result-object v4

    invoke-static {v3, v4}, Lkk5;->n(Landroid/graphics/Bitmap;Le04;)Landroid/graphics/Bitmap;

    move-result-object v3

    invoke-static {}, Lg0a;->k()V

    new-instance v4, Landroid/graphics/drawable/BitmapDrawable;

    invoke-virtual {v9}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v5

    invoke-direct {v4, v5, v3}, Landroid/graphics/drawable/BitmapDrawable;-><init>(Landroid/content/res/Resources;Landroid/graphics/Bitmap;)V

    invoke-static {v4}, Le2b;->k(Landroid/graphics/drawable/BitmapDrawable;)Landroid/graphics/drawable/InsetDrawable;

    move-result-object v3

    const/16 v4, 0x100

    invoke-static {v3, v4}, Lnjc;->W(Landroid/graphics/drawable/Drawable;I)Landroid/graphics/Bitmap;

    move-result-object v4

    invoke-virtual {v15}, Lhpb;->g()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v0, v1, v4, v5}, Lmf1;->H(Lel;Landroid/graphics/Bitmap;Ljava/lang/String;)V

    goto :goto_10

    :goto_11
    if-nez v7, :cond_1e

    :cond_1d
    move-object v13, v10

    move-object v13, v10

    goto :goto_15

    :cond_1e
    iget-object v0, v2, Lqk5;->j:Lmi5;

    invoke-static {v7}, Lnv0;->u0(Landroid/graphics/drawable/Drawable;)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    if-eqz v0, :cond_1f

    iget v3, v0, Lmi5;->b:I

    goto :goto_12

    :cond_1f
    const/4 v3, -0x1

    :goto_12
    invoke-virtual {v1, v3}, Landroid/graphics/drawable/Drawable;->setTint(I)V

    new-instance v14, Landroid/graphics/drawable/ColorDrawable;

    if-eqz v0, :cond_20

    iget v0, v0, Lmi5;->a:I

    goto :goto_13

    :cond_20
    const/high16 v0, -0x1000000

    :goto_13
    invoke-direct {v14, v0}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    iget v0, v2, Lqk5;->b:I

    int-to-float v0, v0

    const/high16 v3, 0x3fc00000    # 1.5f

    mul-float/2addr v0, v3

    invoke-static {v0}, Lsy6;->P(F)I

    move-result v0

    invoke-static {v1, v0}, Luw0;->Z(Landroid/graphics/drawable/Drawable;I)Lww4;

    move-result-object v0

    const/high16 v3, 0x3f800000    # 1.0f

    if-eqz v0, :cond_21

    invoke-virtual {v0}, Lww4;->a()F

    move-result v0

    goto :goto_14

    :cond_21
    move v0, v3

    :goto_14
    new-instance v13, Lsn;

    if-lt v11, v12, :cond_22

    invoke-static {}, Lg0a;->k()V

    sub-float/2addr v3, v0

    const/high16 v0, 0x40000000    # 2.0f

    div-float/2addr v3, v0

    invoke-static {v3, v1}, Le2b;->j(FLandroid/graphics/drawable/Drawable;)Landroid/graphics/drawable/InsetDrawable;

    move-result-object v1

    :cond_22
    move-object v15, v1

    const/16 v17, 0x0

    const/16 v18, 0xc

    const/16 v16, 0x0

    invoke-direct/range {v13 .. v18}, Lsn;-><init>(Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;FLandroid/graphics/drawable/Drawable;I)V

    :goto_15
    if-eqz v13, :cond_23

    new-instance v0, Lmj5;

    invoke-direct {v0, v9, v13}, Lmj5;-><init>(Landroid/content/Context;Landroid/graphics/drawable/Drawable;)V

    invoke-virtual {v0, v2}, Lmj5;->b(Lqk5;)Landroid/graphics/Bitmap;

    move-result-object v10

    :cond_23
    :goto_16
    return-object v10

    :pswitch_0
    check-cast v0, Len0;

    invoke-virtual {v9}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v3, v2, Lqk5;->c:Lkh5;

    instance-of v3, v3, Lxm3;

    if-eqz v3, :cond_29

    instance-of v3, v1, Lginlemon/library/models/AppModel;

    if-nez v3, :cond_28

    instance-of v3, v1, Luq2;

    if-eqz v3, :cond_24

    goto :goto_17

    :cond_24
    instance-of v3, v1, Lginlemon/library/models/ShortcutModel;

    if-eqz v3, :cond_25

    goto :goto_17

    :cond_25
    instance-of v3, v1, Ldj4;

    if-eqz v3, :cond_27

    goto :goto_17

    :cond_27
    invoke-static {}, Ly3;->p()V

    goto :goto_17

    :cond_28
    check-cast v1, Lginlemon/library/models/AppModel;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v0, v1, Lginlemon/library/models/AppModel;->e:Ljava/lang/String;

    iget-object v1, v1, Lginlemon/library/models/AppModel;->i:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v0, Lzj7;

    invoke-direct {v0, v4}, Lzj7;-><init>(I)V

    throw v0

    :cond_29
    :goto_17
    return-object v10

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
