.class public final LSLChecklistView$TickView;
.super Landroid/view/View;

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field private final owner:LSLChecklistView;
.field private final index:I
.field private checked:Z
.field private stroke:Landroid/graphics/Paint;
.field private checkPaint:Landroid/graphics/Paint;


# direct methods
.method public constructor <init>(LSLChecklistView;I)V
    .locals 4
    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;
    move-result-object v0
    invoke-super {p0, v0}, Landroid/view/View;-><init>(Landroid/content/Context;)V
    iput-object p1, p0, LSLChecklistView$TickView;->owner:LSLChecklistView;
    iput p2, p0, LSLChecklistView$TickView;->index:I
    new-instance v0, Landroid/graphics/Paint;
    const/4 v1, 0x2
    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V
    sget-object v1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;
    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V
    sget-object v1, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;
    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V
    const/4 v1, -0x1
    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V
    invoke-virtual {p0}, LSLChecklistView$TickView;->getResources()Landroid/content/res/Resources;
    move-result-object v1
    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;
    move-result-object v1
    iget v1, v1, Landroid/util/DisplayMetrics;->density:F
    const v2, 0x3fcccccd
    mul-float/2addr v1, v2
    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V
    iput-object v0, p0, LSLChecklistView$TickView;->stroke:Landroid/graphics/Paint;
    new-instance v0, Landroid/graphics/Paint;
    const/4 v1, 0x2
    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V
    sget-object v1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;
    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V
    sget-object v1, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;
    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V
    sget-object v1, Landroid/graphics/Paint$Join;->ROUND:Landroid/graphics/Paint$Join;
    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeJoin(Landroid/graphics/Paint$Join;)V
    const/4 v1, -0x1
    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V
    invoke-virtual {p0}, LSLChecklistView$TickView;->getResources()Landroid/content/res/Resources;
    move-result-object v1
    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;
    move-result-object v1
    iget v1, v1, Landroid/util/DisplayMetrics;->density:F
    const v2, 0x4019999a
    mul-float/2addr v1, v2
    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V
    iput-object v0, p0, LSLChecklistView$TickView;->checkPaint:Landroid/graphics/Paint;
    invoke-virtual {p0, p0}, LSLChecklistView$TickView;->setOnClickListener(Landroid/view/View$OnClickListener;)V
    return-void
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 7
    invoke-super {p0, p1}, Landroid/view/View;->onDraw(Landroid/graphics/Canvas;)V
    invoke-virtual {p0}, LSLChecklistView$TickView;->getWidth()I
    move-result v0
    int-to-float v0, v0
    invoke-virtual {p0}, LSLChecklistView$TickView;->getHeight()I
    move-result v1
    int-to-float v1, v1
    const/high16 v2, 0x40000000
    div-float v3, v0, v2
    div-float v4, v1, v2
    iget-object v2, p0, LSLChecklistView$TickView;->stroke:Landroid/graphics/Paint;
    invoke-virtual {v2}, Landroid/graphics/Paint;->getStrokeWidth()F
    move-result v2
    invoke-static {v0, v1}, Ljava/lang/Math;->min(FF)F
    move-result v5
    const/high16 v6, 0x40000000
    div-float/2addr v5, v6
    sub-float/2addr v5, v2
    const/4 v6, 0x0
    invoke-static {v5, v6}, Ljava/lang/Math;->max(FF)F
    move-result v5
    iget-object v2, p0, LSLChecklistView$TickView;->stroke:Landroid/graphics/Paint;
    invoke-virtual {p1, v3, v4, v5, v2}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V
    iget-boolean v2, p0, LSLChecklistView$TickView;->checked:Z
    if-eqz v2, :end
    new-instance v2, Landroid/graphics/Path;
    invoke-direct {v2}, Landroid/graphics/Path;-><init>()V
    const v5, 0x3e99999a
    mul-float v5, v0, v5
    const v6, 0x3f07ae14
    mul-float v6, v1, v6
    invoke-virtual {v2, v5, v6}, Landroid/graphics/Path;->moveTo(FF)V
    const v5, 0x3de147ae
    mul-float v5, v0, v5
    const v6, 0x3f2b851f
    mul-float v6, v1, v6
    invoke-virtual {v2, v5, v6}, Landroid/graphics/Path;->lineTo(FF)V
    const v5, 0x3f3851ec
    mul-float v5, v0, v5
    const v6, 0x3eb851ec
    mul-float v6, v1, v6
    invoke-virtual {v2, v5, v6}, Landroid/graphics/Path;->lineTo(FF)V
    iget-object v0, p0, LSLChecklistView$TickView;->checkPaint:Landroid/graphics/Paint;
    invoke-virtual {p1, v2, v0}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V
    :end
    return-void
.end method

.method public onClick(Landroid/view/View;)V
    .locals 2
    iget-boolean v0, p0, LSLChecklistView$TickView;->checked:Z
    if-nez v0, :ret
    const/4 v0, 0x1
    iput-boolean v0, p0, LSLChecklistView$TickView;->checked:Z
    invoke-virtual {p0}, LSLChecklistView$TickView;->invalidate()V
    iget-object v0, p0, LSLChecklistView$TickView;->owner:LSLChecklistView;
    iget v1, p0, LSLChecklistView$TickView;->index:I
    invoke-virtual {v0, p0, v1}, LSLChecklistView;->tickClick(LSLChecklistView$TickView;I)V
    :ret
    return-void
.end method
