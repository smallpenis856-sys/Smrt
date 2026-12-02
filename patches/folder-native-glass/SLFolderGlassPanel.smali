.class public final Lginlemon/flower/glass/SLFolderGlassPanel;
.super Landroidx/constraintlayout/widget/ConstraintLayout;


# static fields
.field private static activePanels:I

.field private static cachedCardBlurBmp:Landroid/graphics/Bitmap;

.field private static cachedRawBmp:Landroid/graphics/Bitmap;

.field private static cachedScreenBlurBmp:Landroid/graphics/Bitmap;


# instance fields
.field private appliedBmp:Landroid/graphics/Bitmap;

.field private blurredTarget:Landroid/view/View;

.field private final cardPath:Landroid/graphics/Path;

.field private final cardRect:Landroid/graphics/RectF;

.field private final density:F

.field private final frostPaint:Landroid/graphics/Paint;

.field private final innerRimPaint:Landroid/graphics/Paint;

.field private final innerRimRect:Landroid/graphics/RectF;

.field private lastH:I

.field private lastW:I

.field private final rimPaint:Landroid/graphics/Paint;

.field private final rimRect:Landroid/graphics/RectF;

.field private final shadowPaint:Landroid/graphics/Paint;

.field private final sheenPaint:Landroid/graphics/Paint;

.field private surface:Ltq6;

.field private final swFallbackPaint:Landroid/graphics/Paint;


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 5

    invoke-direct {p0, p1, p2}, Landroidx/constraintlayout/widget/ConstraintLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const/4 p2, 0x0

    invoke-virtual {p0, p2}, Landroid/view/View;->setWillNotDraw(Z)V

    invoke-virtual {p0, p2}, Landroid/view/ViewGroup;->setClipChildren(Z)V

    invoke-virtual {p0, p2}, Landroid/view/ViewGroup;->setClipToPadding(Z)V

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p1

    iget p1, p1, Landroid/util/DisplayMetrics;->density:F

    iput p1, p0, Lginlemon/flower/glass/SLFolderGlassPanel;->density:F

    new-instance p2, Landroid/graphics/Path;

    invoke-direct {p2}, Landroid/graphics/Path;-><init>()V

    iput-object p2, p0, Lginlemon/flower/glass/SLFolderGlassPanel;->cardPath:Landroid/graphics/Path;

    new-instance p2, Landroid/graphics/RectF;

    invoke-direct {p2}, Landroid/graphics/RectF;-><init>()V

    iput-object p2, p0, Lginlemon/flower/glass/SLFolderGlassPanel;->cardRect:Landroid/graphics/RectF;

    new-instance p2, Landroid/graphics/RectF;

    invoke-direct {p2}, Landroid/graphics/RectF;-><init>()V

    iput-object p2, p0, Lginlemon/flower/glass/SLFolderGlassPanel;->rimRect:Landroid/graphics/RectF;

    new-instance p2, Landroid/graphics/RectF;

    invoke-direct {p2}, Landroid/graphics/RectF;-><init>()V

    iput-object p2, p0, Lginlemon/flower/glass/SLFolderGlassPanel;->innerRimRect:Landroid/graphics/RectF;

    const/4 p2, 0x1

    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, p2}, Landroid/graphics/Paint;-><init>(I)V

    sget-object v1, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iput-object v0, p0, Lginlemon/flower/glass/SLFolderGlassPanel;->frostPaint:Landroid/graphics/Paint;

    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, p2}, Landroid/graphics/Paint;-><init>(I)V

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iput-object v0, p0, Lginlemon/flower/glass/SLFolderGlassPanel;->sheenPaint:Landroid/graphics/Paint;

    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, p2}, Landroid/graphics/Paint;-><init>(I)V

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    const v2, 0x38ffffff

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setColor(I)V

    iput-object v0, p0, Lginlemon/flower/glass/SLFolderGlassPanel;->swFallbackPaint:Landroid/graphics/Paint;

    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, p2}, Landroid/graphics/Paint;-><init>(I)V

    sget-object v2, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    const v3, 0x3fa66666    # 1.3f

    mul-float/2addr v3, p1

    invoke-virtual {v0, v3}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    iput-object v0, p0, Lginlemon/flower/glass/SLFolderGlassPanel;->rimPaint:Landroid/graphics/Paint;

    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, p2}, Landroid/graphics/Paint;-><init>(I)V

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    const v2, 0x3f4ccccd    # 0.8f

    mul-float/2addr v2, p1

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    const v2, 0x1affffff

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setColor(I)V

    iput-object v0, p0, Lginlemon/flower/glass/SLFolderGlassPanel;->innerRimPaint:Landroid/graphics/Paint;

    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, p2}, Landroid/graphics/Paint;-><init>(I)V

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    const/high16 p2, 0x26000000

    invoke-virtual {v0, p2}, Landroid/graphics/Paint;->setColor(I)V

    const/high16 p2, 0x41600000    # 14.0f

    mul-float/2addr p1, p2

    const/4 p2, 0x0

    cmpl-float p2, p1, p2

    if-lez p2, :cond_0

    new-instance p2, Landroid/graphics/BlurMaskFilter;

    sget-object v1, Landroid/graphics/BlurMaskFilter$Blur;->NORMAL:Landroid/graphics/BlurMaskFilter$Blur;

    invoke-direct {p2, p1, v1}, Landroid/graphics/BlurMaskFilter;-><init>(FLandroid/graphics/BlurMaskFilter$Blur;)V

    invoke-virtual {v0, p2}, Landroid/graphics/Paint;->setMaskFilter(Landroid/graphics/MaskFilter;)Landroid/graphics/MaskFilter;

    :cond_0
    iput-object v0, p0, Lginlemon/flower/glass/SLFolderGlassPanel;->shadowPaint:Landroid/graphics/Paint;

    return-void
.end method

.method private static blurBitmap(Landroid/graphics/Bitmap;IF)Landroid/graphics/Bitmap;
    .locals 5

    const/4 v0, 0x0

    if-eqz p0, :cond_4

    invoke-virtual {p0}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_2

    :cond_0
    :try_start_0
    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v1

    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v2

    if-lez v1, :cond_4

    if-gtz v2, :cond_1

    goto :goto_2

    :cond_1
    const/4 v3, 0x1

    if-le v2, v1, :cond_2

    mul-int/2addr v1, p1

    div-int/2addr v1, v2

    invoke-static {v3, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    move v2, p1

    goto :goto_0

    :cond_2
    mul-int/2addr v2, p1

    div-int/2addr v2, v1

    invoke-static {v3, v2}, Ljava/lang/Math;->max(II)I

    move-result v2

    move v1, p1

    :goto_0
    invoke-static {p0, v1, v2, v3}, Landroid/graphics/Bitmap;->createScaledBitmap(Landroid/graphics/Bitmap;IIZ)Landroid/graphics/Bitmap;

    move-result-object p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    if-nez p1, :cond_3

    return-object v0

    :cond_3
    :try_start_1
    invoke-static {}, Lvy1;->w()Lginlemon/flower/App;

    move-result-object v4

    const/4 v0, 0x0

    invoke-static {v4, p1, p2, v3, v0}, Llm5;->b(Lginlemon/flower/App;Landroid/graphics/Bitmap;FZZ)Landroid/graphics/Bitmap;

    move-result-object p2

    if-eqz p2, :cond_3b

    invoke-virtual {p2}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-nez v0, :cond_3b

    return-object p2

    :catchall_0
    :cond_3b
    :try_start_2
    div-int/lit8 p2, v1, 0x4

    invoke-static {v3, p2}, Ljava/lang/Math;->max(II)I

    move-result p2

    div-int/lit8 v0, v2, 0x4

    invoke-static {v3, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    invoke-static {p1, p2, v0, v3}, Landroid/graphics/Bitmap;->createScaledBitmap(Landroid/graphics/Bitmap;IIZ)Landroid/graphics/Bitmap;

    move-result-object p2

    invoke-static {p2, v1, v2, v3}, Landroid/graphics/Bitmap;->createScaledBitmap(Landroid/graphics/Bitmap;IIZ)Landroid/graphics/Bitmap;

    move-result-object p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    return-object p0

    :catchall_1
    return-object p0

    :cond_4
    :goto_2
    return-object v0
.end method

.method private static createShaderSpec(Landroid/graphics/Bitmap;)Lzs0;
    .locals 12

    if-eqz p0, :cond_2

    invoke-virtual {p0}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x21

    if-lt v0, v1, :cond_1

    new-instance v1, Lnkb;

    const/16 v2, 0x1c

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    sget-object v6, Lekb;->i:Lekb;

    const/4 v7, 0x0

    sget-object v8, Ljkb;->F:Ljkb;

    const/high16 v9, 0x41c00000    # 24.0f

    const/high16 v10, 0x42000000    # 32.0f

    const v11, 0x3f266666    # 0.65f

    invoke-direct/range {v1 .. v11}, Lnkb;-><init>(IIIILekb;ILjkb;FFF)V

    new-instance v0, Lws0;

    invoke-direct {v0, v1, p0}, Lws0;-><init>(Lpkb;Landroid/graphics/Bitmap;)V

    new-instance p0, Lzs0;

    invoke-direct {p0, v0}, Lzs0;-><init>(Lws0;)V

    return-object p0

    :cond_1
    new-instance v0, Lkkb;

    const/16 v1, 0x1c

    const/4 v2, 0x0

    const/16 v3, 0x8

    invoke-direct {v0, v1, v2, v2, v3}, Lkkb;-><init>(IIII)V

    new-instance v1, Lws0;

    invoke-direct {v1, v0, p0}, Lws0;-><init>(Lpkb;Landroid/graphics/Bitmap;)V

    new-instance p0, Lzs0;

    invoke-direct {p0, v1}, Lzs0;-><init>(Lws0;)V

    return-object p0

    :cond_2
    :goto_0
    sget-object p0, Lginlemon/flower/HomeScreen;->L0:Lr5a;

    if-eqz p0, :cond_3

    invoke-virtual {p0}, Lr5a;->l()Lws0;

    move-result-object p0

    new-instance v0, Lzs0;

    invoke-direct {v0, p0}, Lzs0;-><init>(Lws0;)V

    return-object v0

    :cond_3
    const/4 p0, 0x0

    return-object p0
.end method

.method private ensureSurface()V
    .locals 3

    invoke-static {}, Lginlemon/flower/glass/SLFolderGlassPanel;->getCardBlurredWallpaper()Landroid/graphics/Bitmap;

    move-result-object v0

    iget-object v1, p0, Lginlemon/flower/glass/SLFolderGlassPanel;->surface:Ltq6;

    if-eqz v1, :cond_0

    iget-object v2, p0, Lginlemon/flower/glass/SLFolderGlassPanel;->appliedBmp:Landroid/graphics/Bitmap;

    if-ne v0, v2, :cond_0

    return-void

    :cond_0
    iput-object v0, p0, Lginlemon/flower/glass/SLFolderGlassPanel;->appliedBmp:Landroid/graphics/Bitmap;

    :try_start_0
    invoke-static {v0}, Lginlemon/flower/glass/SLFolderGlassPanel;->createShaderSpec(Landroid/graphics/Bitmap;)Lzs0;

    move-result-object v0

    if-nez v0, :cond_1

    return-void

    :cond_1
    if-nez v1, :cond_2

    new-instance v1, Ltq6;

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-direct {v1, v2, v0}, Ltq6;-><init>(Landroid/content/Context;Lzs0;)V

    iput-object v1, p0, Lginlemon/flower/glass/SLFolderGlassPanel;->surface:Ltq6;

    invoke-virtual {v1, p0}, Ltq6;->a(Landroid/view/View;)V

    return-void

    :cond_2
    invoke-virtual {v1, v0}, Ltq6;->d(Lzs0;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method

.method public static getCardBlurredWallpaper()Landroid/graphics/Bitmap;
    .locals 3

    invoke-static {}, Lginlemon/flower/glass/SLFolderGlassPanel;->resolveRawWallpaper()Landroid/graphics/Bitmap;

    move-result-object v0

    if-nez v0, :cond_0

    const/4 v0, 0x0

    return-object v0

    :cond_0
    sget-object v1, Lginlemon/flower/glass/SLFolderGlassPanel;->cachedRawBmp:Landroid/graphics/Bitmap;

    if-ne v0, v1, :cond_1

    sget-object v1, Lginlemon/flower/glass/SLFolderGlassPanel;->cachedCardBlurBmp:Landroid/graphics/Bitmap;

    if-eqz v1, :cond_1

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v2

    if-nez v2, :cond_1

    return-object v1

    :cond_1
    invoke-static {}, Lginlemon/flower/glass/SLFolderGlassPanel;->getCleanBlurredWallpaper()Landroid/graphics/Bitmap;

    sget-object v1, Lginlemon/flower/glass/SLFolderGlassPanel;->cachedCardBlurBmp:Landroid/graphics/Bitmap;

    if-eqz v1, :cond_2

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v2

    if-nez v2, :cond_2

    return-object v1

    :cond_2
    return-object v0
.end method

.method public static getCleanBlurredWallpaper()Landroid/graphics/Bitmap;
    .locals 3

    invoke-static {}, Lginlemon/flower/glass/SLFolderGlassPanel;->resolveRawWallpaper()Landroid/graphics/Bitmap;

    move-result-object v0

    if-nez v0, :cond_0

    const/4 v0, 0x0

    return-object v0

    :cond_0
    sget-object v1, Lginlemon/flower/glass/SLFolderGlassPanel;->cachedRawBmp:Landroid/graphics/Bitmap;

    if-ne v0, v1, :cond_1

    sget-object v1, Lginlemon/flower/glass/SLFolderGlassPanel;->cachedScreenBlurBmp:Landroid/graphics/Bitmap;

    if-eqz v1, :cond_1

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v2

    if-nez v2, :cond_1

    return-object v1

    :cond_1
    const/16 v1, 0x140

    const/high16 v2, 0x41b00000    # 22.0f

    invoke-static {v0, v1, v2}, Lginlemon/flower/glass/SLFolderGlassPanel;->blurBitmap(Landroid/graphics/Bitmap;IF)Landroid/graphics/Bitmap;

    move-result-object v1

    const/16 v2, 0x190

    const/high16 v0, 0x41600000    # 14.0f

    invoke-static {}, Lginlemon/flower/glass/SLFolderGlassPanel;->resolveRawWallpaper()Landroid/graphics/Bitmap;

    move-result-object v0

    const/high16 p0, 0x41600000    # 14.0f

    invoke-static {v0, v2, p0}, Lginlemon/flower/glass/SLFolderGlassPanel;->blurBitmap(Landroid/graphics/Bitmap;IF)Landroid/graphics/Bitmap;

    move-result-object v2

    sput-object v0, Lginlemon/flower/glass/SLFolderGlassPanel;->cachedRawBmp:Landroid/graphics/Bitmap;

    sput-object v1, Lginlemon/flower/glass/SLFolderGlassPanel;->cachedScreenBlurBmp:Landroid/graphics/Bitmap;

    if-eqz v2, :cond_2

    sput-object v2, Lginlemon/flower/glass/SLFolderGlassPanel;->cachedCardBlurBmp:Landroid/graphics/Bitmap;

    goto :goto_0

    :cond_2
    sput-object v1, Lginlemon/flower/glass/SLFolderGlassPanel;->cachedCardBlurBmp:Landroid/graphics/Bitmap;

    :goto_0
    return-object v1
.end method

.method private static resolveRawWallpaper()Landroid/graphics/Bitmap;
    .locals 5

    sget-object v0, Lginlemon/flower/HomeScreen;->L0:Lr5a;

    if-eqz v0, :cond_2

    iget-object v1, v0, Lr5a;->o:Landroid/graphics/Bitmap;

    if-eqz v1, :cond_0

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v2

    if-nez v2, :cond_0

    return-object v1

    :cond_0
    iget-object v1, v0, Lr5a;->m:Landroid/graphics/Bitmap;

    if-eqz v1, :cond_1

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v2

    if-nez v2, :cond_1

    return-object v1

    :cond_1
    iget-object v0, v0, Lr5a;->l:Landroid/graphics/Bitmap;

    if-eqz v0, :cond_2

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v1

    if-nez v1, :cond_2

    return-object v0

    :cond_2
    sget-object v0, Lginlemon/flower/glass/SLFolderGlassPanel;->cachedRawBmp:Landroid/graphics/Bitmap;

    if-eqz v0, :cond_3

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v1

    if-nez v1, :cond_3

    return-object v0

    :cond_3
    :try_start_0
    invoke-static {}, Lvy1;->w()Lginlemon/flower/App;

    move-result-object v0

    if-eqz v0, :cond_5

    new-instance v1, Ljava/io/File;

    invoke-virtual {v0}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v2

    const-string v3, "currentWallpaper.png"

    invoke-direct {v1, v2, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v2

    if-eqz v2, :cond_4

    new-instance v2, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {v2}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    const/4 v3, 0x4

    iput v3, v2, Landroid/graphics/BitmapFactory$Options;->inSampleSize:I

    invoke-virtual {v1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1, v2}, Landroid/graphics/BitmapFactory;->decodeFile(Ljava/lang/String;Landroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    move-result-object v1

    if-eqz v1, :cond_4

    sput-object v1, Lginlemon/flower/glass/SLFolderGlassPanel;->cachedRawBmp:Landroid/graphics/Bitmap;

    return-object v1

    :cond_4
    invoke-static {v0}, Landroid/app/WallpaperManager;->getInstance(Landroid/content/Context;)Landroid/app/WallpaperManager;

    move-result-object v0

    if-eqz v0, :cond_5

    invoke-virtual {v0}, Landroid/app/WallpaperManager;->getWallpaperInfo()Landroid/app/WallpaperInfo;

    move-result-object v1

    if-nez v1, :cond_5

    invoke-virtual {v0}, Landroid/app/WallpaperManager;->getDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    instance-of v1, v0, Landroid/graphics/drawable/BitmapDrawable;

    if-eqz v1, :cond_5

    check-cast v0, Landroid/graphics/drawable/BitmapDrawable;

    invoke-virtual {v0}, Landroid/graphics/drawable/BitmapDrawable;->getBitmap()Landroid/graphics/Bitmap;

    move-result-object v0

    if-eqz v0, :cond_5

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v1

    if-nez v1, :cond_5

    const/16 v1, 0x190

    const/high16 v2, 0x41600000    # 14.0f

    invoke-static {v0, v1, v2}, Lginlemon/flower/glass/SLFolderGlassPanel;->blurBitmap(Landroid/graphics/Bitmap;IF)Landroid/graphics/Bitmap;

    move-result-object v0

    if-eqz v0, :cond_5

    sput-object v0, Lginlemon/flower/glass/SLFolderGlassPanel;->cachedRawBmp:Landroid/graphics/Bitmap;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object v0

    :catchall_0
    :cond_5
    const/4 v0, 0x0

    return-object v0
.end method

.method private updateGeometry(II)V
    .locals 13

    iget v0, p0, Lginlemon/flower/glass/SLFolderGlassPanel;->lastW:I

    if-ne p1, v0, :cond_0

    iget v0, p0, Lginlemon/flower/glass/SLFolderGlassPanel;->lastH:I

    if-ne p2, v0, :cond_0

    return-void

    :cond_0
    iput p1, p0, Lginlemon/flower/glass/SLFolderGlassPanel;->lastW:I

    iput p2, p0, Lginlemon/flower/glass/SLFolderGlassPanel;->lastH:I

    int-to-float v4, p1

    int-to-float v5, p2

    iget p1, p0, Lginlemon/flower/glass/SLFolderGlassPanel;->density:F

    const/high16 p2, 0x42100000    # 36.0f

    mul-float/2addr p1, p2

    invoke-static {v4, v5}, Ljava/lang/Math;->min(FF)F

    move-result p2

    const/high16 v0, 0x3f000000    # 0.5f

    mul-float/2addr p2, v0

    invoke-static {p1, p2}, Ljava/lang/Math;->min(FF)F

    move-result p1

    iget-object p2, p0, Lginlemon/flower/glass/SLFolderGlassPanel;->cardRect:Landroid/graphics/RectF;

    const/4 v1, 0x0

    invoke-virtual {p2, v1, v1, v4, v5}, Landroid/graphics/RectF;->set(FFFF)V

    iget-object p2, p0, Lginlemon/flower/glass/SLFolderGlassPanel;->cardPath:Landroid/graphics/Path;

    invoke-virtual {p2}, Landroid/graphics/Path;->reset()V

    iget-object p2, p0, Lginlemon/flower/glass/SLFolderGlassPanel;->cardPath:Landroid/graphics/Path;

    iget-object v0, p0, Lginlemon/flower/glass/SLFolderGlassPanel;->cardRect:Landroid/graphics/RectF;

    sget-object v2, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    invoke-virtual {p2, v0, p1, p1, v2}, Landroid/graphics/Path;->addRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Path$Direction;)V

    iget p1, p0, Lginlemon/flower/glass/SLFolderGlassPanel;->density:F

    const p2, 0x3f266666    # 0.65f

    mul-float/2addr p2, p1

    iget-object v0, p0, Lginlemon/flower/glass/SLFolderGlassPanel;->rimRect:Landroid/graphics/RectF;

    sub-float v2, v4, p2

    sub-float v3, v5, p2

    invoke-virtual {v0, p2, p2, v2, v3}, Landroid/graphics/RectF;->set(FFFF)V

    const p2, 0x3fe66666    # 1.8f

    mul-float/2addr p1, p2

    iget-object p2, p0, Lginlemon/flower/glass/SLFolderGlassPanel;->innerRimRect:Landroid/graphics/RectF;

    sub-float v0, v4, p1

    sub-float v2, v5, p1

    invoke-virtual {p2, p1, p1, v0, v2}, Landroid/graphics/RectF;->set(FFFF)V

    new-instance v0, Landroid/graphics/LinearGradient;

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 p1, 0x3

    new-array v6, p1, [I

    fill-array-data v6, :array_0

    new-array v7, p1, [F

    fill-array-data v7, :array_1

    sget-object v8, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    invoke-direct/range {v0 .. v8}, Landroid/graphics/LinearGradient;-><init>(FFFF[I[FLandroid/graphics/Shader$TileMode;)V

    iget-object p2, p0, Lginlemon/flower/glass/SLFolderGlassPanel;->frostPaint:Landroid/graphics/Paint;

    invoke-virtual {p2, v0}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    new-instance v6, Landroid/graphics/LinearGradient;

    const/4 v7, 0x0

    const/4 v8, 0x0

    const v0, 0x3ee66666    # 0.45f

    mul-float v9, v4, v0

    const v0, 0x3f0ccccd    # 0.55f

    mul-float v10, v5, v0

    const v11, 0x1effffff

    const/4 v12, 0x0

    sget-object p2, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    move-object v0, v6

    move v1, v7

    move v2, v8

    move v3, v9

    move v6, v11

    move v7, v12

    move-object v8, p2

    move v9, v4

    move v4, v10

    move v10, v5

    move v5, v6

    move v6, v7

    move-object v7, v8

    invoke-direct/range {v0 .. v7}, Landroid/graphics/LinearGradient;-><init>(FFFFIILandroid/graphics/Shader$TileMode;)V

    iget-object p2, p0, Lginlemon/flower/glass/SLFolderGlassPanel;->sheenPaint:Landroid/graphics/Paint;

    invoke-virtual {p2, v0}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    new-instance v0, Landroid/graphics/LinearGradient;

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 p1, 0x4

    new-array v5, p1, [I

    fill-array-data v5, :array_2

    new-array v6, p1, [F

    fill-array-data v6, :array_3

    sget-object v7, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    move v3, v9

    move v4, v10

    invoke-direct/range {v0 .. v7}, Landroid/graphics/LinearGradient;-><init>(FFFF[I[FLandroid/graphics/Shader$TileMode;)V

    iget-object p1, p0, Lginlemon/flower/glass/SLFolderGlassPanel;->rimPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    return-void

    nop

    :array_0
    .array-data 4
        0x2affffff
        0x14ffffff
        0x1effffff
    .end array-data

    :array_1
    .array-data 4
        0x0
        0x3f0ccccd    # 0.55f
        0x3f800000    # 1.0f
    .end array-data

    :array_2
    .array-data 4
        -0x2e000001
        0x48ffffff
        0x1effffff
        0x6affffff
    .end array-data

    :array_3
    .array-data 4
        0x0
        0x3eb33333    # 0.35f
        0x3f333333    # 0.7f
        0x3f800000    # 1.0f
    .end array-data
.end method


# virtual methods
.method protected onAttachedToWindow()V
    .locals 3

    invoke-super {p0}, Landroid/view/ViewGroup;->onAttachedToWindow()V

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Landroid/view/ViewGroup;->setClipChildren(Z)V

    invoke-virtual {p0, v0}, Landroid/view/ViewGroup;->setClipToPadding(Z)V

    invoke-virtual {p0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    instance-of v2, v1, Landroid/view/ViewGroup;

    if-eqz v2, :cond_0

    check-cast v1, Landroid/view/ViewGroup;

    invoke-virtual {v1, v0}, Landroid/view/ViewGroup;->setClipChildren(Z)V

    invoke-virtual {v1, v0}, Landroid/view/ViewGroup;->setClipToPadding(Z)V

    invoke-virtual {v1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    instance-of v2, v1, Landroid/view/ViewGroup;

    if-eqz v2, :cond_0

    check-cast v1, Landroid/view/ViewGroup;

    invoke-virtual {v1, v0}, Landroid/view/ViewGroup;->setClipChildren(Z)V

    invoke-virtual {v1, v0}, Landroid/view/ViewGroup;->setClipToPadding(Z)V

    new-instance v0, Lginlemon/flower/glass/SLFolderBackdropDrawable;

    invoke-direct {v0}, Lginlemon/flower/glass/SLFolderBackdropDrawable;-><init>()V

    invoke-virtual {v1, v0}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    :cond_0
    :try_start_0
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lfn0;->x(Landroid/content/Context;)Lginlemon/flower/HomeScreen;

    move-result-object v0

    if-eqz v0, :cond_2

    iget-object v0, v0, Lginlemon/flower/HomeScreen;->M:Lf58;

    if-eqz v0, :cond_2

    sget v1, Lginlemon/flower/glass/SLFolderGlassPanel;->activePanels:I

    add-int/lit8 v1, v1, 0x1

    sput v1, Lginlemon/flower/glass/SLFolderGlassPanel;->activePanels:I

    iput-object v0, p0, Lginlemon/flower/glass/SLFolderGlassPanel;->blurredTarget:Landroid/view/View;

    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x1f

    if-lt v1, v2, :cond_2

    iget v1, p0, Lginlemon/flower/glass/SLFolderGlassPanel;->density:F

    const/high16 v2, 0x41900000    # 18.0f

    mul-float/2addr v1, v2

    invoke-static {v1, v1}, Lgt;->B(FF)Landroid/graphics/RenderEffect;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/view/View;->setRenderEffect(Landroid/graphics/RenderEffect;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_2
    invoke-direct {p0}, Lginlemon/flower/glass/SLFolderGlassPanel;->ensureSurface()V

    return-void
.end method

.method protected onDetachedFromWindow()V
    .locals 3

    iget-object v0, p0, Lginlemon/flower/glass/SLFolderGlassPanel;->surface:Ltq6;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ltq6;->b()V

    iput-object v1, p0, Lginlemon/flower/glass/SLFolderGlassPanel;->surface:Ltq6;

    :cond_0
    iput-object v1, p0, Lginlemon/flower/glass/SLFolderGlassPanel;->appliedBmp:Landroid/graphics/Bitmap;

    iget-object v0, p0, Lginlemon/flower/glass/SLFolderGlassPanel;->blurredTarget:Landroid/view/View;

    if-eqz v0, :cond_2

    iput-object v1, p0, Lginlemon/flower/glass/SLFolderGlassPanel;->blurredTarget:Landroid/view/View;

    sget v1, Lginlemon/flower/glass/SLFolderGlassPanel;->activePanels:I

    add-int/lit8 v1, v1, -0x1

    const/4 v2, 0x0

    invoke-static {v2, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    sput v1, Lginlemon/flower/glass/SLFolderGlassPanel;->activePanels:I

    if-nez v1, :cond_2

    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x1f

    if-lt v1, v2, :cond_2

    :try_start_0
    invoke-static {v0}, Lgt;->z(Landroid/view/View;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_2
    invoke-super {p0}, Landroid/view/ViewGroup;->onDetachedFromWindow()V

    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 9

    invoke-super {p0, p1}, Landroidx/constraintlayout/widget/ConstraintLayout;->onDraw(Landroid/graphics/Canvas;)V

    if-nez p1, :cond_0

    return-void

    :cond_0
    invoke-virtual {p0}, Landroid/view/View;->getWidth()I

    move-result v0

    invoke-virtual {p0}, Landroid/view/View;->getHeight()I

    move-result v1

    if-lez v0, :cond_3

    if-gtz v1, :cond_1

    goto/16 :goto_1

    :cond_1
    invoke-direct {p0, v0, v1}, Lginlemon/flower/glass/SLFolderGlassPanel;->updateGeometry(II)V

    int-to-float v5, v0

    int-to-float v6, v1

    iget v0, p0, Lginlemon/flower/glass/SLFolderGlassPanel;->density:F

    const/high16 v1, 0x42100000    # 36.0f

    mul-float/2addr v0, v1

    invoke-static {v5, v6}, Ljava/lang/Math;->min(FF)F

    move-result v1

    const/high16 v2, 0x3f000000    # 0.5f

    mul-float/2addr v1, v2

    invoke-static {v0, v1}, Ljava/lang/Math;->min(FF)F

    move-result v8

    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    move-result v0

    iget-object v1, p0, Lginlemon/flower/glass/SLFolderGlassPanel;->cardPath:Landroid/graphics/Path;

    sget-object v2, Landroid/graphics/Region$Op;->DIFFERENCE:Landroid/graphics/Region$Op;

    invoke-virtual {p1, v1, v2}, Landroid/graphics/Canvas;->clipPath(Landroid/graphics/Path;Landroid/graphics/Region$Op;)Z

    iget v1, p0, Lginlemon/flower/glass/SLFolderGlassPanel;->density:F

    const/high16 v2, 0x41000000    # 8.0f

    mul-float/2addr v1, v2

    const/4 v2, 0x0

    invoke-virtual {p1, v2, v1}, Landroid/graphics/Canvas;->translate(FF)V

    iget-object v1, p0, Lginlemon/flower/glass/SLFolderGlassPanel;->cardPath:Landroid/graphics/Path;

    iget-object v2, p0, Lginlemon/flower/glass/SLFolderGlassPanel;->shadowPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v1, v2}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    invoke-virtual {p1, v0}, Landroid/graphics/Canvas;->restoreToCount(I)V

    invoke-virtual {p1}, Landroid/graphics/Canvas;->isHardwareAccelerated()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-virtual {p0}, Landroid/view/View;->isShown()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-direct {p0}, Lginlemon/flower/glass/SLFolderGlassPanel;->ensureSurface()V

    iget-object v2, p0, Lginlemon/flower/glass/SLFolderGlassPanel;->surface:Ltq6;

    if-eqz v2, :cond_2

    const/4 v4, 0x0

    const/4 v0, 0x0

    move-object v3, p1

    move v7, v8

    move v8, v4

    move v4, v0

    :try_start_0
    invoke-virtual/range {v2 .. v7}, Ltq6;->k(Landroid/graphics/Canvas;FFFFF)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    move v8, v7

    goto :goto_0

    :catchall_0
    move v8, v7

    :cond_2
    iget-object v0, p0, Lginlemon/flower/glass/SLFolderGlassPanel;->cardRect:Landroid/graphics/RectF;

    iget-object v1, p0, Lginlemon/flower/glass/SLFolderGlassPanel;->swFallbackPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v8, v8, v1}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    :goto_0
    iget-object v0, p0, Lginlemon/flower/glass/SLFolderGlassPanel;->cardRect:Landroid/graphics/RectF;

    iget-object v1, p0, Lginlemon/flower/glass/SLFolderGlassPanel;->frostPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v8, v8, v1}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    iget-object v0, p0, Lginlemon/flower/glass/SLFolderGlassPanel;->cardRect:Landroid/graphics/RectF;

    iget-object v1, p0, Lginlemon/flower/glass/SLFolderGlassPanel;->sheenPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v8, v8, v1}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    iget v0, p0, Lginlemon/flower/glass/SLFolderGlassPanel;->density:F

    const v1, 0x3fe66666    # 1.8f

    mul-float/2addr v1, v0

    sub-float v1, v8, v1

    const/4 v2, 0x0

    invoke-static {v2, v1}, Ljava/lang/Math;->max(FF)F

    move-result v1

    iget-object v3, p0, Lginlemon/flower/glass/SLFolderGlassPanel;->innerRimRect:Landroid/graphics/RectF;

    iget-object v4, p0, Lginlemon/flower/glass/SLFolderGlassPanel;->innerRimPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v3, v1, v1, v4}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    const v1, 0x3f266666    # 0.65f

    mul-float/2addr v0, v1

    sub-float/2addr v8, v0

    invoke-static {v2, v8}, Ljava/lang/Math;->max(FF)F

    move-result v0

    iget-object v1, p0, Lginlemon/flower/glass/SLFolderGlassPanel;->rimRect:Landroid/graphics/RectF;

    iget-object v2, p0, Lginlemon/flower/glass/SLFolderGlassPanel;->rimPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v1, v0, v0, v2}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    :cond_3
    :goto_1
    return-void
.end method
