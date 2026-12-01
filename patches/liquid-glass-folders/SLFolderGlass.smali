.class public final LSLFolderGlass;
.super Ljava/lang/Object;


# direct methods
.method public static drawGlassFill(Landroid/graphics/Canvas;I)V
    .locals 10

    if-lez p1, :cond_0

    int-to-float v4, p1

    new-instance v8, Landroid/graphics/Paint;

    const/4 v0, 0x1

    invoke-direct {v8, v0}, Landroid/graphics/Paint;-><init>(I)V

    const/4 v0, 0x3

    new-array v5, v0, [I

    fill-array-data v5, :array_0

    new-array v6, v0, [F

    fill-array-data v6, :array_1

    new-instance v0, Landroid/graphics/LinearGradient;

    const/4 v1, 0x0

    const/4 v2, 0x0

    sget-object v7, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    move v3, v4

    invoke-direct/range {v0 .. v7}, Landroid/graphics/LinearGradient;-><init>(FFFF[I[FLandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v8, v0}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    const/4 v1, 0x0

    const/4 v2, 0x0

    move-object v0, p0

    move v3, v4

    move-object v5, v8

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    :cond_0
    return-void

    nop

    :array_0
    .array-data 4
        0x5cffffff
        0x38d8e0f0
        0x48ffffff
    .end array-data

    :array_1
    .array-data 4
        0x0
        0x3f000000    # 0.5f
        0x3f800000    # 1.0f
    .end array-data
.end method

.method public static drawGlassRim(Landroid/graphics/Canvas;Landroid/graphics/Path;I)V
    .locals 11

    if-lez p2, :cond_0

    int-to-float v4, p2

    const/high16 v0, 0x3f000000    # 0.5f

    mul-float v9, v4, v0

    invoke-virtual {p0}, Landroid/graphics/Canvas;->save()I

    move-result v10

    invoke-virtual {p0, p1}, Landroid/graphics/Canvas;->clipPath(Landroid/graphics/Path;)Z

    new-instance v8, Landroid/graphics/Paint;

    const/4 v0, 0x1

    invoke-direct {v8, v0}, Landroid/graphics/Paint;-><init>(I)V

    sget-object v0, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v8, v0}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    const v0, 0x3d851eb8    # 0.065f

    mul-float/2addr v0, v4

    invoke-virtual {v8, v0}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    const/4 v0, 0x4

    new-array v5, v0, [I

    fill-array-data v5, :array_0

    new-array v6, v0, [F

    fill-array-data v6, :array_1

    new-instance v0, Landroid/graphics/LinearGradient;

    const/4 v1, 0x0

    const/4 v2, 0x0

    sget-object v7, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    move v3, v4

    invoke-direct/range {v0 .. v7}, Landroid/graphics/LinearGradient;-><init>(FFFF[I[FLandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v8, v0}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    invoke-virtual {p0, p1, v8}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    const v0, 0x3d03126f    # 0.032f

    mul-float/2addr v0, v4

    invoke-virtual {v8, v0}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    const/4 v0, 0x6

    new-array v1, v0, [I

    fill-array-data v1, :array_2

    new-array v2, v0, [F

    fill-array-data v2, :array_3

    new-instance v0, Landroid/graphics/SweepGradient;

    invoke-direct {v0, v9, v9, v1, v2}, Landroid/graphics/SweepGradient;-><init>(FF[I[F)V

    invoke-virtual {v8, v0}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    invoke-virtual {p0, p1, v8}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    invoke-virtual {p0, v10}, Landroid/graphics/Canvas;->restoreToCount(I)V

    :cond_0
    return-void

    nop

    :array_0
    .array-data 4
        0x58ffffff
        0x10ffffff
        0x10ffffff
        0x44ffffff
    .end array-data

    :array_1
    .array-data 4
        0x0
        0x3eb33333    # 0.35f
        0x3f266666    # 0.65f
        0x3f800000    # 1.0f
    .end array-data

    :array_2
    .array-data 4
        0x55ffffff
        -0x27000001
        0x28ffffff
        -0xd000001
        0x30ffffff
        0x55ffffff
    .end array-data

    :array_3
    .array-data 4
        0x0
        0x3e000000    # 0.125f
        0x3ec00000    # 0.375f
        0x3f200000    # 0.625f
        0x3f600000    # 0.875f
        0x3f800000    # 1.0f
    .end array-data
.end method
