.class public final Lginlemon/flower/glass/SLDockSearchPill;
.super Landroid/widget/FrameLayout;

.field private dockSurface:Lq33;

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 0
    invoke-direct {p0, p1, p2}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    return-void
.end method

.method protected onFinishInflate()V
    .locals 5
    invoke-super {p0}, Landroid/widget/FrameLayout;->onFinishInflate()V
    const/4 v0, 0x0
    invoke-virtual {p0, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;
    move-result-object v1
    new-instance v2, Lginlemon/flower/glass/SLDrawerSearchClick;
    invoke-direct {v2}, Lginlemon/flower/glass/SLDrawerSearchClick;-><init>()V
    invoke-virtual {v1, v2}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    # Use the dock's real background view, not a simulated gradient.
    new-instance v1, Lq33;
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;
    move-result-object v2
    sget-object v3, Lginlemon/flower/HomeScreen;->L0:Lr5a;
    invoke-direct {v1, v2, v3}, Lq33;-><init>(Landroid/content/Context;Lp7b;)V
    iput-object v1, p0, Lginlemon/flower/glass/SLDockSearchPill;->dockSurface:Lq33;
    invoke-virtual {v1, v0}, Landroid/view/View;->setVisibility(I)V
    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;
    const/4 v3, -0x1
    invoke-direct {v2, v3, v3}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V
    invoke-virtual {p0, v1, v0, v2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V
    return-void
.end method

.method protected onSizeChanged(IIII)V
    .locals 3
    invoke-super {p0, p1, p2, p3, p4}, Landroid/widget/FrameLayout;->onSizeChanged(IIII)V
    iget-object v0, p0, Lginlemon/flower/glass/SLDockSearchPill;->dockSurface:Lq33;
    if-eqz v0, :done
    int-to-float v1, p2
    const/high16 v2, 0x40000000    # 2.0f
    div-float/2addr v1, v2
    iput v1, v0, Lq33;->D:F
    invoke-virtual {v0}, Landroid/view/View;->invalidate()V
    :done
    return-void
.end method

.method public b(Lp7b;)V
    .locals 1
    iget-object v0, p0, Lginlemon/flower/glass/SLDockSearchPill;->dockSurface:Lq33;
    if-eqz v0, :done
    invoke-virtual {v0, p1}, Lq33;->b(Lp7b;)V
    :done
    return-void
.end method
