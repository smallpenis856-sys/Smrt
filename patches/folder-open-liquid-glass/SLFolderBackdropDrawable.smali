.class public final Lginlemon/flower/glass/SLFolderBackdropDrawable;
.super Landroid/graphics/drawable/Drawable;


# instance fields
.field private alphaVal:I

.field private appliedBmp:Landroid/graphics/Bitmap;

.field private final bmpPaint:Landroid/graphics/Paint;

.field private final drawMatrix:Landroid/graphics/Matrix;

.field private lastH:I

.field private lastW:I

.field private final scrimPaint:Landroid/graphics/Paint;


# direct methods
.method public constructor <init>()V
    .locals 3

    invoke-direct {p0}, Landroid/graphics/drawable/Drawable;-><init>()V

    const/16 v0, 0xff

    iput v0, p0, Lginlemon/flower/glass/SLFolderBackdropDrawable;->alphaVal:I

    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x3

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setDither(Z)V

    iput-object v0, p0, Lginlemon/flower/glass/SLFolderBackdropDrawable;->bmpPaint:Landroid/graphics/Paint;

    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    sget-object v2, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    const/high16 v2, 0x26000000

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setColor(I)V

    iput-object v0, p0, Lginlemon/flower/glass/SLFolderBackdropDrawable;->scrimPaint:Landroid/graphics/Paint;

    new-instance v0, Landroid/graphics/Matrix;

    invoke-direct {v0}, Landroid/graphics/Matrix;-><init>()V

    iput-object v0, p0, Lginlemon/flower/glass/SLFolderBackdropDrawable;->drawMatrix:Landroid/graphics/Matrix;

    return-void
.end method


# virtual methods
.method public draw(Landroid/graphics/Canvas;)V
    .locals 9

    if-nez p1, :cond_0

    return-void

    :cond_0
    invoke-virtual {p0}, Landroid/graphics/drawable/Drawable;->getBounds()Landroid/graphics/Rect;

    move-result-object v0

    invoke-virtual {v0}, Landroid/graphics/Rect;->width()I

    move-result v1

    invoke-virtual {v0}, Landroid/graphics/Rect;->height()I

    move-result v2

    if-lez v1, :cond_6

    if-gtz v2, :cond_1

    goto/16 :goto_2

    :cond_1
    invoke-static {}, Lginlemon/flower/glass/SLFolderGlassPanel;->getCleanBlurredWallpaper()Landroid/graphics/Bitmap;

    move-result-object v3

    if-eqz v3, :cond_5

    invoke-virtual {v3}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v4

    if-nez v4, :cond_5

    iget-object v4, p0, Lginlemon/flower/glass/SLFolderBackdropDrawable;->appliedBmp:Landroid/graphics/Bitmap;

    if-ne v3, v4, :cond_2

    iget v4, p0, Lginlemon/flower/glass/SLFolderBackdropDrawable;->lastW:I

    if-ne v1, v4, :cond_2

    iget v4, p0, Lginlemon/flower/glass/SLFolderBackdropDrawable;->lastH:I

    if-eq v2, v4, :cond_4

    :cond_2
    iput-object v3, p0, Lginlemon/flower/glass/SLFolderBackdropDrawable;->appliedBmp:Landroid/graphics/Bitmap;

    iput v1, p0, Lginlemon/flower/glass/SLFolderBackdropDrawable;->lastW:I

    iput v2, p0, Lginlemon/flower/glass/SLFolderBackdropDrawable;->lastH:I

    invoke-virtual {v3}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v4

    invoke-virtual {v3}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v5

    if-lez v4, :cond_4

    if-lez v5, :cond_4

    if-lt v2, v1, :cond_3

    invoke-static {v1, v2}, Ljava/lang/Math;->max(II)I

    move-result v6

    int-to-float v6, v6

    int-to-float v7, v2

    int-to-float v8, v4

    int-to-float v5, v5

    div-float/2addr v8, v5

    mul-float/2addr v8, v7

    goto :goto_0

    :cond_3
    invoke-static {v1, v2}, Ljava/lang/Math;->max(II)I

    move-result v6

    int-to-float v8, v6

    int-to-float v5, v5

    int-to-float v6, v4

    div-float/2addr v5, v6

    mul-float v6, v5, v8

    :goto_0
    int-to-float v4, v4

    div-float v4, v8, v4

    invoke-virtual {v3}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v5

    int-to-float v5, v5

    div-float v5, v6, v5

    int-to-float v1, v1

    sub-float/2addr v1, v8

    const/high16 v7, 0x3f000000    # 0.5f

    mul-float/2addr v1, v7

    iget v8, v0, Landroid/graphics/Rect;->left:I

    int-to-float v8, v8

    add-float/2addr v1, v8

    int-to-float v2, v2

    sub-float/2addr v2, v6

    mul-float/2addr v2, v7

    iget v6, v0, Landroid/graphics/Rect;->top:I

    int-to-float v6, v6

    add-float/2addr v2, v6

    iget-object v6, p0, Lginlemon/flower/glass/SLFolderBackdropDrawable;->drawMatrix:Landroid/graphics/Matrix;

    invoke-virtual {v6, v4, v5}, Landroid/graphics/Matrix;->setScale(FF)V

    iget-object v4, p0, Lginlemon/flower/glass/SLFolderBackdropDrawable;->drawMatrix:Landroid/graphics/Matrix;

    invoke-virtual {v4, v1, v2}, Landroid/graphics/Matrix;->postTranslate(FF)Z

    :cond_4
    iget-object v1, p0, Lginlemon/flower/glass/SLFolderBackdropDrawable;->bmpPaint:Landroid/graphics/Paint;

    iget v2, p0, Lginlemon/flower/glass/SLFolderBackdropDrawable;->alphaVal:I

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setAlpha(I)V

    iget-object v1, p0, Lginlemon/flower/glass/SLFolderBackdropDrawable;->drawMatrix:Landroid/graphics/Matrix;

    iget-object v2, p0, Lginlemon/flower/glass/SLFolderBackdropDrawable;->bmpPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v3, v1, v2}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Matrix;Landroid/graphics/Paint;)V

    iget v1, p0, Lginlemon/flower/glass/SLFolderBackdropDrawable;->alphaVal:I

    mul-int/lit8 v1, v1, 0x22

    div-int/lit16 v1, v1, 0xff

    shl-int/lit8 v1, v1, 0x18

    iget-object v2, p0, Lginlemon/flower/glass/SLFolderBackdropDrawable;->scrimPaint:Landroid/graphics/Paint;

    invoke-virtual {v2, v1}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v1, p0, Lginlemon/flower/glass/SLFolderBackdropDrawable;->scrimPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/Rect;Landroid/graphics/Paint;)V

    return-void

    :cond_5
    iget v1, p0, Lginlemon/flower/glass/SLFolderBackdropDrawable;->alphaVal:I

    mul-int/lit16 v1, v1, 0x66

    div-int/lit16 v1, v1, 0xff

    shl-int/lit8 v1, v1, 0x18

    const v2, 0x1e2430

    or-int/2addr v1, v2

    iget-object v2, p0, Lginlemon/flower/glass/SLFolderBackdropDrawable;->scrimPaint:Landroid/graphics/Paint;

    invoke-virtual {v2, v1}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v1, p0, Lginlemon/flower/glass/SLFolderBackdropDrawable;->scrimPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/Rect;Landroid/graphics/Paint;)V

    :cond_6
    :goto_2
    return-void
.end method

.method public getOpacity()I
    .locals 1

    const/4 v0, -0x3

    return v0
.end method

.method public setAlpha(I)V
    .locals 1

    iget v0, p0, Lginlemon/flower/glass/SLFolderBackdropDrawable;->alphaVal:I

    if-eq v0, p1, :cond_0

    iput p1, p0, Lginlemon/flower/glass/SLFolderBackdropDrawable;->alphaVal:I

    invoke-virtual {p0}, Landroid/graphics/drawable/Drawable;->invalidateSelf()V

    :cond_0
    return-void
.end method

.method public setColorFilter(Landroid/graphics/ColorFilter;)V
    .locals 1

    iget-object v0, p0, Lginlemon/flower/glass/SLFolderBackdropDrawable;->bmpPaint:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    return-void
.end method
