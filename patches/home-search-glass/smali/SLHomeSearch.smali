.class public final LSLHomeSearch;
.super Landroid/widget/FrameLayout;
.source "SLHomeSearch.java"

# interfaces
.implements Landroid/view/View$OnLayoutChangeListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        LSLHomeSearch$Capsule;
    }
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String; = "sl_home_search_pill_v1"


# instance fields
.field private final dock:Landroid/view/View;

.field private editMode:Z

.field private final editOverlay:Landroid/view/View;

.field private final indicator:Landroid/view/View;

.field private final root:Landroid/widget/FrameLayout;


# direct methods
.method private constructor <init>(Landroid/widget/FrameLayout;Landroid/view/View;Landroid/view/View;Landroid/view/View;)V
    .locals 8

    .prologue
    .line 36
    invoke-virtual {p1}, Landroid/widget/FrameLayout;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-direct {p0, v0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, LSLHomeSearch;->root:Landroid/widget/FrameLayout;

    iput-object p2, p0, LSLHomeSearch;->dock:Landroid/view/View;

    iput-object p3, p0, LSLHomeSearch;->indicator:Landroid/view/View;

    iput-object p4, p0, LSLHomeSearch;->editOverlay:Landroid/view/View;

    .line 37
    const-string v0, "sl_home_search_pill_v1"

    invoke-virtual {p0, v0}, LSLHomeSearch;->setTag(Ljava/lang/Object;)V

    const/high16 v0, 0x42c00000    # 96.0f

    invoke-direct {p0, v0}, LSLHomeSearch;->dp(F)I

    move-result v0

    invoke-virtual {p0, v0}, LSLHomeSearch;->setMinimumWidth(I)V

    const/high16 v0, 0x42400000    # 48.0f

    invoke-direct {p0, v0}, LSLHomeSearch;->dp(F)I

    move-result v0

    invoke-virtual {p0, v0}, LSLHomeSearch;->setMinimumHeight(I)V

    .line 38
    const/4 v0, 0x1

    invoke-virtual {p0, v0}, LSLHomeSearch;->setClickable(Z)V

    const/4 v0, 0x1

    invoke-virtual {p0, v0}, LSLHomeSearch;->setFocusable(Z)V

    .line 39
    invoke-virtual {p0}, LSLHomeSearch;->getContext()Landroid/content/Context;

    move-result-object v0

    const v1, 0x7f1306ba

    invoke-virtual {v0, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    .line 40
    invoke-virtual {p0, v0}, LSLHomeSearch;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 43
    invoke-virtual {p0}, LSLHomeSearch;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v0

    const v1, 0x7f0d001d

    const/4 v2, 0x0

    invoke-virtual {v0, v1, p1, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    .line 44
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    .line 45
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/LinearLayout;

    .line 46
    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    .line 47
    const/4 v2, 0x2

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->removeViewAt(I)V

    .line 48
    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/ImageView;

    .line 49
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v5, 0x41500000    # 13.0f

    invoke-direct {p0, v5}, LSLHomeSearch;->dp(F)I

    move-result v5

    const/high16 v6, 0x41500000    # 13.0f

    invoke-direct {p0, v6}, LSLHomeSearch;->dp(F)I

    move-result v6

    invoke-direct {v4, v5, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 50
    invoke-virtual {v2, v4}, Landroid/widget/ImageView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 51
    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/TextView;

    .line 52
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v5, -0x2

    const/4 v6, -0x2

    invoke-direct {v4, v5, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 53
    const/high16 v5, 0x40800000    # 4.0f

    invoke-direct {p0, v5}, LSLHomeSearch;->dp(F)I

    move-result v5

    invoke-virtual {v4, v5}, Landroid/widget/LinearLayout$LayoutParams;->setMarginStart(I)V

    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 54
    const/high16 v4, 0x41400000    # 12.0f

    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setTextSize(F)V

    const/4 v4, 0x1

    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setSingleLine(Z)V

    const/4 v4, 0x0

    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setIncludeFontPadding(Z)V

    .line 55
    const/16 v2, 0x11

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    const/high16 v2, 0x41200000    # 10.0f

    invoke-direct {p0, v2}, LSLHomeSearch;->dp(F)I

    move-result v2

    const/high16 v4, 0x40800000    # 4.0f

    invoke-direct {p0, v4}, LSLHomeSearch;->dp(F)I

    move-result v4

    const/high16 v5, 0x41200000    # 10.0f

    invoke-direct {p0, v5}, LSLHomeSearch;->dp(F)I

    move-result v5

    const/high16 v6, 0x40800000    # 4.0f

    invoke-direct {p0, v6}, LSLHomeSearch;->dp(F)I

    move-result v6

    invoke-virtual {v1, v2, v4, v5, v6}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    const/high16 v2, 0x41e00000    # 28.0f

    invoke-direct {p0, v2}, LSLHomeSearch;->dp(F)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setMinimumHeight(I)V

    .line 56
    const/4 v2, 0x4

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setImportantForAccessibility(I)V

    .line 57
    const/4 v2, 0x4

    invoke-virtual {v0, v2}, Landroid/view/ViewGroup;->setImportantForAccessibility(I)V

    .line 58
    new-instance v2, LSLHomeSearch$Capsule;

    invoke-virtual {p0}, LSLHomeSearch;->getContext()Landroid/content/Context;

    move-result-object v4

    invoke-direct {v2, v4, v0, v1}, LSLHomeSearch$Capsule;-><init>(Landroid/content/Context;Landroid/view/View;Landroid/view/View;)V

    .line 59
    new-instance v4, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v5, -0x1

    const/4 v6, -0x1

    const/16 v7, 0x11

    invoke-direct {v4, v5, v6, v7}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    invoke-virtual {v2, v0, v4}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 60
    new-instance v0, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v4, -0x2

    const/4 v5, -0x2

    const/16 v6, 0x11

    invoke-direct {v0, v4, v5, v6}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    invoke-virtual {v2, v1, v0}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 61
    new-instance v0, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v4, -0x2

    const/4 v5, -0x2

    const/16 v6, 0x11

    invoke-direct {v0, v4, v5, v6}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    invoke-virtual {p0, v2, v0}, LSLHomeSearch;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 62
    new-instance v0, LSLHomeSearch$1;

    invoke-direct {v0, p0}, LSLHomeSearch$1;-><init>(LSLHomeSearch;)V

    .line 70
    invoke-virtual {p0, v0}, LSLHomeSearch;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 71
    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 72
    invoke-virtual {v3, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 73
    const/4 v0, 0x4

    invoke-virtual {p0, v0}, LSLHomeSearch;->setVisibility(I)V

    .line 74
    return-void
.end method

.method static synthetic access$000(LSLHomeSearch;)Z
    .locals 1

    .prologue
    .line 14
    iget-boolean v0, p0, LSLHomeSearch;->editMode:Z

    return v0
.end method

.method static synthetic access$100(LSLHomeSearch;)V
    .locals 0

    .prologue
    .line 14
    invoke-direct {p0}, LSLHomeSearch;->position()V

    return-void
.end method

.method private dp(F)I
    .locals 1

    .prologue
    .line 91
    invoke-virtual {p0}, LSLHomeSearch;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr v0, p1

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    return v0
.end method

.method public static editVisibility(Landroid/view/View;I)V
    .locals 2

    .prologue
    .line 27
    invoke-virtual {p0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    instance-of v0, v0, Landroid/view/ViewGroup;

    if-nez v0, :cond_1

    .line 34
    :cond_0
    :goto_0
    return-void

    .line 28
    :cond_1
    invoke-virtual {p0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    const-string v1, "sl_home_search_pill_v1"

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object v0

    .line 29
    instance-of v1, v0, LSLHomeSearch;

    if-eqz v1, :cond_0

    .line 30
    check-cast v0, LSLHomeSearch;

    .line 31
    if-nez p1, :cond_2

    const/4 v1, 0x1

    :goto_1
    iput-boolean v1, v0, LSLHomeSearch;->editMode:Z

    .line 32
    invoke-direct {v0}, LSLHomeSearch;->position()V

    goto :goto_0

    .line 31
    :cond_2
    const/4 v1, 0x0

    goto :goto_1
.end method

.method public static install(Landroid/widget/FrameLayout;Landroid/view/View;Landroid/view/View;Landroid/view/View;)V
    .locals 4

    .prologue
    const/4 v3, -0x2

    .line 21
    const-string v0, "sl_home_search_pill_v1"

    invoke-virtual {p0, v0}, Landroid/widget/FrameLayout;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 25
    :goto_0
    return-void

    .line 22
    :cond_0
    new-instance v0, LSLHomeSearch;

    invoke-direct {v0, p0, p1, p2, p3}, LSLHomeSearch;-><init>(Landroid/widget/FrameLayout;Landroid/view/View;Landroid/view/View;Landroid/view/View;)V

    .line 23
    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;

    const/16 v2, 0x31

    invoke-direct {v1, v3, v3, v2}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    .line 24
    invoke-virtual {p0, v0, v1}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    goto :goto_0
.end method

.method private position()V
    .locals 7

    .prologue
    const/4 v6, 0x4

    .line 105
    invoke-virtual {p0}, LSLHomeSearch;->isAttachedToWindow()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-boolean v0, p0, LSLHomeSearch;->editMode:Z

    if-nez v0, :cond_0

    iget-object v0, p0, LSLHomeSearch;->dock:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getVisibility()I

    move-result v0

    if-eqz v0, :cond_1

    :cond_0
    invoke-virtual {p0, v6}, LSLHomeSearch;->setVisibility(I)V

    .line 112
    :goto_0
    return-void

    .line 106
    :cond_1
    const/high16 v0, 0x42600000    # 56.0f

    invoke-direct {p0, v0}, LSLHomeSearch;->dp(F)I

    move-result v5

    .line 107
    iget-object v0, p0, LSLHomeSearch;->dock:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getTop()I

    move-result v1

    .line 108
    iget-object v0, p0, LSLHomeSearch;->indicator:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getVisibility()I

    move-result v0

    if-nez v0, :cond_2

    iget-object v0, p0, LSLHomeSearch;->indicator:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getHeight()I

    move-result v0

    if-lez v0, :cond_2

    iget-object v0, p0, LSLHomeSearch;->indicator:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getTop()I

    move-result v2

    .line 109
    :goto_1
    iget-object v0, p0, LSLHomeSearch;->root:Landroid/widget/FrameLayout;

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->getHeight()I

    move-result v0

    invoke-virtual {p0}, LSLHomeSearch;->getMeasuredHeight()I

    move-result v3

    const/high16 v4, 0x40000000    # 2.0f

    invoke-direct {p0, v4}, LSLHomeSearch;->dp(F)I

    move-result v4

    invoke-static/range {v0 .. v5}, LSLPillPosition;->top(IIIIII)I

    move-result v0

    .line 110
    if-gez v0, :cond_3

    invoke-virtual {p0, v6}, LSLHomeSearch;->setVisibility(I)V

    goto :goto_0

    .line 108
    :cond_2
    const/4 v2, -0x1

    goto :goto_1

    .line 111
    :cond_3
    int-to-float v0, v0

    invoke-virtual {p0, v0}, LSLHomeSearch;->setY(F)V

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, LSLHomeSearch;->setVisibility(I)V

    goto :goto_0
.end method


# virtual methods
.method public getAccessibilityClassName()Ljava/lang/CharSequence;
    .locals 1

    .prologue
    .line 92
    const-string v0, "android.widget.Button"

    return-object v0
.end method

.method protected onAttachedToWindow()V
    .locals 1

    .prologue
    .line 94
    invoke-super {p0}, Landroid/widget/FrameLayout;->onAttachedToWindow()V

    .line 95
    iget-object v0, p0, LSLHomeSearch;->root:Landroid/widget/FrameLayout;

    invoke-virtual {v0, p0}, Landroid/widget/FrameLayout;->addOnLayoutChangeListener(Landroid/view/View$OnLayoutChangeListener;)V

    iget-object v0, p0, LSLHomeSearch;->dock:Landroid/view/View;

    invoke-virtual {v0, p0}, Landroid/view/View;->addOnLayoutChangeListener(Landroid/view/View$OnLayoutChangeListener;)V

    iget-object v0, p0, LSLHomeSearch;->indicator:Landroid/view/View;

    invoke-virtual {v0, p0}, Landroid/view/View;->addOnLayoutChangeListener(Landroid/view/View$OnLayoutChangeListener;)V

    .line 96
    iget-object v0, p0, LSLHomeSearch;->editOverlay:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getVisibility()I

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x1

    :goto_0
    iput-boolean v0, p0, LSLHomeSearch;->editMode:Z

    .line 97
    new-instance v0, LSLHomeSearch$2;

    invoke-direct {v0, p0}, LSLHomeSearch$2;-><init>(LSLHomeSearch;)V

    invoke-virtual {p0, v0}, LSLHomeSearch;->post(Ljava/lang/Runnable;)Z

    .line 98
    return-void

    .line 96
    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method protected onDetachedFromWindow()V
    .locals 1

    .prologue
    .line 100
    iget-object v0, p0, LSLHomeSearch;->root:Landroid/widget/FrameLayout;

    invoke-virtual {v0, p0}, Landroid/widget/FrameLayout;->removeOnLayoutChangeListener(Landroid/view/View$OnLayoutChangeListener;)V

    iget-object v0, p0, LSLHomeSearch;->dock:Landroid/view/View;

    invoke-virtual {v0, p0}, Landroid/view/View;->removeOnLayoutChangeListener(Landroid/view/View$OnLayoutChangeListener;)V

    iget-object v0, p0, LSLHomeSearch;->indicator:Landroid/view/View;

    invoke-virtual {v0, p0}, Landroid/view/View;->removeOnLayoutChangeListener(Landroid/view/View$OnLayoutChangeListener;)V

    .line 101
    invoke-super {p0}, Landroid/widget/FrameLayout;->onDetachedFromWindow()V

    .line 102
    return-void
.end method

.method public onLayoutChange(Landroid/view/View;IIIIIIII)V
    .locals 0

    .prologue
    .line 103
    invoke-direct {p0}, LSLHomeSearch;->position()V

    return-void
.end method
