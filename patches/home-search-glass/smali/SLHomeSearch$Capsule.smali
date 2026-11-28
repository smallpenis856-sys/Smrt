.class final LSLHomeSearch$Capsule;
.super Landroid/widget/FrameLayout;
.source "SLHomeSearch.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = LSLHomeSearch;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Capsule"
.end annotation


# instance fields
.field private final glass:Landroid/view/View;

.field private final row:Landroid/view/View;


# direct methods
.method constructor <init>(Landroid/content/Context;Landroid/view/View;Landroid/view/View;)V
    .locals 0

    .prologue
    .line 80
    invoke-direct {p0, p1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    iput-object p2, p0, LSLHomeSearch$Capsule;->glass:Landroid/view/View;

    iput-object p3, p0, LSLHomeSearch$Capsule;->row:Landroid/view/View;

    return-void
.end method


# virtual methods
.method protected onMeasure(II)V
    .locals 5

    .prologue
    const/high16 v4, 0x40000000    # 2.0f

    const/4 v3, 0x0

    const/4 v2, -0x2

    .line 82
    iget-object v0, p0, LSLHomeSearch$Capsule;->row:Landroid/view/View;

    invoke-static {p1, v3, v2}, LSLHomeSearch$Capsule;->getChildMeasureSpec(III)I

    move-result v1

    .line 83
    invoke-static {p2, v3, v2}, LSLHomeSearch$Capsule;->getChildMeasureSpec(III)I

    move-result v2

    .line 82
    invoke-virtual {v0, v1, v2}, Landroid/view/View;->measure(II)V

    .line 84
    iget-object v0, p0, LSLHomeSearch$Capsule;->row:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getMeasuredWidth()I

    move-result v0

    invoke-static {v0, p1}, LSLHomeSearch$Capsule;->resolveSize(II)I

    move-result v0

    .line 85
    iget-object v1, p0, LSLHomeSearch$Capsule;->row:Landroid/view/View;

    invoke-virtual {v1}, Landroid/view/View;->getMeasuredHeight()I

    move-result v1

    invoke-static {v1, p2}, LSLHomeSearch$Capsule;->resolveSize(II)I

    move-result v1

    .line 86
    iget-object v2, p0, LSLHomeSearch$Capsule;->glass:Landroid/view/View;

    invoke-static {v0, v4}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v3

    .line 87
    invoke-static {v1, v4}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v4

    .line 86
    invoke-virtual {v2, v3, v4}, Landroid/view/View;->measure(II)V

    .line 88
    invoke-virtual {p0, v0, v1}, LSLHomeSearch$Capsule;->setMeasuredDimension(II)V

    .line 89
    return-void
.end method
