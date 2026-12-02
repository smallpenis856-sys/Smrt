.class public final Lginlemon/flower/glass/SLFolderGlassPanel;
.super Landroidx/constraintlayout/widget/ConstraintLayout;

.field private surface:Ltq6;
.field private rim:Landroid/graphics/Paint;

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 2
    invoke-direct {p0, p1, p2}, Landroidx/constraintlayout/widget/ConstraintLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    const/4 v0, 0x0
    invoke-virtual {p0, v0}, Landroid/view/View;->setWillNotDraw(Z)V
    new-instance v0, Landroid/graphics/Paint;
    const/4 v1, 0x1
    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V
    const v1, 0x4dffffff
    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V
    sget-object v1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;
    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object p1
    invoke-virtual {p1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;
    move-result-object p1
    iget p1, p1, Landroid/util/DisplayMetrics;->density:F
    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setStrokeWidth(F)V
    iput-object v0, p0, Lginlemon/flower/glass/SLFolderGlassPanel;->rim:Landroid/graphics/Paint;
    return-void
.end method

.method protected onAttachedToWindow()V
    .locals 3
    invoke-super {p0}, Landroid/view/ViewGroup;->onAttachedToWindow()V
    sget-object v0, Lginlemon/flower/HomeScreen;->L0:Lr5a;
    if-eqz v0, :done
    :try_start_attach
    invoke-virtual {v0}, Lp7b;->l()Lws0;
    move-result-object v0
    new-instance v1, Lzs0;
    invoke-direct {v1, v0}, Lzs0;-><init>(Lws0;)V
    new-instance v0, Ltq6;
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;
    move-result-object v2
    invoke-direct {v0, v2, v1}, Ltq6;-><init>(Landroid/content/Context;Lzs0;)V
    iput-object v0, p0, Lginlemon/flower/glass/SLFolderGlassPanel;->surface:Ltq6;
    invoke-virtual {v0, p0}, Ltq6;->a(Landroid/view/View;)V
    :try_end_attach
    .catchall {:try_start_attach .. :try_end_attach} :done
    :done
    return-void
.end method

.method protected onDetachedFromWindow()V
    .locals 1
    iget-object v0, p0, Lginlemon/flower/glass/SLFolderGlassPanel;->surface:Ltq6;
    if-eqz v0, :done
    invoke-virtual {v0}, Ltq6;->b()V
    const/4 v0, 0x0
    iput-object v0, p0, Lginlemon/flower/glass/SLFolderGlassPanel;->surface:Ltq6;
    :done
    invoke-super {p0}, Landroid/view/ViewGroup;->onDetachedFromWindow()V
    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 9
    invoke-super {p0, p1}, Landroidx/constraintlayout/widget/ConstraintLayout;->onDraw(Landroid/graphics/Canvas;)V
    iget-object v0, p0, Lginlemon/flower/glass/SLFolderGlassPanel;->surface:Ltq6;
    if-eqz v0, :done
    invoke-virtual {p1}, Landroid/graphics/Canvas;->isHardwareAccelerated()Z
    move-result v1
    if-eqz v1, :done
    move-object v1, p1
    const/4 v2, 0x0
    const/4 v3, 0x0
    invoke-virtual {p0}, Landroid/view/View;->getWidth()I
    move-result v4
    int-to-float v4, v4
    invoke-virtual {p0}, Landroid/view/View;->getHeight()I
    move-result v5
    int-to-float v5, v5
    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;
    move-result-object v6
    invoke-virtual {v6}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;
    move-result-object v6
    iget v6, v6, Landroid/util/DisplayMetrics;->density:F
    const/high16 v7, 0x41c00000    # 24.0f
    mul-float/2addr v6, v7
    invoke-virtual/range {v0 .. v6}, Ltq6;->k(Landroid/graphics/Canvas;FFFFF)V
    iget-object v8, p0, Lginlemon/flower/glass/SLFolderGlassPanel;->rim:Landroid/graphics/Paint;
    const/high16 v7, 0x3f000000    # 0.5f
    add-float/2addr v2, v7
    add-float/2addr v3, v7
    sub-float/2addr v4, v7
    sub-float/2addr v5, v7
    move v7, v6
    invoke-virtual/range {v1 .. v8}, Landroid/graphics/Canvas;->drawRoundRect(FFFFFFLandroid/graphics/Paint;)V
    :done
    return-void
.end method
