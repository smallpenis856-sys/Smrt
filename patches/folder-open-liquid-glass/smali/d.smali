.class public final Ld;
.super Ljava/lang/Object;

# interfaces
.implements Ldk5;


# instance fields
.field public final synthetic a:I


# direct methods
.method public synthetic constructor <init>(I)V
    .locals 0

    iput p1, p0, Ld;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static b(Landroid/content/Context;Lel;Ljava/lang/String;)Landroid/graphics/drawable/Drawable;
    .locals 5

    const/4 v4, 0x2

    instance-of v0, p1, Lginlemon/library/models/AppModel;

    const/4 v4, 0x4

    const/4 v1, 0x0

    const/4 v4, 0x3

    if-eqz v0, :cond_1

    invoke-static {p2}, Lkua;->k0(Ljava/lang/CharSequence;)Z

    move-result v0

    const/4 v4, 0x2

    if-eqz v0, :cond_0

    const/4 v4, 0x1

    goto :goto_0

    :cond_0
    :try_start_0
    const/4 v4, 0x6

    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    const/4 v4, 0x7

    invoke-virtual {v0, p2}, Landroid/content/pm/PackageManager;->getResourcesForApplication(Ljava/lang/String;)Landroid/content/res/Resources;

    move-result-object v0

    const/4 v4, 0x2

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;
    :try_end_0
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    const/4 v4, 0x4

    check-cast p1, Lginlemon/library/models/AppModel;

    iget-object p1, p1, Lginlemon/library/models/AppModel;->i:Ljava/lang/String;

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v2

    const/4 v4, 0x2

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const/4 v4, 0x4

    invoke-virtual {p1, v2}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const/4 v4, 0x3

    const-string v2, "-"

    const/4 v4, 0x3

    const-string v3, "_"

    const-string v3, "_"

    invoke-static {p1, v2, v3}, Lrua;->S(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const/4 v4, 0x1

    const-string v2, "."

    const/4 v4, 0x7

    invoke-static {p1, v2, v3}, Lrua;->S(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const/4 v4, 0x2

    const-string v2, "$"

    const-string v2, "$"

    invoke-static {p1, v2, v3}, Lrua;->S(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const/4 v4, 0x4

    const-string v2, "absdwerl"

    const-string v2, "drawable"

    invoke-virtual {v0, p1, v2, p2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    const/4 v4, 0x2

    if-lez p1, :cond_1

    :try_start_1
    const/4 v4, 0x0

    invoke-static {p0, p1}, Landroidx/appcompat/content/res/AppCompatResources;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object p0
    :try_end_1
    .catch Landroid/content/res/Resources$NotFoundException; {:try_start_1 .. :try_end_1} :catch_0

    const/4 v4, 0x4

    return-object p0

    :catch_0
    :cond_1
    :goto_0
    const/4 v4, 0x5

    return-object v1
.end method


# virtual methods
.method public final a(Lel;Lnk5;Lqk5;Landroid/content/Context;)Landroid/graphics/Bitmap;
    .locals 19

    move-object/from16 v1, p1

    move-object/from16 v1, p1

    move-object/from16 v0, p2

    move-object/from16 v8, p3

    move-object/from16 v8, p3

    move-object/from16 v2, p0

    move-object/from16 v2, p0

    move-object/from16 v3, p4

    iget v2, v2, Ld;->a:I

    const/4 v9, -0x1

    const/high16 v10, -0x1000000

    const/4 v4, 0x1

    const/4 v5, 0x0

    const/4 v11, 0x0

    packed-switch v2, :pswitch_data_0

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-boolean v0, v8, Lqk5;->d:Z

    iget-boolean v2, v8, Lqk5;->h:Z

    iget-boolean v4, v8, Lqk5;->l:Z

    invoke-static {v3, v1, v0, v2, v4}, Lzm2;->P(Landroid/content/Context;Lel;ZZZ)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    if-eqz v0, :cond_0

    new-instance v1, Lmj5;

    invoke-direct {v1, v3, v0}, Lmj5;-><init>(Landroid/content/Context;Landroid/graphics/drawable/Drawable;)V

    invoke-virtual {v1, v8}, Lmj5;->b(Lqk5;)Landroid/graphics/Bitmap;

    move-result-object v11

    :cond_0
    return-object v11

    :pswitch_0
    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget v6, v8, Lqk5;->b:I

    instance-of v2, v1, Ldj4;

    if-eqz v2, :cond_1

    goto/16 :goto_d

    :cond_1
    iget-object v2, v8, Lqk5;->c:Lkh5;

    iget-object v2, v2, Lkh5;->a:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    :try_start_0
    new-instance v7, Lef0;

    invoke-direct {v7, v3, v2}, Lef0;-><init>(Landroid/content/Context;Ljava/lang/String;)V
    :try_end_0
    .catch Lsf5; {:try_start_0 .. :try_end_0} :catch_0

    move-object v14, v7

    goto :goto_0

    :catch_0
    move-object v14, v11

    move-object v14, v11

    :goto_0
    if-nez v14, :cond_2

    goto/16 :goto_d

    :cond_2
    iget-object v2, v0, Lnk5;->b:Ljava/lang/Integer;

    if-eqz v2, :cond_3

    goto :goto_1

    :cond_3
    move v4, v5

    :goto_1
    if-eqz v2, :cond_4

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    goto :goto_2

    :cond_4
    move v2, v5

    :goto_2
    iget-object v0, v0, Lnk5;->a:Landroid/graphics/drawable/Drawable;

    if-nez v0, :cond_8

    iget-boolean v0, v8, Lqk5;->d:Z

    instance-of v7, v1, Lginlemon/library/models/AppModel;

    if-eqz v7, :cond_5

    move-object v0, v11

    move-object v0, v11

    goto :goto_4

    :cond_5
    instance-of v7, v1, Luq2;

    if-nez v7, :cond_7

    instance-of v7, v1, Ldj4;

    if-nez v7, :cond_7

    instance-of v7, v1, Lginlemon/library/models/ShortcutModel;

    if-eqz v7, :cond_6

    goto :goto_3

    :cond_6
    invoke-static {}, Ly3;->p()V

    goto/16 :goto_d

    :cond_7
    :goto_3
    const/16 v7, 0x10

    invoke-static {v3, v1, v0, v5, v7}, Lzm2;->Q(Landroid/content/Context;Lel;ZZI)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    :cond_8
    :goto_4
    if-eqz v0, :cond_9

    invoke-static {v0, v6}, Lnjc;->W(Landroid/graphics/drawable/Drawable;I)Landroid/graphics/Bitmap;

    move-result-object v0

    move-object/from16 v16, v0

    goto :goto_5

    :cond_9
    move-object/from16 v16, v11

    :goto_5
    instance-of v0, v1, Lginlemon/library/models/AppModel;

    if-eqz v0, :cond_a

    new-instance v0, Ltf5;

    check-cast v1, Lginlemon/library/models/AppModel;

    iget-object v3, v1, Lginlemon/library/models/AppModel;->e:Ljava/lang/String;

    iget-object v5, v1, Lginlemon/library/models/AppModel;->i:Ljava/lang/String;

    iget v1, v1, Lginlemon/library/models/AppModel;->D:I

    invoke-direct {v0, v1, v3, v5}, Ltf5;-><init>(ILjava/lang/String;Ljava/lang/String;)V

    goto :goto_6

    :cond_a
    instance-of v0, v1, Luq2;

    if-eqz v0, :cond_b

    new-instance v0, Luf5;

    check-cast v1, Luq2;

    iget-object v3, v1, Luq2;->i:Ljava/lang/String;

    iget v1, v1, Luq2;->D:I

    invoke-direct {v0, v3, v1}, Luf5;-><init>(Ljava/lang/String;I)V

    goto :goto_6

    :cond_b
    instance-of v0, v1, Ldj4;

    if-eqz v0, :cond_c

    new-instance v0, Lvf5;

    invoke-direct {v0}, Lvf5;-><init>()V

    goto :goto_6

    :cond_c
    instance-of v0, v1, Lginlemon/library/models/ShortcutModel;

    if-eqz v0, :cond_12

    new-instance v0, Lwf5;

    check-cast v1, Lginlemon/library/models/ShortcutModel;

    iget-object v3, v1, Lginlemon/library/models/ShortcutModel;->e:Landroid/content/Intent;

    invoke-virtual {v3, v5}, Landroid/content/Intent;->toUri(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget v1, v1, Lginlemon/library/models/ShortcutModel;->i:I

    invoke-direct {v0, v3, v1}, Lwf5;-><init>(Ljava/lang/String;I)V

    :goto_6
    if-eqz v4, :cond_d

    sget-object v1, Log8;->e:Log8;

    goto :goto_7

    :cond_d
    sget-object v1, Log8;->i:Log8;

    :goto_7
    packed-switch v2, :pswitch_data_1

    move-object v2, v11

    goto :goto_8

    :pswitch_1
    sget-object v2, Lhh9;->I:Lhh9;

    goto :goto_8

    :pswitch_2
    sget-object v2, Lhh9;->H:Lhh9;

    goto :goto_8

    :pswitch_3
    sget-object v2, Lhh9;->G:Lhh9;

    goto :goto_8

    :pswitch_4
    sget-object v2, Lhh9;->F:Lhh9;

    goto :goto_8

    :pswitch_5
    sget-object v2, Lhh9;->E:Lhh9;

    goto :goto_8

    :pswitch_6
    sget-object v2, Lhh9;->D:Lhh9;

    goto :goto_8

    :pswitch_7
    sget-object v2, Lhh9;->i:Lhh9;

    :goto_8
    new-instance v3, Luj5;

    invoke-direct {v3, v0, v6, v1, v2}, Luj5;-><init>(Lsu0;ILog8;Lhh9;)V

    invoke-static {v3}, Lrs0;->e0(Luj5;)Ljava/lang/String;

    move-result-object v15

    new-instance v13, Lc89;

    invoke-direct {v13}, Ljava/lang/Object;-><init>()V

    new-instance v12, Lpn;

    const/16 v18, 0x7

    move-object/from16 v17, v3

    move-object/from16 v17, v3

    invoke-direct/range {v12 .. v18}, Lpn;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    invoke-virtual/range {v17 .. v17}, Luj5;->a()Lsu0;

    move-result-object v0

    instance-of v0, v0, Ltf5;

    if-eqz v0, :cond_e

    invoke-virtual {v12}, Lpn;->invoke()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    :goto_9
    move-object v1, v0

    goto :goto_a

    :cond_e
    invoke-static {v15, v12}, Lqs5;->a(Ljava/lang/String;Lpn;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    goto :goto_9

    :goto_a
    iget-boolean v0, v13, Lc89;->e:Z

    if-eqz v0, :cond_13

    const-string v2, "enrmGncroIoet"

    const-string v2, "IconGenerator"

    if-eqz v1, :cond_11

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_f

    goto :goto_c

    :cond_f
    :try_start_1
    iget-object v0, v14, Lef0;->D:Ljava/lang/Object;

    check-cast v0, Landroid/content/ContentResolver;

    invoke-static {v1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v3

    invoke-virtual {v0, v3}, Landroid/content/ContentResolver;->openInputStream(Landroid/net/Uri;)Ljava/io/InputStream;

    move-result-object v0

    if-eqz v0, :cond_10

    invoke-static {v0}, Lef0;->n(Ljava/io/InputStream;)Landroid/graphics/Bitmap;

    move-result-object v3

    invoke-virtual {v0}, Ljava/io/InputStream;->close()V

    move-object v11, v3

    move-object v11, v3

    goto :goto_d

    :catch_1
    move-exception v0

    goto :goto_b

    :cond_10
    const-string v0, "stream is null"

    invoke-static {v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_d

    :goto_b
    const-string v3, "Can\'t open input stream at "

    invoke-virtual {v3, v1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v2, v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    goto :goto_d

    :cond_11
    :goto_c
    iget-object v0, v14, Lef0;->e:Ljava/lang/Object;

    check-cast v0, Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v3, "IconGenerator with name "

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ", returned a null output uri"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_d

    :cond_12
    invoke-static {}, Ly3;->p()V

    :cond_13
    :goto_d
    return-object v11

    :pswitch_8
    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget v6, v8, Lqk5;->b:I

    instance-of v0, v1, Ldj4;

    if-eqz v0, :cond_16

    iget-boolean v0, v8, Lqk5;->g:Z

    if-eqz v0, :cond_15

    move-object v0, v1

    check-cast v0, Ldj4;

    iget-object v2, v0, Ldj4;->e:Ljava/util/List;

    iget-object v1, v0, Ldj4;->D:Lzj4;

    iget-object v7, v0, Ldj4;->E:Lfk4;

    iget-object v0, v0, Ldj4;->i:Ljava/lang/Integer;

    if-eqz v0, :cond_14

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v9

    goto :goto_e

    :cond_14
    invoke-virtual {v3}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0, v5}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v11, "folderIconBgTheme"

    invoke-interface {v0, v11, v5}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    if-eq v0, v4, :cond_14b

    const/4 v4, 0x2

    if-eq v0, v4, :cond_14a

    invoke-virtual {v3}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v0

    iget v0, v0, Landroid/content/res/Configuration;->uiMode:I

    and-int/lit8 v0, v0, 0x30

    const/16 v4, 0x20

    if-ne v0, v4, :cond_14b

    :cond_14a
    move v9, v10

    :cond_14b
    :goto_e
    new-instance v0, Lrh;

    move-object v4, v1

    move-object v1, v3

    move-object v5, v7

    move v3, v9

    invoke-direct/range {v0 .. v5}, Lrh;-><init>(Landroid/content/Context;Ljava/util/List;ILzj4;Lfk4;)V

    iget-boolean v1, v8, Lqk5;->d:Z

    iget-object v2, v8, Lqk5;->a:Ljava/lang/String;

    invoke-static {v2}, Lqjc;->t(Ljava/lang/String;)Landroid/graphics/Path;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {v0, v6, v1, v2}, Lrh;->b(IZLandroid/graphics/Path;)Landroid/graphics/Bitmap;

    move-result-object v11

    goto :goto_f

    :cond_15
    move-object v0, v1

    check-cast v0, Ldj4;

    new-instance v1, Llj4;

    iget-object v2, v0, Ldj4;->e:Ljava/util/List;

    iget-object v0, v0, Ldj4;->D:Lzj4;

    invoke-direct {v1, v2, v0}, Llj4;-><init>(Ljava/util/List;Lzj4;)V

    sget-object v0, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v6, v6, v0}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v11

    invoke-virtual {v11}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {v1}, Llj4;->a()V

    new-instance v0, Landroid/graphics/Canvas;

    invoke-direct {v0, v11}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    invoke-virtual {v1, v5, v5, v6, v6}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    invoke-virtual {v1, v0}, Llj4;->draw(Landroid/graphics/Canvas;)V

    :cond_16
    :goto_f
    return-object v11

    :pswitch_9
    move-object v12, v3

    move-object v12, v3

    invoke-virtual {v12}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v13, v8, Lqk5;->j:Lmi5;

    iget-object v14, v8, Lqk5;->c:Lkh5;

    :try_start_2
    sget-object v2, La60;->m:Lf49;

    iget-object v3, v14, Lkh5;->a:Ljava/lang/String;

    invoke-virtual {v2, v12, v3}, Lf49;->w(Landroid/content/Context;Ljava/lang/String;)La60;

    move-result-object v2

    iget-object v3, v0, Lnk5;->a:Landroid/graphics/drawable/Drawable;

    iget-boolean v4, v8, Lqk5;->g:Z

    iget-boolean v5, v8, Lqk5;->h:Z

    iget-boolean v6, v8, Lqk5;->k:Z

    const/4 v7, 0x2

    move-object v0, v2

    move-object v0, v2

    const/4 v2, 0x0

    invoke-static/range {v0 .. v7}, La60;->b(La60;Lel;Ljava/lang/String;Landroid/graphics/drawable/Drawable;ZZZI)Landroid/graphics/drawable/Drawable;

    move-result-object v0
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_2

    goto :goto_10

    :catch_2
    move-exception v0

    iget-object v1, v14, Lkh5;->a:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Can\'t get icons from "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "PPIcoveoEdinXtrroAeSy"

    const-string v2, "APEXIconStyleProvider"

    invoke-static {v2, v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    move-object v0, v11

    move-object v0, v11

    :goto_10
    instance-of v1, v0, Lsn;

    if-eqz v1, :cond_1a

    move-object v1, v0

    move-object v1, v0

    check-cast v1, Lsn;

    iget-object v1, v1, Lsn;->c:Landroid/graphics/drawable/Drawable;

    if-eqz v1, :cond_19

    new-instance v3, Landroid/graphics/drawable/ColorDrawable;

    if-eqz v13, :cond_17

    iget v10, v13, Lmi5;->a:I

    :cond_17
    invoke-direct {v3, v10}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    invoke-static {v1}, Lnv0;->u0(Landroid/graphics/drawable/Drawable;)Landroid/graphics/drawable/Drawable;

    move-result-object v4

    if-eqz v13, :cond_18

    iget v9, v13, Lmi5;->b:I

    :cond_18
    invoke-virtual {v4, v9}, Landroid/graphics/drawable/Drawable;->setTint(I)V

    new-instance v0, Lmj5;

    new-instance v2, Lsn;

    const/4 v6, 0x0

    const/16 v7, 0xc

    const/4 v5, 0x0

    invoke-direct/range {v2 .. v7}, Lsn;-><init>(Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;FLandroid/graphics/drawable/Drawable;I)V

    invoke-direct {v0, v12, v2}, Lmj5;-><init>(Landroid/content/Context;Landroid/graphics/drawable/Drawable;)V

    invoke-virtual {v0, v8}, Lmj5;->b(Lqk5;)Landroid/graphics/Bitmap;

    move-result-object v11

    goto :goto_11

    :cond_19
    new-instance v1, Lmj5;

    invoke-direct {v1, v12, v0}, Lmj5;-><init>(Landroid/content/Context;Landroid/graphics/drawable/Drawable;)V

    invoke-virtual {v1, v8}, Lmj5;->b(Lqk5;)Landroid/graphics/Bitmap;

    move-result-object v11

    goto :goto_11

    :cond_1a
    if-nez v0, :cond_1b

    goto :goto_11

    :cond_1b
    iget v1, v8, Lqk5;->b:I

    invoke-static {v12, v1, v0}, Lnjc;->z(Landroid/content/Context;ILandroid/graphics/drawable/Drawable;)Landroid/graphics/Bitmap;

    move-result-object v11

    :goto_11
    return-object v11

    :pswitch_a
    move-object v12, v3

    invoke-virtual {v12}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v0, v8, Lqk5;->c:Lkh5;

    iget-object v0, v0, Lkh5;->a:Ljava/lang/String;

    invoke-static {v12, v1, v0}, Ld;->b(Landroid/content/Context;Lel;Ljava/lang/String;)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    if-eqz v0, :cond_1c

    iget v1, v8, Lqk5;->b:I

    invoke-static {v12, v1, v0}, Lnjc;->z(Landroid/content/Context;ILandroid/graphics/drawable/Drawable;)Landroid/graphics/Bitmap;

    move-result-object v11

    :cond_1c
    return-object v11

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_0
    .end packed-switch

    :pswitch_data_1
    .packed-switch 0x0
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
    .end packed-switch
.end method
