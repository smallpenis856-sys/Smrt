.class public final Lginlemon/flower/glass/SLFolderTileGlass;
.super Ljava/lang/Object;


# static fields
.field private static cachedRawBmp:Landroid/graphics/Bitmap;

.field private static cachedBlurBmp:Landroid/graphics/Bitmap;


# instance fields
.field private final view:Landroid/view/View;

.field private final isDrawer:Z

.field private final density:F

.field private surface:Ltq6;

.field private final subRect:Landroid/graphics/Rect;

.field private final tilePath:Landroid/graphics/Path;

.field private final tempMatrix:Landroid/graphics/Matrix;

.field private final frostPaint:Landroid/graphics/Paint;

.field private final sheenPaint:Landroid/graphics/Paint;

.field private final rimPaint:Landroid/graphics/Paint;

.field private final innerRimPaint:Landroid/graphics/Paint;

.field private final shadowPaint:Landroid/graphics/Paint;

.field private final dragGlassPaint:Landroid/graphics/Paint;

.field private lastPathSpec:Ljava/lang/String;

.field private lastLeft:I

.field private lastTop:I

.field private lastSize:I

.field private lastFk4Scale:F

.field private lastRadius:F

.field private appliedBmp:Landroid/graphics/Bitmap;

.field private appliedTheme:Lp7b;


# direct methods
.method public constructor <init>(Landroid/view/View;Z)V
    .locals 5

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lginlemon/flower/glass/SLFolderTileGlass;->view:Landroid/view/View;

    iput-boolean p2, p0, Lginlemon/flower/glass/SLFolderTileGlass;->isDrawer:Z

    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p2

    invoke-virtual {p2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    invoke-virtual {p2}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p2

    iget p2, p2, Landroid/util/DisplayMetrics;->density:F

    iput p2, p0, Lginlemon/flower/glass/SLFolderTileGlass;->density:F

    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    iput-object v0, p0, Lginlemon/flower/glass/SLFolderTileGlass;->subRect:Landroid/graphics/Rect;

    new-instance v0, Landroid/graphics/Path;

    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V

    iput-object v0, p0, Lginlemon/flower/glass/SLFolderTileGlass;->tilePath:Landroid/graphics/Path;

    new-instance v0, Landroid/graphics/Matrix;

    invoke-direct {v0}, Landroid/graphics/Matrix;-><init>()V

    iput-object v0, p0, Lginlemon/flower/glass/SLFolderTileGlass;->tempMatrix:Landroid/graphics/Matrix;

    const/4 v0, 0x1

    new-instance v1, Landroid/graphics/Paint;

    invoke-direct {v1, v0}, Landroid/graphics/Paint;-><init>(I)V

    sget-object v2, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iput-object v1, p0, Lginlemon/flower/glass/SLFolderTileGlass;->frostPaint:Landroid/graphics/Paint;

    new-instance v1, Landroid/graphics/Paint;

    invoke-direct {v1, v0}, Landroid/graphics/Paint;-><init>(I)V

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iput-object v1, p0, Lginlemon/flower/glass/SLFolderTileGlass;->sheenPaint:Landroid/graphics/Paint;

    new-instance v1, Landroid/graphics/Paint;

    invoke-direct {v1, v0}, Landroid/graphics/Paint;-><init>(I)V

    sget-object v3, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, v3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    const v4, 0x3f99999a    # 1.2f

    mul-float/2addr v4, p2

    invoke-virtual {v1, v4}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    iput-object v1, p0, Lginlemon/flower/glass/SLFolderTileGlass;->rimPaint:Landroid/graphics/Paint;

    new-instance v1, Landroid/graphics/Paint;

    invoke-direct {v1, v0}, Landroid/graphics/Paint;-><init>(I)V

    invoke-virtual {v1, v3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    const v3, 0x3f333333    # 0.7f

    mul-float/2addr v3, p2

    invoke-virtual {v1, v3}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    const v3, 0x1effffff

    invoke-virtual {v1, v3}, Landroid/graphics/Paint;->setColor(I)V

    iput-object v1, p0, Lginlemon/flower/glass/SLFolderTileGlass;->innerRimPaint:Landroid/graphics/Paint;

    new-instance v1, Landroid/graphics/Paint;

    invoke-direct {v1, v0}, Landroid/graphics/Paint;-><init>(I)V

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    const/high16 v0, 0x22000000

    invoke-virtual {v1, v0}, Landroid/graphics/Paint;->setColor(I)V

    const/high16 v0, 0x40400000    # 3.0f

    mul-float/2addr p2, v0

    const/4 v0, 0x0

    cmpl-float v0, p2, v0

    if-lez v0, :cond_0

    new-instance v0, Landroid/graphics/BlurMaskFilter;

    sget-object v2, Landroid/graphics/BlurMaskFilter$Blur;->NORMAL:Landroid/graphics/BlurMaskFilter$Blur;

    invoke-direct {v0, p2, v2}, Landroid/graphics/BlurMaskFilter;-><init>(FLandroid/graphics/BlurMaskFilter$Blur;)V

    invoke-virtual {v1, v0}, Landroid/graphics/Paint;->setMaskFilter(Landroid/graphics/MaskFilter;)Landroid/graphics/MaskFilter;

    :cond_0
    iput-object v1, p0, Lginlemon/flower/glass/SLFolderTileGlass;->shadowPaint:Landroid/graphics/Paint;

    new-instance v1, Landroid/graphics/Paint;

    const/4 v0, 0x1

    invoke-direct {v1, v0}, Landroid/graphics/Paint;-><init>(I)V

    sget-object v0, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, v0}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iput-object v1, p0, Lginlemon/flower/glass/SLFolderTileGlass;->dragGlassPaint:Landroid/graphics/Paint;

    const/4 p2, -0x1

    iput p2, p0, Lginlemon/flower/glass/SLFolderTileGlass;->lastLeft:I

    iput p2, p0, Lginlemon/flower/glass/SLFolderTileGlass;->lastTop:I

    const/4 p2, 0x0

    iput p2, p0, Lginlemon/flower/glass/SLFolderTileGlass;->lastSize:I

    return-void
.end method

.method private static getOrCreateBlurredWallpaper(Lr5a;Z)Landroid/graphics/Bitmap;
    .locals 5

    if-eqz p1, :cond_0

    iget-object v0, p0, Lr5a;->l:Landroid/graphics/Bitmap;

    if-nez v0, :cond_1

    iget-object v0, p0, Lr5a;->m:Landroid/graphics/Bitmap;

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lr5a;->m:Landroid/graphics/Bitmap;

    if-nez v0, :cond_1

    iget-object v0, p0, Lr5a;->l:Landroid/graphics/Bitmap;

    :cond_1
    :goto_0
    if-eqz v0, :cond_2

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result p1

    if-nez p1, :cond_2

    return-object v0

    :cond_2
    iget-object p0, p0, Lr5a;->o:Landroid/graphics/Bitmap;

    const/4 p1, 0x0

    if-eqz p0, :cond_6

    invoke-virtual {p0}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v0

    if-eqz v0, :cond_3

    goto :goto_1

    :cond_3
    sget-object v0, Lginlemon/flower/glass/SLFolderTileGlass;->cachedRawBmp:Landroid/graphics/Bitmap;

    if-ne p0, v0, :cond_4

    sget-object v0, Lginlemon/flower/glass/SLFolderTileGlass;->cachedBlurBmp:Landroid/graphics/Bitmap;

    if-eqz v0, :cond_4

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v1

    if-nez v1, :cond_4

    return-object v0

    :cond_4
    :try_start_0
    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v0

    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v1

    if-lez v0, :cond_6

    if-lez v1, :cond_6

    const/16 v2, 0x168

    if-le v1, v0, :cond_5

    mul-int/2addr v0, v2

    div-int/2addr v0, v1

    const/4 v1, 0x1

    invoke-static {v1, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    move v1, v2

    goto :goto_2

    :cond_5
    mul-int/2addr v1, v2

    div-int/2addr v1, v0

    const/4 v0, 0x1

    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    move v0, v2

    :goto_2
    const/4 v2, 0x1

    invoke-static {p0, v0, v1, v2}, Landroid/graphics/Bitmap;->createScaledBitmap(Landroid/graphics/Bitmap;IIZ)Landroid/graphics/Bitmap;

    move-result-object v0

    if-eqz v0, :cond_6

    invoke-static {}, Lvy1;->w()Lginlemon/flower/App;

    move-result-object v1

    const/high16 v3, 0x41600000    # 14.0f

    const/4 v4, 0x0

    invoke-static {v1, v0, v3, v2, v4}, Llm5;->b(Lginlemon/flower/App;Landroid/graphics/Bitmap;FZZ)Landroid/graphics/Bitmap;

    move-result-object v0

    if-eqz v0, :cond_6

    sput-object p0, Lginlemon/flower/glass/SLFolderTileGlass;->cachedRawBmp:Landroid/graphics/Bitmap;

    sput-object v0, Lginlemon/flower/glass/SLFolderTileGlass;->cachedBlurBmp:Landroid/graphics/Bitmap;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object v0

    :catchall_0
    :cond_6
    :goto_1
    return-object p1
.end method

.method private static createShaderSpec(Lp7b;ZLandroid/graphics/Bitmap;)Lzs0;
    .locals 12

    if-eqz p2, :cond_1

    invoke-virtual {p2}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v0

    if-nez v0, :cond_1

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x21

    if-lt v0, v1, :cond_0

    new-instance v1, Lnkb;

    const/16 v2, 0x14

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    sget-object v6, Lekb;->i:Lekb;

    const/4 v7, 0x0

    sget-object v8, Ljkb;->F:Ljkb;

    const/high16 v9, 0x41200000    # 10.0f

    const/high16 v10, 0x41900000    # 18.0f

    const v11, 0x3f4ccccd    # 0.8f

    invoke-direct/range {v1 .. v11}, Lnkb;-><init>(IIIILekb;ILjkb;FFF)V

    new-instance p0, Lws0;

    invoke-direct {p0, v1, p2}, Lws0;-><init>(Lpkb;Landroid/graphics/Bitmap;)V

    new-instance p1, Lzs0;

    invoke-direct {p1, p0}, Lzs0;-><init>(Lws0;)V

    return-object p1

    :cond_0
    new-instance v0, Lkkb;

    const/16 p0, 0x14

    const/4 p1, 0x0

    const/16 v1, 0x8

    invoke-direct {v0, p0, p1, p1, v1}, Lkkb;-><init>(IIII)V

    new-instance p0, Lws0;

    invoke-direct {p0, v0, p2}, Lws0;-><init>(Lpkb;Landroid/graphics/Bitmap;)V

    new-instance p1, Lzs0;

    invoke-direct {p1, p0}, Lzs0;-><init>(Lws0;)V

    return-object p1

    :cond_1
    if-eqz p0, :cond_3

    :try_start_theme
    if-eqz p1, :cond_2

    invoke-virtual {p0}, Lp7b;->f()Lws0;

    move-result-object p0

    goto :goto_0

    :cond_2
    invoke-virtual {p0}, Lp7b;->l()Lws0;

    move-result-object p0

    :goto_0
    new-instance p1, Lzs0;

    invoke-direct {p1, p0}, Lzs0;-><init>(Lws0;)V
    :try_end_theme
    .catchall {:try_start_theme .. :try_end_theme} :catchall_theme

    return-object p1

    :catchall_theme
    :cond_3
    new-instance p0, Lmkb;

    const p1, 0x26ffffff

    const/4 p2, 0x0

    invoke-direct {p0, p1, p2, p2}, Lmkb;-><init>(III)V

    new-instance p1, Lws0;

    const/4 p2, 0x0

    invoke-direct {p1, p0, p2}, Lws0;-><init>(Lpkb;Landroid/graphics/Bitmap;)V

    new-instance p0, Lzs0;

    invoke-direct {p0, p1}, Lzs0;-><init>(Lws0;)V

    return-object p0
.end method

.method private ensureSurface(Lp7b;)V
    .locals 3

    :try_start_ensure
    if-nez p1, :cond_0

    sget-object p1, Lginlemon/flower/HomeScreen;->L0:Lr5a;

    :cond_0
    instance-of v0, p1, Lr5a;

    if-eqz v0, :cond_1

    move-object v0, p1

    check-cast v0, Lr5a;

    iget-boolean v1, p0, Lginlemon/flower/glass/SLFolderTileGlass;->isDrawer:Z

    invoke-static {v0, v1}, Lginlemon/flower/glass/SLFolderTileGlass;->getOrCreateBlurredWallpaper(Lr5a;Z)Landroid/graphics/Bitmap;

    move-result-object v0

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    :goto_0
    iget-object v1, p0, Lginlemon/flower/glass/SLFolderTileGlass;->surface:Ltq6;

    if-nez v1, :cond_2

    iget-boolean v1, p0, Lginlemon/flower/glass/SLFolderTileGlass;->isDrawer:Z

    invoke-static {p1, v1, v0}, Lginlemon/flower/glass/SLFolderTileGlass;->createShaderSpec(Lp7b;ZLandroid/graphics/Bitmap;)Lzs0;

    move-result-object v1

    new-instance v2, Ltq6;

    iget-object v0, p0, Lginlemon/flower/glass/SLFolderTileGlass;->view:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-direct {v2, v0, v1}, Ltq6;-><init>(Landroid/content/Context;Lzs0;)V

    iget-object v0, p0, Lginlemon/flower/glass/SLFolderTileGlass;->subRect:Landroid/graphics/Rect;

    iput-object v0, v2, Ltq6;->L:Landroid/graphics/Rect;

    iput-object v2, p0, Lginlemon/flower/glass/SLFolderTileGlass;->surface:Ltq6;

    iput-object p1, p0, Lginlemon/flower/glass/SLFolderTileGlass;->appliedTheme:Lp7b;

    instance-of v0, p1, Lr5a;

    if-eqz v0, :cond_5

    check-cast p1, Lr5a;

    iget-boolean v0, p0, Lginlemon/flower/glass/SLFolderTileGlass;->isDrawer:Z

    invoke-static {p1, v0}, Lginlemon/flower/glass/SLFolderTileGlass;->getOrCreateBlurredWallpaper(Lr5a;Z)Landroid/graphics/Bitmap;

    move-result-object p1

    iput-object p1, p0, Lginlemon/flower/glass/SLFolderTileGlass;->appliedBmp:Landroid/graphics/Bitmap;

    goto :goto_1

    :cond_2
    iget-object v2, p0, Lginlemon/flower/glass/SLFolderTileGlass;->appliedTheme:Lp7b;

    if-ne p1, v2, :cond_3

    iget-object v2, p0, Lginlemon/flower/glass/SLFolderTileGlass;->appliedBmp:Landroid/graphics/Bitmap;

    if-eq v0, v2, :cond_4

    :cond_3
    iget-boolean v2, p0, Lginlemon/flower/glass/SLFolderTileGlass;->isDrawer:Z

    invoke-static {p1, v2, v0}, Lginlemon/flower/glass/SLFolderTileGlass;->createShaderSpec(Lp7b;ZLandroid/graphics/Bitmap;)Lzs0;

    move-result-object v2

    invoke-virtual {v1, v2}, Ltq6;->d(Lzs0;)V

    iput-object p1, p0, Lginlemon/flower/glass/SLFolderTileGlass;->appliedTheme:Lp7b;

    iput-object v0, p0, Lginlemon/flower/glass/SLFolderTileGlass;->appliedBmp:Landroid/graphics/Bitmap;

    :cond_4
    move-object v2, v1

    :cond_5
    :goto_1
    iget-object p1, v2, Ltq6;->E:Landroid/view/View;

    if-nez p1, :cond_6

    iget-object p1, p0, Lginlemon/flower/glass/SLFolderTileGlass;->view:Landroid/view/View;

    invoke-virtual {p1}, Landroid/view/View;->isAttachedToWindow()Z

    move-result p1

    if-eqz p1, :cond_6

    iget-object p1, p0, Lginlemon/flower/glass/SLFolderTileGlass;->view:Landroid/view/View;

    invoke-virtual {v2, p1}, Ltq6;->a(Landroid/view/View;)V
    :try_end_ensure
    .catchall {:try_start_ensure .. :try_end_ensure} :catchall_ensure

    :catchall_ensure
    :cond_6
    return-void
.end method

.method private updateGeometry(III)Z
    .locals 16

    move-object/from16 v0, p0

    move/from16 v1, p1

    move/from16 v2, p2

    move/from16 v3, p3

    const/4 v4, 0x0

    const/4 v5, 0x4

    if-ge v3, v5, :cond_0

    return v4

    :cond_0
    iget-boolean v5, v0, Lginlemon/flower/glass/SLFolderTileGlass;->isDrawer:Z

    if-eqz v5, :cond_1

    invoke-static {}, Lcf5;->b()Lse5;

    move-result-object v5

    goto :goto_0

    :cond_1
    invoke-static {}, Lcf5;->c()Lse5;

    move-result-object v5

    :goto_0
    iget-boolean v6, v5, Lse5;->b:Z

    if-eqz v6, :cond_2

    iget-object v5, v5, Lse5;->a:Ljava/lang/String;

    goto :goto_1

    :cond_2
    sget-object v5, Lfl8;->h:Lfl8;

    invoke-virtual {v5}, Lfl8;->a()Ljava/lang/String;

    move-result-object v5

    :goto_1
    invoke-static {}, Lnv0;->e0()Lfk4;

    move-result-object v6

    iget v6, v6, Lfk4;->i:F

    iget v7, v0, Lginlemon/flower/glass/SLFolderTileGlass;->lastLeft:I

    if-ne v1, v7, :cond_3

    iget v7, v0, Lginlemon/flower/glass/SLFolderTileGlass;->lastTop:I

    if-ne v2, v7, :cond_3

    iget v7, v0, Lginlemon/flower/glass/SLFolderTileGlass;->lastSize:I

    if-ne v3, v7, :cond_3

    iget v7, v0, Lginlemon/flower/glass/SLFolderTileGlass;->lastFk4Scale:F

    cmpl-float v7, v6, v7

    if-nez v7, :cond_3

    iget-object v7, v0, Lginlemon/flower/glass/SLFolderTileGlass;->lastPathSpec:Ljava/lang/String;

    invoke-virtual {v5, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_3

    const/4 v1, 0x1

    return v1

    :cond_3
    iput v1, v0, Lginlemon/flower/glass/SLFolderTileGlass;->lastLeft:I

    iput v2, v0, Lginlemon/flower/glass/SLFolderTileGlass;->lastTop:I

    iput v3, v0, Lginlemon/flower/glass/SLFolderTileGlass;->lastSize:I

    iput v6, v0, Lginlemon/flower/glass/SLFolderTileGlass;->lastFk4Scale:F

    iput-object v5, v0, Lginlemon/flower/glass/SLFolderTileGlass;->lastPathSpec:Ljava/lang/String;

    int-to-float v7, v3

    const/high16 v8, 0x40000000    # 2.0f

    mul-float v9, v7, v8

    const/high16 v10, 0x42800000    # 64.0f

    div-float/2addr v9, v10

    invoke-static {v9}, Lsy6;->P(F)I

    move-result v9

    int-to-float v9, v9

    invoke-static {v3}, Lrh;->a(I)F

    move-result v10

    add-float/2addr v10, v9

    mul-float v9, v10, v8

    sub-float v9, v7, v9

    const/high16 v11, 0x3f800000    # 1.0f

    cmpg-float v12, v9, v11

    if-gtz v12, :cond_4

    return v4

    :cond_4
    mul-float v4, v9, v6

    sub-float/2addr v11, v6

    mul-float/2addr v11, v9

    div-float/2addr v11, v8

    add-float/2addr v11, v10

    int-to-float v1, v1

    add-float/2addr v1, v11

    int-to-float v2, v2

    add-float/2addr v2, v11

    add-float v3, v1, v4

    add-float v6, v2, v4

    iget-object v7, v0, Lginlemon/flower/glass/SLFolderTileGlass;->subRect:Landroid/graphics/Rect;

    invoke-static {v1}, Lsy6;->P(F)I

    move-result v8

    invoke-static {v2}, Lsy6;->P(F)I

    move-result v9

    invoke-static {v3}, Lsy6;->P(F)I

    move-result v10

    invoke-static {v6}, Lsy6;->P(F)I

    move-result v11

    invoke-virtual {v7, v8, v9, v10, v11}, Landroid/graphics/Rect;->set(IIII)V

    const v7, 0x3e6b851f    # 0.23f

    mul-float/2addr v7, v4

    iput v7, v0, Lginlemon/flower/glass/SLFolderTileGlass;->lastRadius:F

    invoke-static {v5}, Lqjc;->t(Ljava/lang/String;)Landroid/graphics/Path;

    move-result-object v5

    iget-object v7, v0, Lginlemon/flower/glass/SLFolderTileGlass;->tempMatrix:Landroid/graphics/Matrix;

    const/high16 v8, 0x44800000    # 1024.0f

    div-float v8, v4, v8

    const/4 v9, 0x0

    invoke-virtual {v7, v8, v8, v9, v9}, Landroid/graphics/Matrix;->setScale(FFFF)V

    invoke-virtual {v7, v1, v2}, Landroid/graphics/Matrix;->postTranslate(FF)Z

    invoke-virtual {v5, v7}, Landroid/graphics/Path;->transform(Landroid/graphics/Matrix;)V

    iget-object v7, v0, Lginlemon/flower/glass/SLFolderTileGlass;->tilePath:Landroid/graphics/Path;

    invoke-virtual {v7, v5}, Landroid/graphics/Path;->set(Landroid/graphics/Path;)V

    sget-object v15, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    new-instance v8, Landroid/graphics/LinearGradient;

    const v13, 0x26ffffff

    const v14, 0x10ffffff

    move v9, v1

    move v10, v2

    move v11, v3

    move v12, v6

    invoke-direct/range {v8 .. v15}, Landroid/graphics/LinearGradient;-><init>(FFFFIILandroid/graphics/Shader$TileMode;)V

    iget-object v5, v0, Lginlemon/flower/glass/SLFolderTileGlass;->frostPaint:Landroid/graphics/Paint;

    invoke-virtual {v5, v8}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    const v5, 0x3ef5c28f    # 0.48f

    mul-float/2addr v4, v5

    add-float v12, v2, v4

    new-instance v8, Landroid/graphics/LinearGradient;

    const v13, 0x22ffffff

    const/4 v14, 0x0

    move v9, v1

    move v10, v2

    move v11, v1

    invoke-direct/range {v8 .. v15}, Landroid/graphics/LinearGradient;-><init>(FFFFIILandroid/graphics/Shader$TileMode;)V

    iget-object v4, v0, Lginlemon/flower/glass/SLFolderTileGlass;->sheenPaint:Landroid/graphics/Paint;

    invoke-virtual {v4, v8}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    const/4 v4, 0x4

    new-array v13, v4, [I

    fill-array-data v13, :array_0

    new-array v14, v4, [F

    fill-array-data v14, :array_1

    new-instance v8, Landroid/graphics/LinearGradient;

    move v9, v1

    move v10, v2

    move v11, v3

    move v12, v6

    invoke-direct/range {v8 .. v15}, Landroid/graphics/LinearGradient;-><init>(FFFF[I[FLandroid/graphics/Shader$TileMode;)V

    iget-object v1, v0, Lginlemon/flower/glass/SLFolderTileGlass;->rimPaint:Landroid/graphics/Paint;

    invoke-virtual {v1, v8}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    const/4 v1, 0x1

    return v1

    nop

    :array_0
    .array-data 4
        -0x5b000001
        0x36ffffff
        0x1affffff
        0x52ffffff
    .end array-data

    :array_1
    .array-data 4
        0x0
        0x3eb33333    # 0.35f
        0x3f2e147b    # 0.68f
        0x3f800000    # 1.0f
    .end array-data
.end method


# virtual methods
.method public onAttached()V
    .locals 2

    sget-object v0, Lginlemon/flower/HomeScreen;->L0:Lr5a;

    invoke-direct {p0, v0}, Lginlemon/flower/glass/SLFolderTileGlass;->ensureSurface(Lp7b;)V

    iget-object v0, p0, Lginlemon/flower/glass/SLFolderTileGlass;->surface:Ltq6;

    if-eqz v0, :cond_0

    iget-object v1, v0, Ltq6;->E:Landroid/view/View;

    if-nez v1, :cond_0

    iget-object v1, p0, Lginlemon/flower/glass/SLFolderTileGlass;->view:Landroid/view/View;

    invoke-virtual {v0, v1}, Ltq6;->a(Landroid/view/View;)V

    :cond_0
    return-void
.end method

.method public onDetached()V
    .locals 1

    iget-object v0, p0, Lginlemon/flower/glass/SLFolderTileGlass;->surface:Ltq6;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ltq6;->b()V

    :cond_0
    return-void
.end method

.method public updateTheme(Lp7b;)V
    .locals 0

    invoke-direct {p0, p1}, Lginlemon/flower/glass/SLFolderTileGlass;->ensureSurface(Lp7b;)V

    iget-object p1, p0, Lginlemon/flower/glass/SLFolderTileGlass;->view:Landroid/view/View;

    invoke-virtual {p1}, Landroid/view/View;->invalidate()V

    return-void
.end method

.method public invalidateGeometry()V
    .locals 1

    const/4 v0, 0x0

    iput v0, p0, Lginlemon/flower/glass/SLFolderTileGlass;->lastSize:I

    return-void
.end method

.method public draw(Landroid/graphics/Canvas;III)V
    .locals 4

    if-nez p1, :cond_has_canvas

    return-void

    :cond_has_canvas
    invoke-direct {p0, p2, p3, p4}, Lginlemon/flower/glass/SLFolderTileGlass;->updateGeometry(III)Z

    move-result p2

    if-nez p2, :cond_0

    return-void

    :cond_0
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    move-result p3

    iget-object p2, p0, Lginlemon/flower/glass/SLFolderTileGlass;->tilePath:Landroid/graphics/Path;

    sget-object p4, Landroid/graphics/Region$Op;->DIFFERENCE:Landroid/graphics/Region$Op;

    invoke-virtual {p1, p2, p4}, Landroid/graphics/Canvas;->clipPath(Landroid/graphics/Path;Landroid/graphics/Region$Op;)Z

    iget p4, p0, Lginlemon/flower/glass/SLFolderTileGlass;->density:F

    const/high16 v0, 0x3fc00000    # 1.5f

    mul-float/2addr p4, v0

    const/4 v0, 0x0

    invoke-virtual {p1, v0, p4}, Landroid/graphics/Canvas;->translate(FF)V

    iget-object p4, p0, Lginlemon/flower/glass/SLFolderTileGlass;->tilePath:Landroid/graphics/Path;

    iget-object v1, p0, Lginlemon/flower/glass/SLFolderTileGlass;->shadowPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, p4, v1}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    invoke-virtual {p1, p3}, Landroid/graphics/Canvas;->restoreToCount(I)V

    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    move-result p3

    iget-object p4, p0, Lginlemon/flower/glass/SLFolderTileGlass;->tilePath:Landroid/graphics/Path;

    invoke-virtual {p1, p4}, Landroid/graphics/Canvas;->clipPath(Landroid/graphics/Path;)Z

    invoke-virtual {p1}, Landroid/graphics/Canvas;->isHardwareAccelerated()Z

    move-result p4

    if-eqz p4, :cond_sw_canvas

    iget-object p4, p0, Lginlemon/flower/glass/SLFolderTileGlass;->view:Landroid/view/View;

    invoke-virtual {p4}, Landroid/view/View;->isShown()Z

    move-result p4

    if-eqz p4, :cond_sw_canvas

    sget-object p2, Lginlemon/flower/HomeScreen;->L0:Lr5a;

    invoke-direct {p0, p2}, Lginlemon/flower/glass/SLFolderTileGlass;->ensureSurface(Lp7b;)V

    iget-object p2, p0, Lginlemon/flower/glass/SLFolderTileGlass;->surface:Ltq6;

    if-eqz p2, :cond_sw_canvas

    :try_start_hw_draw
    iget-object p4, p2, Ltq6;->D:Landroid/graphics/RectF;

    iget-object v1, p0, Lginlemon/flower/glass/SLFolderTileGlass;->subRect:Landroid/graphics/Rect;

    invoke-virtual {p4, v1}, Landroid/graphics/RectF;->set(Landroid/graphics/Rect;)V

    iget p4, p0, Lginlemon/flower/glass/SLFolderTileGlass;->lastRadius:F

    invoke-virtual {p2, p4}, Ltq6;->e(F)Z

    iget-object p2, p2, Ltq6;->e:Lzs0;

    iget-object p2, p2, Lzs0;->e:Landroid/graphics/Paint;

    iget-object p4, p0, Lginlemon/flower/glass/SLFolderTileGlass;->tilePath:Landroid/graphics/Path;

    invoke-virtual {p1, p4, p2}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V
    :try_end_hw_draw
    .catchall {:try_start_hw_draw .. :try_end_hw_draw} :catchall_hw_draw

    goto :goto_overlays

    :catchall_hw_draw
    :cond_sw_canvas
    iget-object p4, p0, Lginlemon/flower/glass/SLFolderTileGlass;->tilePath:Landroid/graphics/Path;

    iget-object p2, p0, Lginlemon/flower/glass/SLFolderTileGlass;->dragGlassPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, p4, p2}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    :goto_overlays

    iget-object p2, p0, Lginlemon/flower/glass/SLFolderTileGlass;->tilePath:Landroid/graphics/Path;

    iget-object p4, p0, Lginlemon/flower/glass/SLFolderTileGlass;->frostPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, p2, p4}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    iget-object p2, p0, Lginlemon/flower/glass/SLFolderTileGlass;->tilePath:Landroid/graphics/Path;

    iget-object p4, p0, Lginlemon/flower/glass/SLFolderTileGlass;->sheenPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, p2, p4}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    iget-object p2, p0, Lginlemon/flower/glass/SLFolderTileGlass;->tilePath:Landroid/graphics/Path;

    iget-object p4, p0, Lginlemon/flower/glass/SLFolderTileGlass;->rimPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, p2, p4}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    iget p2, p0, Lginlemon/flower/glass/SLFolderTileGlass;->density:F

    const p4, 0x3f19999a    # 0.6f

    mul-float/2addr p2, p4

    invoke-virtual {p1, v0, p2}, Landroid/graphics/Canvas;->translate(FF)V

    iget-object p2, p0, Lginlemon/flower/glass/SLFolderTileGlass;->tilePath:Landroid/graphics/Path;

    iget-object p4, p0, Lginlemon/flower/glass/SLFolderTileGlass;->innerRimPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, p2, p4}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    invoke-virtual {p1, p3}, Landroid/graphics/Canvas;->restoreToCount(I)V

    return-void
.end method
