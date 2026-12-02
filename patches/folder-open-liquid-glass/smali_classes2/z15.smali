.class public final Lz15;
.super Ljava/lang/Object;

# interfaces
.implements Ldk5;


# instance fields
.field public final a:Z


# direct methods
.method public constructor <init>(Z)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-boolean p1, p0, Lz15;->a:Z

    return-void
.end method


# virtual methods
.method public final a(Lel;Lnk5;Lqk5;Landroid/content/Context;)Landroid/graphics/Bitmap;
    .locals 11

    invoke-virtual {p4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object p1, p3, Lqk5;->j:Lmi5;

    iget-object p2, p2, Lnk5;->b:Ljava/lang/Integer;

    const/4 v0, -0x1

    const/4 v1, 0x0

    if-nez p2, :cond_1

    :cond_0
    move-object p2, v1

    move-object p2, v1

    goto/16 :goto_4

    :cond_1
    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    const/16 v3, 0x9

    if-eq v2, v3, :cond_2

    packed-switch v2, :pswitch_data_0

    move-object v2, v1

    move-object v2, v1

    goto :goto_0

    :pswitch_0
    const-string v2, ":EMAIL"

    goto :goto_0

    :pswitch_1
    const-string v2, "M:sARCE"

    const-string v2, ":CAMERA"

    goto :goto_0

    :pswitch_2
    const-string v2, "MS:S"

    const-string v2, ":SMS"

    goto :goto_0

    :pswitch_3
    const-string v2, ":GALLERY"

    goto :goto_0

    :pswitch_4
    const-string v2, "OBRmE:SW"

    const-string v2, ":BROWSER"

    goto :goto_0

    :pswitch_5
    const-string v2, "MSUCo:"

    const-string v2, ":MUSIC"

    goto :goto_0

    :pswitch_6
    const-string v2, ":PHONE"

    goto :goto_0

    :cond_2
    iget-boolean v2, p0, Lz15;->a:Z

    if-eqz v2, :cond_2_sl

    return-object v1

    :cond_2_sl
    const-string v2, "FRE:ObD"

    const-string v2, ":FOLDER"

    :goto_0
    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result p2

    packed-switch p2, :pswitch_data_1

    move-object p2, v1

    move-object p2, v1

    goto :goto_2

    :pswitch_7
    new-instance p2, Lginlemon/library/models/AppModel;

    const-string v3, "d.ancobeir.mldima"

    const-string v3, "com.android.email"

    const-string v4, "ron.liotiv.mcdl.ctmeayWdemeioa.ica"

    const-string v4, "com.android.email.activity.Welcome"

    invoke-direct {p2, v0, v3, v4}, Lginlemon/library/models/AppModel;-><init>(ILjava/lang/String;Ljava/lang/String;)V

    goto :goto_1

    :pswitch_8
    new-instance p2, Lginlemon/library/models/AppModel;

    const-string v3, "dacardcnp.aooe.mri"

    const-string v3, "com.android.camera"

    const-string v4, "aordi.oCmtaceanr.earda.cm"

    const-string v4, "com.android.camera.Camera"

    invoke-direct {p2, v0, v3, v4}, Lginlemon/library/models/AppModel;-><init>(ILjava/lang/String;Ljava/lang/String;)V

    goto :goto_1

    :pswitch_9
    new-instance p2, Lginlemon/library/models/AppModel;

    const-string v3, "dosimdrmmno.as."

    const-string v3, "com.android.mms"

    const-string v4, "com.android.mms.ui.ConversationList"

    invoke-direct {p2, v0, v3, v4}, Lginlemon/library/models/AppModel;-><init>(ILjava/lang/String;Ljava/lang/String;)V

    goto :goto_1

    :pswitch_a
    new-instance p2, Lginlemon/library/models/AppModel;

    const-string v3, "ledmrgl.ao3oyamdrdc.n"

    const-string v3, "com.android.gallery3d"

    const-string v4, "com.android.gallery3d.app.Gallery"

    invoke-direct {p2, v0, v3, v4}, Lginlemon/library/models/AppModel;-><init>(ILjava/lang/String;Ljava/lang/String;)V

    goto :goto_1

    :pswitch_b
    new-instance p2, Lginlemon/library/models/AppModel;

    const-string v3, "cadson.wmrriooorebd"

    const-string v3, "com.android.browser"

    const-string v4, "rdtirbvwtydrbnromBioerc.eAoao.is.ws"

    const-string v4, "com.android.browser.BrowserActivity"

    invoke-direct {p2, v0, v3, v4}, Lginlemon/library/models/AppModel;-><init>(ILjava/lang/String;Ljava/lang/String;)V

    goto :goto_1

    :pswitch_c
    new-instance p2, Lginlemon/library/models/AppModel;

    const-string v3, ".odnrcbmcmo.diiua"

    const-string v3, "com.android.music"

    const-string v4, "oidvuBut.crrmimcirMnswtdescAaticso.y.o"

    const-string v4, "com.android.music.MusicBrowserActivity"

    invoke-direct {p2, v0, v3, v4}, Lginlemon/library/models/AppModel;-><init>(ILjava/lang/String;Ljava/lang/String;)V

    goto :goto_1

    :pswitch_d
    new-instance p2, Lginlemon/library/models/AppModel;

    const-string v3, "com.android.dialer"

    const-string v4, "ac.davorpielsiromidAytla.ittdDtancic"

    const-string v4, "com.android.dialer.DialtactsActivity"

    invoke-direct {p2, v0, v3, v4}, Lginlemon/library/models/AppModel;-><init>(ILjava/lang/String;Ljava/lang/String;)V

    :goto_1
    const-string v3, "/"

    const-string v4, "}"

    const-string v4, "}"

    const-string v5, "CnoomtInotfepn"

    const-string v5, "ComponentInfo{"

    iget-object v6, p2, Lginlemon/library/models/AppModel;->e:Ljava/lang/String;

    iget-object p2, p2, Lginlemon/library/models/AppModel;->i:Ljava/lang/String;

    invoke-static {v5, v6, v3, p2, v4}, Ldl2;->r(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    :goto_2
    filled-new-array {v2, p2}, [Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Lwg0;->h0([Ljava/lang/Object;)Ljava/util/List;

    move-result-object p2

    iget-object v2, p3, Lqk5;->c:Lkh5;

    iget-object v2, v2, Lkh5;->a:Ljava/lang/String;

    iget-boolean p0, p0, Lz15;->a:Z

    if-eqz p0, :cond_3

    goto :goto_3

    :cond_3
    move-object v2, v1

    move-object v2, v1

    :goto_3
    if-nez v2, :cond_4

    invoke-virtual {p4}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v2

    :cond_4
    check-cast p2, Ljava/util/ArrayList;

    invoke-virtual {p2}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_5
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_0

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    move-object v5, p2

    move-object v5, p2

    check-cast v5, Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object p2, La60;->m:Lf49;

    invoke-virtual {p2, p4, v2}, Lf49;->w(Landroid/content/Context;Ljava/lang/String;)La60;

    move-result-object v3

    iget-boolean v7, p3, Lqk5;->g:Z

    iget-boolean v8, p3, Lqk5;->h:Z

    iget-boolean v9, p3, Lqk5;->k:Z

    const/4 v10, 0x5

    const/4 v4, 0x0

    const/4 v6, 0x0

    invoke-static/range {v3 .. v10}, La60;->b(La60;Lel;Ljava/lang/String;Landroid/graphics/drawable/Drawable;ZZZI)Landroid/graphics/drawable/Drawable;

    move-result-object p2

    if-eqz p2, :cond_5

    :goto_4
    instance-of p0, p2, Lsn;

    if-eqz p0, :cond_9

    move-object p0, p2

    move-object p0, p2

    check-cast p0, Lsn;

    iget-object p0, p0, Lsn;->c:Landroid/graphics/drawable/Drawable;

    if-eqz p0, :cond_8

    new-instance v2, Landroid/graphics/drawable/ColorDrawable;

    if-eqz p1, :cond_6

    iget p2, p1, Lmi5;->a:I

    goto :goto_5

    :cond_6
    const/high16 p2, -0x1000000

    :goto_5
    invoke-direct {v2, p2}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    invoke-static {p0}, Lnv0;->u0(Landroid/graphics/drawable/Drawable;)Landroid/graphics/drawable/Drawable;

    move-result-object v3

    if-eqz p1, :cond_7

    iget v0, p1, Lmi5;->b:I

    :cond_7
    invoke-virtual {v3, v0}, Landroid/graphics/drawable/Drawable;->setTint(I)V

    new-instance p0, Lmj5;

    new-instance v1, Lsn;

    const/4 v5, 0x0

    const/16 v6, 0xc

    const/4 v4, 0x0

    invoke-direct/range {v1 .. v6}, Lsn;-><init>(Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;FLandroid/graphics/drawable/Drawable;I)V

    invoke-direct {p0, p4, v1}, Lmj5;-><init>(Landroid/content/Context;Landroid/graphics/drawable/Drawable;)V

    invoke-virtual {p0, p3}, Lmj5;->b(Lqk5;)Landroid/graphics/Bitmap;

    move-result-object p0

    return-object p0

    :cond_8
    new-instance p0, Lmj5;

    invoke-direct {p0, p4, p2}, Lmj5;-><init>(Landroid/content/Context;Landroid/graphics/drawable/Drawable;)V

    invoke-virtual {p0, p3}, Lmj5;->b(Lqk5;)Landroid/graphics/Bitmap;

    move-result-object p0

    return-object p0

    :cond_9
    if-nez p2, :cond_a

    return-object v1

    :cond_a
    iget p0, p3, Lqk5;->b:I

    invoke-static {p4, p0, p2}, Lnjc;->z(Landroid/content/Context;ILandroid/graphics/drawable/Drawable;)Landroid/graphics/Bitmap;

    move-result-object p0

    return-object p0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch

    :pswitch_data_1
    .packed-switch 0x0
        :pswitch_d
        :pswitch_c
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
    .end packed-switch
.end method
