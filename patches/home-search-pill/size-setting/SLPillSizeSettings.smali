.class public final Lginlemon/flower/glass/SLPillSizeSettings;
.super Ljava/lang/Object;

.method public static add(Landroid/widget/LinearLayout;Landroid/content/Context;I)V
    .locals 8
    new-instance v0, Landroid/widget/LinearLayout;
    invoke-direct {v0, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V
    const/4 v1, 0x0
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V
    const/16 v2, 0x10
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setGravity(I)V
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v2
    invoke-virtual {v2}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;
    move-result-object v2
    iget v2, v2, Landroid/util/DisplayMetrics;->density:F
    const/high16 v3, 0x41a00000    # 20dp
    mul-float/2addr v2, v3
    invoke-static {v2}, Ljava/lang/Math;->round(F)I
    move-result v2
    invoke-virtual {v0, v2, v1, v2, v1}, Landroid/view/View;->setPadding(IIII)V
    new-instance v3, Landroid/widget/TextView;
    invoke-direct {v3, p1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V
    const-string v4, "Home search pill size"
    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    invoke-virtual {v3, p2}, Landroid/widget/TextView;->setTextColor(I)V
    const/high16 v4, 0x41700000    # 15sp
    const/4 v5, 0x2
    invoke-virtual {v3, v5, v4}, Landroid/widget/TextView;->setTextSize(IF)V
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;
    const/4 v6, -0x2
    const/high16 v7, 0x3f800000    # 1.0f
    invoke-direct {v4, v1, v6, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V
    invoke-virtual {v0, v3, v4}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    new-instance v3, Landroid/widget/Spinner;
    invoke-direct {v3, p1}, Landroid/widget/Spinner;-><init>(Landroid/content/Context;)V
    const-string v4, "Home search pill size"
    invoke-virtual {v3, v4}, Landroid/view/View;->setContentDescription(Ljava/lang/CharSequence;)V
    const-string v4, "Small"
    const-string v6, "Medium"
    const-string v7, "Large"
    filled-new-array {v4, v6, v7}, [Ljava/lang/String;
    move-result-object v4
    new-instance v6, Landroid/widget/ArrayAdapter;
    const v7, 0x1090008
    invoke-direct {v6, p1, v7, v4}, Landroid/widget/ArrayAdapter;-><init>(Landroid/content/Context;I[Ljava/lang/Object;)V
    const v4, 0x1090009
    invoke-virtual {v6, v4}, Landroid/widget/ArrayAdapter;->setDropDownViewResource(I)V
    invoke-virtual {v3, v6}, Landroid/widget/Spinner;->setAdapter(Landroid/widget/SpinnerAdapter;)V
    const-string v4, "sl_pill_settings"
    invoke-virtual {p1, v4, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;
    move-result-object v4
    const-string v6, "home_pill_size"
    invoke-interface {v4, v6, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I
    move-result v6
    if-ltz v6, :default_size
    if-le v6, v5, :valid_size
    :default_size
    const/4 v6, 0x0
    :valid_size
    invoke-virtual {v3, v6}, Landroid/widget/AdapterView;->setSelection(I)V
    new-instance v5, Lginlemon/flower/glass/SLPillSizeSettings$Listener;
    invoke-direct {v5, v4}, Lginlemon/flower/glass/SLPillSizeSettings$Listener;-><init>(Landroid/content/SharedPreferences;)V
    invoke-virtual {v3, v5}, Landroid/widget/AdapterView;->setOnItemSelectedListener(Landroid/widget/AdapterView$OnItemSelectedListener;)V
    invoke-virtual {v0, v3}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V
    invoke-virtual {p0, v0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V
    return-void
.end method
