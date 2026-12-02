.class public final Lkm9;
.super Ljava/lang/Object;

# interfaces
.implements Ldk5;


# virtual methods
.method public final a(Lel;Lnk5;Lqk5;Landroid/content/Context;)Landroid/graphics/Bitmap;
    .locals 4

    invoke-virtual {p4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    instance-of p0, p1, Ldj4;

    const/4 v3, 0x1

    if-eqz p0, :cond_0

    move-object p0, p1

    move-object p0, p1

    check-cast p0, Ldj4;

    iget-object p0, p0, Ldj4;->e:Ljava/util/List;

    const/4 v3, 0x3

    invoke-interface {p0}, Ljava/util/List;->isEmpty()Z

    move-result p0

    const/4 v3, 0x3

    if-nez p0, :cond_0

    const/4 v3, 0x1

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 v3, 0x4

    const/4 p0, 0x0

    :goto_0
    iget-object p2, p2, Lnk5;->b:Ljava/lang/Integer;

    const/4 v0, 0x0

    move v3, v0

    if-eqz p2, :cond_6

    const/4 v3, 0x0

    if-eqz p0, :cond_1

    const/4 v3, 0x1

    goto/16 :goto_3

    :cond_1
    const/4 v3, 0x5

    sget-object p0, Ljm9;->a:Ljava/util/ArrayList;

    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result p0

    const/16 p2, 0x9

    if-ne p0, p2, :cond_1_go

    return-object v0

    :cond_1_go
    const/4 v3, 0x2

    sget-object p2, Ljm9;->a:Ljava/util/ArrayList;

    const/4 v3, 0x6

    invoke-virtual {p2}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :cond_2
    const/4 v3, 0x0

    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    const/4 v3, 0x0

    if-eqz v1, :cond_3

    const/4 v3, 0x0

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    move-object v2, v1

    move-object v2, v1

    const/4 v3, 0x7

    check-cast v2, Lginlemon/iconretrieving/resolutions/SLHomeIconStyleProvider$LaunchableActionModel;

    iget v2, v2, Lginlemon/iconretrieving/resolutions/SLHomeIconStyleProvider$LaunchableActionModel;->e:I

    const/4 v3, 0x7

    if-ne v2, p0, :cond_2

    goto :goto_1

    :cond_3
    move-object v1, v0

    :goto_1
    const/4 v3, 0x4

    check-cast v1, Lginlemon/iconretrieving/resolutions/SLHomeIconStyleProvider$LaunchableActionModel;

    if-eqz v1, :cond_4

    const/4 v3, 0x7

    iget-object p0, v1, Lginlemon/iconretrieving/resolutions/SLHomeIconStyleProvider$LaunchableActionModel;->D:Ljava/lang/String;

    const/4 v3, 0x6

    goto :goto_2

    :cond_4
    move-object p0, v0

    move-object p0, v0

    :goto_2
    const/4 v3, 0x6

    iget-object p2, p3, Lqk5;->c:Lkh5;

    const/4 v3, 0x3

    iget-object p2, p2, Lkh5;->a:Ljava/lang/String;

    if-eqz p0, :cond_5

    sget-boolean p1, Limc;->a:Z

    const/4 v3, 0x6

    invoke-static {p4, p0, p2}, Limc;->m(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Landroid/graphics/drawable/Drawable;

    move-result-object p0

    const/4 v3, 0x2

    if-nez p0, :cond_7

    const/4 v3, 0x7

    iget-object p1, v1, Lginlemon/iconretrieving/resolutions/SLHomeIconStyleProvider$LaunchableActionModel;->E:Ljava/lang/String;

    const/4 v3, 0x6

    if-eqz p1, :cond_7

    const/4 v3, 0x4

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object p0

    const/4 v3, 0x2

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const/4 v3, 0x3

    invoke-virtual {p1, p0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-string p1, "."

    const-string p1, "."

    const-string v1, "_"

    const-string v1, "_"

    invoke-static {p0, p1, v1}, Lrua;->S(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    const-string p1, "$"

    const-string p1, "$"

    const/4 v3, 0x5

    invoke-static {p0, p1, v1}, Lrua;->S(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    const/4 v3, 0x4

    invoke-static {p4, p0, p2}, Limc;->m(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Landroid/graphics/drawable/Drawable;

    move-result-object p0

    const/4 v3, 0x5

    goto :goto_4

    :cond_5
    instance-of p0, p1, Lginlemon/library/models/AppModel;

    if-eqz p0, :cond_6

    const/4 v3, 0x3

    invoke-static {p4, p1, p2}, Ld;->b(Landroid/content/Context;Lel;Ljava/lang/String;)Landroid/graphics/drawable/Drawable;

    move-result-object p0

    goto :goto_4

    :cond_6
    :goto_3
    move-object p0, v0

    move-object p0, v0

    :cond_7
    :goto_4
    const/4 v3, 0x4

    if-eqz p0, :cond_8

    const/4 v3, 0x3

    iget p1, p3, Lqk5;->b:I

    const/4 v3, 0x4

    invoke-static {p4, p1, p0}, Lnjc;->z(Landroid/content/Context;ILandroid/graphics/drawable/Drawable;)Landroid/graphics/Bitmap;

    move-result-object p0

    const/4 v3, 0x5

    return-object p0

    :cond_8
    return-object v0
.end method
