.class public final La60;
.super Ljava/lang/Object;


# static fields
.field public static final m:Lf49;

.field public static n:La60;


# instance fields
.field public final a:Landroid/content/Context;

.field public b:Ljava/util/List;

.field public c:I

.field public d:I

.field public e:F

.field public final f:Ljava/lang/String;

.field public final g:Landroid/content/res/Resources;

.field public final h:Z

.field public final i:Ljava/util/HashMap;

.field public final j:Ljava/util/HashMap;

.field public k:Z

.field public l:Lat;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lf49;

    const/16 v1, 0x1a

    invoke-direct {v0, v1}, Lf49;-><init>(I)V

    sput-object v0, La60;->m:Lf49;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Ljava/lang/String;)V
    .locals 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    sget-object v0, Lbr3;->e:Lbr3;

    iput-object v0, p0, La60;->b:Ljava/util/List;

    const/high16 v0, 0x3f400000    # 0.75f

    iput v0, p0, La60;->e:F

    const-string v0, ""

    iput-object v0, p0, La60;->f:Ljava/lang/String;

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, La60;->i:Ljava/util/HashMap;

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, La60;->j:Ljava/util/HashMap;

    instance-of v0, p1, Landroid/app/Activity;

    if-nez v0, :cond_1

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Initialing new theme "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "ApexThemeSingleton"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    iput-object p1, p0, La60;->a:Landroid/content/Context;

    iput-object p2, p0, La60;->f:Ljava/lang/String;

    invoke-static {p2}, Lkua;->k0(Ljava/lang/CharSequence;)Z

    move-result v0

    const/4 v2, 0x0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    :try_start_0
    invoke-virtual {p1}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p1

    invoke-virtual {p1, p2}, Landroid/content/pm/PackageManager;->getResourcesForApplication(Ljava/lang/String;)Landroid/content/res/Resources;

    move-result-object p1

    iput-object p1, p0, La60;->g:Landroid/content/res/Resources;

    invoke-virtual {p0}, La60;->a()Z

    move-result v2
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    const-string p1, "No resources for package "

    invoke-virtual {p1, p2}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :goto_0
    iput-boolean v2, p0, La60;->h:Z

    return-void

    :cond_1
    const-string p0, "This could cause leaks! use app context"

    invoke-static {p0}, Lf07;->w(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public static b(La60;Lel;Ljava/lang/String;Landroid/graphics/drawable/Drawable;ZZZI)Landroid/graphics/drawable/Drawable;
    .locals 18

    move-object/from16 v1, p0

    iget-object v2, v1, La60;->a:Landroid/content/Context;

    and-int/lit8 v0, p7, 0x1

    const/4 v3, 0x0

    if-eqz v0, :cond_0

    move-object v4, v3

    goto :goto_0

    :cond_0
    move-object/from16 v4, p1

    :goto_0
    and-int/lit8 v0, p7, 0x2

    if-eqz v0, :cond_2

    instance-of v0, v4, Lginlemon/library/models/AppModel;

    if-eqz v0, :cond_1

    move-object v0, v4

    move-object v0, v4

    check-cast v0, Lginlemon/library/models/AppModel;

    iget-object v5, v0, Lginlemon/library/models/AppModel;->e:Ljava/lang/String;

    iget-object v0, v0, Lginlemon/library/models/AppModel;->i:Ljava/lang/String;

    const-string v6, "/"

    const-string v7, "}"

    const-string v7, "}"

    const-string v8, "ComponentInfo{"

    invoke-static {v8, v5, v6, v0, v7}, Ldl2;->r(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_1

    :cond_1
    move-object v0, v3

    move-object v0, v3

    goto :goto_1

    :cond_2
    move-object/from16 v0, p2

    move-object/from16 v0, p2

    :goto_1
    and-int/lit8 v5, p7, 0x4

    if-eqz v5, :cond_3

    move-object v5, v3

    move-object v5, v3

    goto :goto_2

    :cond_3
    move-object/from16 v5, p3

    move-object/from16 v5, p3

    :goto_2
    iget-object v6, v1, La60;->g:Landroid/content/res/Resources;

    iget-boolean v7, v1, La60;->h:Z

    if-eqz v7, :cond_20

    if-nez v6, :cond_4

    goto/16 :goto_10

    :cond_4
    instance-of v7, v4, Ldj4;

    if-eqz v7, :cond_5

    goto/16 :goto_10

    :cond_5
    iget-object v7, v1, La60;->f:Ljava/lang/String;

    const-string v8, "alsofyDe"

    const-string v8, "DoSafely"

    const-string v9, "cxgmiE atoetuhnc"

    const-string v9, "Exception caught"

    if-eqz v0, :cond_a

    const-string v10, "drawable"

    if-eqz p6, :cond_6

    iget-object v11, v1, La60;->j:Ljava/util/HashMap;

    invoke-virtual {v11, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ljava/lang/String;

    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v12

    const/4 v13, 0x5

    invoke-virtual {v12, v13}, Ljava/util/Calendar;->get(I)I

    move-result v12

    if-eqz v11, :cond_6

    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v13, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v6, v11, v10, v7}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v11

    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    if-eqz v11, :cond_6

    goto :goto_3

    :cond_6
    move-object v12, v3

    :goto_3
    if-nez v12, :cond_8

    iget-object v11, v1, La60;->i:Ljava/util/HashMap;

    invoke-virtual {v11, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    if-eqz v0, :cond_7

    invoke-virtual {v6, v0, v10, v7}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    if-eqz v0, :cond_7

    move-object v12, v7

    move-object v12, v7

    goto :goto_4

    :cond_7
    move-object v12, v3

    :cond_8
    :goto_4
    if-eqz v12, :cond_a

    :try_start_0
    sget-boolean v0, Limc;->a:Z

    const/16 v0, 0x21

    invoke-static {v0}, Limc;->a(I)Z

    move-result v0

    if-nez v0, :cond_9

    if-eqz p5, :cond_9

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {v12}, Ljava/lang/Integer;->intValue()I

    move-result v0

    invoke-static {v6, v0}, Lm80;->g(Landroid/content/res/Resources;I)Lsn;

    move-result-object v0

    goto :goto_6

    :catch_0
    move-exception v0

    goto :goto_5

    :cond_9
    invoke-virtual {v2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    invoke-virtual {v12}, Ljava/lang/Integer;->intValue()I

    move-result v7

    iget v0, v0, Landroid/util/DisplayMetrics;->densityDpi:I

    mul-int/lit8 v0, v0, 0x2

    invoke-virtual {v6, v7, v0}, Landroid/content/res/Resources;->getDrawableForDensity(II)Landroid/graphics/drawable/Drawable;

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_6

    :goto_5
    invoke-static {v8, v9, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    move-object v0, v3

    :goto_6
    if-nez v0, :cond_b

    :try_start_1
    invoke-virtual {v12}, Ljava/lang/Integer;->intValue()I

    move-result v0

    sget-object v7, Lbf9;->a:Ljava/lang/ThreadLocal;

    invoke-virtual {v6, v0, v3}, Landroid/content/res/Resources;->getDrawable(ILandroid/content/res/Resources$Theme;)Landroid/graphics/drawable/Drawable;

    move-result-object v0
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_7

    :catch_1
    move-exception v0

    invoke-static {v8, v9, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :cond_a
    move-object v0, v3

    :cond_b
    :goto_7
    const/16 v7, 0x1a

    if-nez v0, :cond_1b

    iget-object v0, v1, La60;->b:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/Collection;->isEmpty()Z

    move-result v0

    iget v10, v1, La60;->c:I

    const/4 v11, 0x0

    const/4 v12, 0x1

    if-lez v10, :cond_c

    move v10, v12

    goto :goto_8

    :cond_c
    move v10, v11

    :goto_8
    iget v13, v1, La60;->d:I

    if-lez v13, :cond_d

    move v13, v12

    goto :goto_9

    :cond_d
    move v13, v11

    move v13, v11

    :goto_9
    if-eqz v0, :cond_e

    if-nez v10, :cond_e

    if-nez v13, :cond_e

    iget-object v0, v1, La60;->l:Lat;

    if-eqz v0, :cond_1a

    :cond_e
    if-nez v5, :cond_f

    const/16 v0, 0x10

    invoke-static {v2, v4, v12, v11, v0}, Lzm2;->Q(Landroid/content/Context;Lel;ZZI)Landroid/graphics/drawable/Drawable;

    move-result-object v5

    :cond_f
    instance-of v0, v5, Lsn;

    if-eqz v0, :cond_11

    check-cast v5, Lsn;

    invoke-virtual {v5}, Lsn;->getIntrinsicWidth()I

    move-result v0

    if-ge v0, v12, :cond_10

    const/16 v0, 0x180

    :cond_10
    new-instance v10, Landroid/graphics/drawable/BitmapDrawable;

    invoke-virtual {v2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v13

    sget-object v14, Lfl8;->h:Lfl8;

    invoke-virtual {v14}, Lfl8;->a()Ljava/lang/String;

    move-result-object v14

    new-instance v15, Lmj5;

    invoke-direct {v15, v2, v5}, Lmj5;-><init>(Landroid/content/Context;Landroid/graphics/drawable/Drawable;)V

    const/4 v2, 0x1

    const/4 v5, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    move/from16 p2, v0

    move/from16 p6, v2

    move/from16 p6, v2

    move/from16 p7, v5

    move-object/from16 p3, v14

    move-object/from16 p1, v15

    move-object/from16 p1, v15

    move/from16 p4, v16

    move/from16 p5, v17

    move/from16 p5, v17

    invoke-virtual/range {p1 .. p7}, Lmj5;->a(ILjava/lang/String;ZZZZ)Landroid/graphics/Bitmap;

    move-result-object v0

    invoke-direct {v10, v13, v0}, Landroid/graphics/drawable/BitmapDrawable;-><init>(Landroid/content/res/Resources;Landroid/graphics/Bitmap;)V

    move-object v5, v10

    move-object v5, v10

    :cond_11
    if-nez v5, :cond_12

    goto/16 :goto_e

    :cond_12
    iget-object v0, v1, La60;->l:Lat;

    if-eqz v0, :cond_14

    :try_start_2
    sget-object v2, Lta5;->i:Lta5;

    invoke-virtual {v2, v5, v0}, Lta5;->y(Landroid/graphics/drawable/Drawable;Lat;)Landroid/graphics/drawable/BitmapDrawable;

    move-result-object v0
    :try_end_2
    .catch Ljava/lang/OutOfMemoryError; {:try_start_2 .. :try_end_2} :catch_2

    goto :goto_a

    :catch_2
    move-exception v0

    invoke-virtual {v0}, Ljava/lang/Throwable;->fillInStackTrace()Ljava/lang/Throwable;

    move-object v0, v3

    move-object v0, v3

    :goto_a
    if-nez v0, :cond_13

    goto :goto_b

    :cond_13
    move-object v5, v0

    move-object v5, v0

    :cond_14
    :goto_b
    if-eqz v4, :cond_15

    invoke-virtual {v4}, Ljava/lang/Object;->hashCode()I

    move-result v11

    :cond_15
    iget-object v0, v1, La60;->b:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/Collection;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_16

    iget-object v0, v1, La60;->b:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    rem-int/2addr v11, v0

    invoke-static {v11}, Ljava/lang/Math;->abs(I)I

    move-result v0

    :try_start_3
    iget-object v2, v1, La60;->b:Ljava/util/List;

    invoke-interface {v2, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Number;

    invoke-virtual {v2}, Ljava/lang/Number;->intValue()I

    move-result v2

    sget-object v4, Lbf9;->a:Ljava/lang/ThreadLocal;

    invoke-virtual {v6, v2, v3}, Landroid/content/res/Resources;->getDrawable(ILandroid/content/res/Resources$Theme;)Landroid/graphics/drawable/Drawable;

    move-result-object v2

    sget v4, Landroid/os/Build$VERSION;->SDK_INT:I

    if-lt v4, v7, :cond_17

    invoke-static {v2}, Ltr0;->A(Landroid/graphics/drawable/Drawable;)Z

    move-result v4

    if-eqz v4, :cond_17

    invoke-static {v2}, Lug8;->g(Landroid/graphics/drawable/Drawable;)Landroid/graphics/drawable/AdaptiveIconDrawable;

    move-result-object v2

    invoke-static {v2}, Ll2;->z(Landroid/graphics/drawable/AdaptiveIconDrawable;)Landroid/graphics/drawable/Drawable;

    move-result-object v2
    :try_end_3
    .catch Landroid/content/res/Resources$NotFoundException; {:try_start_3 .. :try_end_3} :catch_3

    goto :goto_c

    :catch_3
    :try_start_4
    iget-object v2, v1, La60;->b:Ljava/util/List;

    add-int/2addr v0, v12

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v4

    rem-int/2addr v0, v4

    invoke-interface {v2, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->intValue()I

    move-result v0

    sget-object v2, Lbf9;->a:Ljava/lang/ThreadLocal;

    invoke-virtual {v6, v0, v3}, Landroid/content/res/Resources;->getDrawable(ILandroid/content/res/Resources$Theme;)Landroid/graphics/drawable/Drawable;

    move-result-object v0
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_4

    move-object v2, v0

    move-object v2, v0

    goto :goto_c

    :catch_4
    move-exception v0

    invoke-static {v8, v9, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :cond_16
    move-object v2, v3

    move-object v2, v3

    :cond_17
    :goto_c
    iget v0, v1, La60;->c:I

    if-eqz v0, :cond_18

    sget-object v4, Lbf9;->a:Ljava/lang/ThreadLocal;

    invoke-virtual {v6, v0, v3}, Landroid/content/res/Resources;->getDrawable(ILandroid/content/res/Resources$Theme;)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    goto :goto_d

    :cond_18
    move-object v0, v3

    move-object v0, v3

    :goto_d
    iget v4, v1, La60;->d:I

    if-eqz v4, :cond_19

    sget-object v8, Lbf9;->a:Ljava/lang/ThreadLocal;

    invoke-virtual {v6, v4, v3}, Landroid/content/res/Resources;->getDrawable(ILandroid/content/res/Resources$Theme;)Landroid/graphics/drawable/Drawable;

    move-result-object v3

    :cond_19
    new-instance v4, Lega;

    iget v6, v1, La60;->e:F

    move-object/from16 p5, v0

    move-object/from16 p5, v0

    move-object/from16 p3, v2

    move-object/from16 p4, v3

    move-object/from16 p4, v3

    move-object/from16 p1, v4

    move-object/from16 p2, v5

    move-object/from16 p2, v5

    move/from16 p6, v6

    move/from16 p6, v6

    invoke-direct/range {p1 .. p6}, Lega;-><init>(Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;F)V

    move-object/from16 v3, p1

    move-object/from16 v3, p1

    :cond_1a
    :goto_e
    move-object v0, v3

    :cond_1b
    instance-of v2, v0, Lsn;

    if-eqz v2, :cond_1c

    goto :goto_f

    :cond_1c
    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    if-lt v2, v7, :cond_1d

    invoke-static {v0}, Ltr0;->A(Landroid/graphics/drawable/Drawable;)Z

    move-result v2

    if-eqz v2, :cond_1d

    new-instance v1, Lsn;

    invoke-static {v0}, Lug8;->g(Landroid/graphics/drawable/Drawable;)Landroid/graphics/drawable/AdaptiveIconDrawable;

    move-result-object v0

    invoke-direct {v1, v0}, Lsn;-><init>(Landroid/graphics/drawable/AdaptiveIconDrawable;)V

    move-object v0, v1

    move-object v0, v1

    goto :goto_f

    :cond_1d
    iget-boolean v1, v1, La60;->k:Z

    if-eqz v1, :cond_1f

    if-eqz v0, :cond_1f

    instance-of v1, v0, Lega;

    if-eqz v1, :cond_1e

    check-cast v0, Lega;

    invoke-virtual {v0}, Lega;->a()Lsn;

    move-result-object v0

    goto :goto_f

    :cond_1e
    new-instance v1, Lsn;

    const/4 v2, 0x0

    const/16 v3, 0x8

    const/4 v4, 0x0

    const/4 v5, 0x0

    move-object/from16 p2, v0

    move-object/from16 p0, v1

    move-object/from16 p0, v1

    move-object/from16 p4, v2

    move-object/from16 p4, v2

    move/from16 p5, v3

    move-object/from16 p1, v4

    move-object/from16 p1, v4

    move/from16 p3, v5

    move/from16 p3, v5

    invoke-direct/range {p0 .. p5}, Lsn;-><init>(Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;FLandroid/graphics/drawable/Drawable;I)V

    move-object/from16 v0, p0

    move-object/from16 v0, p0

    :cond_1f
    :goto_f
    return-object v0

    :cond_20
    :goto_10
    return-object v3
.end method


# virtual methods
.method public final a()Z
    .locals 11

    const/4 v10, 0x7

    const-string v0, "mxl"

    const-string v0, "xml"

    const/4 v10, 0x0

    const-string v1, "TxleopeeneonghAmSi"

    const-string v1, "ApexThemeSingleton"

    const/4 v10, 0x4

    iget-object v2, p0, La60;->f:Ljava/lang/String;

    const/4 v3, 0x0

    iget-object v4, p0, La60;->g:Landroid/content/res/Resources;

    if-nez v4, :cond_0

    goto/16 :goto_4

    :cond_0
    const/4 v10, 0x7

    const/4 v5, 0x0

    :try_start_0
    sget-object v6, Lta5;->i:Lta5;

    const/4 v10, 0x3

    const-string v7, "shader"

    invoke-virtual {v4, v7, v0, v2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v7

    if-eqz v7, :cond_1

    const/4 v10, 0x3

    invoke-virtual {v4, v7}, Landroid/content/res/Resources;->getXml(I)Landroid/content/res/XmlResourceParser;

    move-result-object v7

    const/4 v10, 0x6

    goto :goto_0

    :cond_1
    move-object v7, v5

    move-object v7, v5

    :goto_0
    const/4 v10, 0x4

    invoke-virtual {v6, v7}, Lta5;->v(Landroid/content/res/XmlResourceParser;)Lat;

    move-result-object v6

    const/4 v10, 0x7

    iput-object v6, p0, La60;->l:Lat;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    const/4 v10, 0x7

    goto :goto_1

    :catch_0
    move-exception v6

    const/4 v10, 0x3

    const-string v7, "Icon shader available but unreadable"

    const/4 v10, 0x1

    invoke-static {v1, v7, v6}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :goto_1
    const-string v6, "irppfbela"

    const-string v6, "appfilter"

    invoke-virtual {v4, v6, v0, v2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    const/4 v10, 0x3

    const/4 v6, 0x1

    if-eqz v0, :cond_2

    const/4 v10, 0x7

    invoke-virtual {v4, v0}, Landroid/content/res/Resources;->getXml(I)Landroid/content/res/XmlResourceParser;

    move-result-object v0

    const/4 v10, 0x2

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const/4 v10, 0x2

    goto :goto_2

    :cond_2
    :try_start_1
    const/4 v10, 0x1

    invoke-virtual {v4}, Landroid/content/res/Resources;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v0

    const/4 v10, 0x5

    const-string v7, "appfilter.xml"

    invoke-virtual {v0, v7}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v0

    const/4 v10, 0x3

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const/4 v10, 0x4

    invoke-static {}, Lorg/xmlpull/v1/XmlPullParserFactory;->newInstance()Lorg/xmlpull/v1/XmlPullParserFactory;

    move-result-object v7

    const/4 v10, 0x3

    invoke-virtual {v7, v6}, Lorg/xmlpull/v1/XmlPullParserFactory;->setNamespaceAware(Z)V

    const/4 v10, 0x2

    invoke-virtual {v7}, Lorg/xmlpull/v1/XmlPullParserFactory;->newPullParser()Lorg/xmlpull/v1/XmlPullParser;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const/4 v10, 0x1

    const-string v8, "Fb-TU"

    const-string v8, "UTF-8"

    const/4 v10, 0x4

    invoke-interface {v7, v0, v8}, Lorg/xmlpull/v1/XmlPullParser;->setInput(Ljava/io/InputStream;Ljava/lang/String;)V
    :try_end_1
    .catch Ljava/io/FileNotFoundException; {:try_start_1 .. :try_end_1} :catch_3
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_2

    move-object v0, v7

    move-object v0, v7

    :goto_2
    :try_start_2
    invoke-virtual {p0, v0}, La60;->c(Lorg/xmlpull/v1/XmlPullParser;)V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_1

    const/4 v10, 0x4

    iget-object v0, p0, La60;->i:Ljava/util/HashMap;

    invoke-virtual {v0}, Ljava/util/HashMap;->keySet()Ljava/util/Set;

    move-result-object v1

    const/4 v10, 0x2

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_3
    const/4 v10, 0x1

    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    const/4 v10, 0x1

    if-eqz v7, :cond_5

    const/4 v7, 0x1

    const/4 v7, 0x5

    const/4 v10, 0x1

    if-ge v3, v7, :cond_5

    add-int/lit8 v3, v3, 0x1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    const/4 v10, 0x5

    invoke-virtual {v0, v7}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    const/4 v10, 0x6

    check-cast v7, Ljava/lang/String;

    if-eqz v7, :cond_3

    const/4 v10, 0x6

    const-string v8, "drawable"

    const/4 v10, 0x7

    invoke-virtual {v4, v7, v8, v2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v7

    const/4 v10, 0x3

    if-eqz v7, :cond_3

    const/16 v8, 0x78

    :try_start_3
    invoke-virtual {v4, v7, v8}, Landroid/content/res/Resources;->getDrawableForDensity(II)Landroid/graphics/drawable/Drawable;

    move-result-object v7
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    const/4 v10, 0x1

    goto :goto_3

    :catchall_0
    move-exception v7

    const/4 v10, 0x4

    new-instance v8, Lqf9;

    invoke-direct {v8, v7}, Lqf9;-><init>(Ljava/lang/Throwable;)V

    move-object v7, v8

    move-object v7, v8

    :goto_3
    sget v8, Landroid/os/Build$VERSION;->SDK_INT:I

    const/4 v10, 0x0

    const/16 v9, 0x1a

    if-lt v8, v9, :cond_3

    instance-of v8, v7, Lqf9;

    if-eqz v8, :cond_4

    move-object v7, v5

    :cond_4
    const/4 v10, 0x4

    invoke-static {v7}, Ll2;->w(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_3

    const/4 v10, 0x7

    iput-boolean v6, p0, La60;->k:Z

    :cond_5
    const/4 v10, 0x0

    return v6

    :catch_1
    move-exception p0

    const-string v0, "collectInfo: error while trying parsing appfilter.xml"

    invoke-static {v1, v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return v3

    :catch_2
    move-exception p0

    const/4 v10, 0x5

    const-string v0, "loifefptcxle  wmnslrpt: sireglIor cireec.tlaahcon"

    const-string v0, "collectInfo:  error while accessing appfilter.xml"

    invoke-static {v1, v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :catch_3
    :goto_4
    return v3
.end method

.method public final c(Lorg/xmlpull/v1/XmlPullParser;)V
    .locals 13

    const/4 v12, 0x6

    iget-object v0, p0, La60;->g:Landroid/content/res/Resources;

    const/4 v12, 0x0

    if-nez v0, :cond_0

    const/4 v12, 0x3

    goto/16 :goto_b

    :cond_0
    const/4 v12, 0x1

    invoke-interface {p1}, Lorg/xmlpull/v1/XmlPullParser;->getEventType()I

    move-result v1

    :goto_0
    const/4 v12, 0x1

    const/4 v2, 0x1

    const/4 v12, 0x1

    if-eq v1, v2, :cond_15

    const/4 v3, 0x2

    const/4 v3, 0x2

    const/4 v12, 0x2

    if-ne v1, v3, :cond_14

    const/4 v12, 0x4

    invoke-interface {p1}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeCount()I

    move-result v1

    if-lez v1, :cond_14

    invoke-interface {p1}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object v1

    const/4 v12, 0x4

    const-string v3, "item"

    invoke-static {v1, v3, v2}, Lrua;->O(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v1

    const-string v3, "component"

    const/4 v12, 0x2

    const-string v4, "padlabrw"

    const-string v4, "drawable"

    const/4 v12, 0x7

    const/4 v5, 0x0

    const/4 v6, 0x3

    const/4 v6, 0x0

    const/4 v12, 0x6

    if-eqz v1, :cond_4

    invoke-interface {p1}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeCount()I

    move-result v1

    move-object v8, v5

    move-object v8, v5

    move-object v9, v8

    move-object v9, v8

    const/4 v12, 0x1

    move v7, v6

    :goto_1
    const/4 v12, 0x5

    if-ge v7, v1, :cond_3

    const/4 v12, 0x7

    invoke-interface {p1, v7}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeName(I)Ljava/lang/String;

    move-result-object v10

    const/4 v12, 0x2

    invoke-static {v10, v3}, Lmw5;->p(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v11

    const/4 v12, 0x1

    if-eqz v11, :cond_1

    const/4 v12, 0x4

    invoke-interface {p1, v7}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(I)Ljava/lang/String;

    move-result-object v8

    const/4 v12, 0x5

    goto :goto_2

    :cond_1
    invoke-static {v10, v4}, Lmw5;->p(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_2

    const/4 v12, 0x1

    invoke-interface {p1, v7}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(I)Ljava/lang/String;

    move-result-object v9

    :cond_2
    :goto_2
    const/4 v12, 0x6

    add-int/lit8 v7, v7, 0x1

    goto :goto_1

    :cond_3
    iget-object v1, p0, La60;->i:Ljava/util/HashMap;

    invoke-virtual {v1, v8, v9}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_4
    invoke-interface {p1}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object v1

    const-string v7, "ntacdalr"

    const-string v7, "calendar"

    invoke-static {v1, v7, v2}, Lrua;->O(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v1

    if-eqz v1, :cond_8

    invoke-interface {p1}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeCount()I

    move-result v1

    move-object v8, v5

    move-object v8, v5

    move-object v9, v8

    move-object v9, v8

    const/4 v12, 0x3

    move v7, v6

    :goto_3
    const/4 v12, 0x2

    if-ge v7, v1, :cond_7

    const/4 v12, 0x5

    invoke-interface {p1, v7}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeName(I)Ljava/lang/String;

    move-result-object v10

    const/4 v12, 0x5

    invoke-static {v10, v3}, Lmw5;->p(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v11

    const/4 v12, 0x0

    if-eqz v11, :cond_5

    invoke-interface {p1, v7}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(I)Ljava/lang/String;

    move-result-object v8

    goto :goto_4

    :cond_5
    const/4 v12, 0x0

    const-string v11, "exspfr"

    const-string v11, "prefix"

    invoke-static {v10, v11}, Lmw5;->p(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v10

    const/4 v12, 0x5

    if-eqz v10, :cond_6

    const/4 v12, 0x6

    invoke-interface {p1, v7}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(I)Ljava/lang/String;

    move-result-object v9

    :cond_6
    :goto_4
    add-int/lit8 v7, v7, 0x1

    const/4 v12, 0x1

    goto :goto_3

    :cond_7
    const/4 v12, 0x3

    iget-object v1, p0, La60;->j:Ljava/util/HashMap;

    const/4 v12, 0x3

    invoke-virtual {v1, v8, v9}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_8
    const/4 v12, 0x2

    invoke-interface {p1}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object v1

    const-string v3, "lasme"

    const-string v3, "scale"

    const/4 v12, 0x0

    invoke-static {v1, v3, v2}, Lrua;->O(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v1

    const/4 v12, 0x7

    if-eqz v1, :cond_9

    invoke-interface {p1, v6}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v1}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v1

    const/4 v12, 0x7

    iput v1, p0, La60;->e:F

    :cond_9
    const/4 v12, 0x2

    invoke-interface {p1}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object v1

    const/4 v12, 0x5

    const-string v3, "config"

    const/4 v12, 0x1

    invoke-static {v1, v3, v2}, Lrua;->O(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v1

    if-eqz v1, :cond_b

    const/4 v12, 0x3

    invoke-interface {p1}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeCount()I

    move-result v1

    const/4 v12, 0x7

    move v3, v6

    move v3, v6

    :goto_5
    if-ge v3, v1, :cond_b

    const/4 v12, 0x2

    invoke-interface {p1, v3}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeName(I)Ljava/lang/String;

    move-result-object v7

    const/4 v12, 0x2

    const-string v8, "adaptive"

    invoke-static {v7, v8}, Lmw5;->p(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v7

    const/4 v12, 0x1

    if-eqz v7, :cond_a

    invoke-interface {p1, v3}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(I)Ljava/lang/String;

    move-result-object v7

    invoke-static {v7}, Ljava/lang/Boolean;->parseBoolean(Ljava/lang/String;)Z

    move-result v7

    const/4 v12, 0x3

    iput-boolean v7, p0, La60;->k:Z

    :cond_a
    const/4 v12, 0x7

    add-int/lit8 v3, v3, 0x1

    const/4 v12, 0x7

    goto :goto_5

    :cond_b
    invoke-interface {p1}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object v1

    const/4 v12, 0x3

    const-string v3, "ibnkocao"

    const-string v3, "iconback"

    invoke-static {v1, v3, v2}, Lrua;->O(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v1

    const/4 v12, 0x7

    iget-object v3, p0, La60;->f:Ljava/lang/String;

    const/4 v12, 0x0

    if-eqz v1, :cond_12

    const/4 v12, 0x5

    invoke-interface {p1}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeCount()I

    move-result v1

    const/4 v12, 0x2

    invoke-static {v6, v1}, Lwd8;->A(II)Llu5;

    move-result-object v1

    const/4 v12, 0x4

    new-instance v7, Ljava/util/ArrayList;

    const/4 v12, 0x0

    invoke-direct {v7}, Ljava/util/ArrayList;-><init>()V

    const/4 v12, 0x4

    invoke-virtual {v1}, Lju5;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_c
    :goto_6
    move-object v8, v1

    move-object v8, v1

    const/4 v12, 0x5

    check-cast v8, Lku5;

    const/4 v12, 0x4

    iget-boolean v8, v8, Lku5;->D:Z

    if-eqz v8, :cond_11

    move-object v8, v1

    move-object v8, v1

    const/4 v12, 0x3

    check-cast v8, Leu5;

    const/4 v12, 0x2

    invoke-virtual {v8}, Leu5;->nextInt()I

    move-result v8

    const/4 v12, 0x6

    invoke-interface {p1, v8}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(I)Ljava/lang/String;

    move-result-object v8

    if-eqz v8, :cond_d

    const/4 v12, 0x1

    invoke-virtual {v0, v8, v4, v3}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v9

    const/4 v12, 0x1

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    const/4 v12, 0x6

    goto :goto_7

    :cond_d
    move-object v9, v5

    move-object v9, v5

    :goto_7
    if-nez v9, :cond_e

    goto :goto_8

    :cond_e
    invoke-virtual {v9}, Ljava/lang/Integer;->intValue()I

    move-result v10

    const/4 v12, 0x2

    if-nez v10, :cond_f

    const/4 v12, 0x0

    new-instance v10, Ljava/lang/StringBuilder;

    const/4 v12, 0x7

    const-string v11, "kb ncbcaI "

    const-string v11, "Icon back "

    const/4 v12, 0x1

    invoke-direct {v10, v11}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v10, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v8, " tonoib ndnu f"

    const-string v8, " not found in "

    const/4 v12, 0x2

    invoke-virtual {v10, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    const-string v10, "plngAiStehoetTnmxe"

    const-string v10, "ApexThemeSingleton"

    invoke-static {v10, v8}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :cond_f
    :goto_8
    const/4 v12, 0x0

    if-eqz v9, :cond_10

    const/4 v12, 0x2

    invoke-virtual {v9}, Ljava/lang/Number;->intValue()I

    move-result v8

    const/4 v12, 0x5

    if-eqz v8, :cond_10

    const/4 v12, 0x7

    goto :goto_9

    :cond_10
    move-object v9, v5

    :goto_9
    const/4 v12, 0x7

    if-eqz v9, :cond_c

    invoke-virtual {v7, v9}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    const/4 v12, 0x3

    goto :goto_6

    :cond_11
    const/4 v12, 0x6

    iput-object v7, p0, La60;->b:Ljava/util/List;

    const/4 v12, 0x2

    invoke-interface {p1}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeCount()I

    move-result v1

    move v5, v6

    move v5, v6

    :goto_a
    const/4 v12, 0x3

    if-ge v5, v1, :cond_12

    add-int/lit8 v5, v5, 0x1

    const/4 v12, 0x3

    goto :goto_a

    :cond_12
    const/4 v12, 0x3

    invoke-interface {p1}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object v1

    const-string v5, "iconmask"

    invoke-static {v1, v5, v2}, Lrua;->O(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v1

    const/4 v12, 0x5

    if-eqz v1, :cond_13

    invoke-interface {p1, v6}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(I)Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_13

    const/4 v12, 0x5

    invoke-virtual {v0, v1, v4, v3}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v1

    iput v1, p0, La60;->c:I

    :cond_13
    const/4 v12, 0x4

    invoke-interface {p1}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object v1

    const/4 v12, 0x6

    const-string v5, "puociopn"

    const-string v5, "iconupon"

    const/4 v12, 0x0

    invoke-static {v1, v5, v2}, Lrua;->O(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v1

    const/4 v12, 0x2

    if-eqz v1, :cond_14

    const/4 v12, 0x0

    invoke-interface {p1, v6}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(I)Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_14

    const/4 v12, 0x3

    invoke-virtual {v0, v1, v4, v3}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v1

    iput v1, p0, La60;->d:I

    :cond_14
    const/4 v12, 0x5

    invoke-interface {p1}, Lorg/xmlpull/v1/XmlPullParser;->next()I

    move-result v1

    const/4 v12, 0x4

    goto/16 :goto_0

    :cond_15
    :goto_b
    const/4 v12, 0x0

    return-void
.end method
