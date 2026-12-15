.class public final LSLAgendaStatus;
.super Ljava/lang/Object;

.method private constructor <init>()V
    .locals 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method private static key(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 2
    new-instance v0, Ljava/lang/StringBuilder;
    const-string v1, "row_status_v1:"
    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    const-string v1, ":"
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    if-eqz p1, :append_empty_date
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    goto :key_done
  :append_empty_date
    const-string v1, ""
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
  :key_done
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    return-object v0
.end method

.method public static getStatus(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I
    .locals 4
    const-string v0, "sl_agenda_completion_v1"
    const/4 v1, 0x0
    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;
    move-result-object v0
    invoke-static {p1, p2}, LSLAgendaStatus;->key(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v1
    const/4 v2, 0x0
    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I
    move-result v0
    return v0
.end method

.method public static setStatus(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;I)V
    .locals 4
    const-string v0, "sl_agenda_completion_v1"
    const/4 v1, 0x0
    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;
    move-result-object v0
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;
    move-result-object v0
    invoke-static {p1, p2}, LSLAgendaStatus;->key(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v1
    if-nez p3, :put_status
    invoke-interface {v0, v1}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;
    goto :save_status
  :put_status
    invoke-interface {v0, v1, p3}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;
  :save_status
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V
    return-void
.end method

.method public static addControls(Landroid/content/Context;Landroid/widget/LinearLayout;LSLAgendaPanel;Ljava/lang/String;Ljava/lang/String;Z)V
    .locals 16
    move-object/from16 v0, p0
    move-object/from16 v1, p1
    move-object/from16 v2, p2
    move-object/from16 v3, p3
    move-object/from16 v4, p4
    move/from16 v5, p5

    new-instance v6, Landroid/widget/LinearLayout;
    invoke-direct {v6, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V
    const/4 v7, 0x0
    invoke-virtual {v6, v7}, Landroid/widget/LinearLayout;->setOrientation(I)V
    const/16 v7, 0x11
    invoke-virtual {v6, v7}, Landroid/widget/LinearLayout;->setGravity(I)V

    invoke-static {v0, v3, v4}, LSLAgendaStatus;->getStatus(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I
    move-result v7

    new-instance v8, Landroid/widget/TextView;
    invoke-direct {v8, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V
    const/4 v10, 0x1
    if-ne v7, v10, :yes_unselected
    const-string v9, "✓ Yes"
    goto :yes_label_ready
  :yes_unselected
    const-string v9, "Yes"
  :yes_label_ready
    invoke-virtual {v8, v9}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    const/4 v10, 0x1
    if-ne v7, v10, :yes_not_selected
    const/4 v10, 0x1
    goto :yes_style
  :yes_not_selected
    const/4 v10, 0x0
  :yes_style
    const/4 v11, 0x1
    invoke-static {v0, v8, v10, v11, v5}, LSLAgendaStatus;->styleButton(Landroid/content/Context;Landroid/widget/TextView;ZZZ)V
    new-instance v10, LSLAgendaStatus$Click;
    move-object/from16 v11, v2
    move-object/from16 v12, v0
    move-object/from16 v13, v3
    move-object/from16 v14, v4
    const/4 v15, 0x1
    invoke-direct/range {v10 .. v15}, LSLAgendaStatus$Click;-><init>(LSLAgendaPanel;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;I)V
    invoke-virtual {v8, v10}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V
    invoke-virtual {v6, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance v8, Landroid/widget/TextView;
    invoke-direct {v8, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V
    const/4 v9, 0x2
    if-ne v7, v9, :no_unselected
    const-string v9, "✕ No"
    goto :no_label_ready
  :no_unselected
    const-string v9, "No"
  :no_label_ready
    invoke-virtual {v8, v9}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    const/4 v10, 0x2
    if-ne v7, v10, :no_not_selected
    const/4 v10, 0x1
    goto :no_style
  :no_not_selected
    const/4 v10, 0x0
  :no_style
    const/4 v11, 0x0
    const/4 v9, 0x2
    invoke-static {v0, v8, v10, v11, v5}, LSLAgendaStatus;->styleButton(Landroid/content/Context;Landroid/widget/TextView;ZZZ)V
    new-instance v10, LSLAgendaStatus$Click;
    move-object/from16 v11, v2
    move-object/from16 v12, v0
    move-object/from16 v13, v3
    move-object/from16 v14, v4
    const/4 v15, 0x2
    invoke-direct/range {v10 .. v15}, LSLAgendaStatus$Click;-><init>(LSLAgendaPanel;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;I)V
    invoke-virtual {v8, v10}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V
    invoke-virtual {v6, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;
    const/4 v8, -0x2
    const/high16 v9, 0x42200000    # 40.0f
    invoke-static {v0, v9}, LSLAgendaViews;->dp(Landroid/content/Context;F)I
    move-result v9
    invoke-direct {v7, v8, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V
    const/high16 v8, 0x40400000    # 3.0f
    invoke-static {v0, v8}, LSLAgendaViews;->dp(Landroid/content/Context;F)I
    move-result v8
    iput v8, v7, Landroid/view/ViewGroup$MarginLayoutParams;->leftMargin:I
    iput v8, v7, Landroid/view/ViewGroup$MarginLayoutParams;->rightMargin:I
    invoke-virtual {v1, v6, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    return-void
.end method

.method private static styleButton(Landroid/content/Context;Landroid/widget/TextView;ZZZ)V
    .locals 9
    const/4 v0, 0x2
    const/high16 v1, 0x41300000    # 11.0f
    invoke-virtual {p1, v0, v1}, Landroid/widget/TextView;->setTextSize(IF)V
    const/16 v0, 0x11
    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setGravity(I)V
    const/4 v0, 0x0
    const/high16 v1, 0x41000000    # 8.0f
    invoke-static {p0, v1}, LSLAgendaViews;->dp(Landroid/content/Context;F)I
    move-result v1
    invoke-virtual {p1, v1, v0, v1, v0}, Landroid/widget/TextView;->setPadding(IIII)V
    const/high16 v1, 0x42200000    # 40.0f
    invoke-static {p0, v1}, LSLAgendaViews;->dp(Landroid/content/Context;F)I
    move-result v1
    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setMinimumHeight(I)V
    const/high16 v1, 0x42200000    # 40.0f
    invoke-static {p0, v1}, LSLAgendaViews;->dp(Landroid/content/Context;F)I
    move-result v1
    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setMinimumWidth(I)V

    if-eqz p2, :inactive_colors
    if-eqz p3, :selected_no
    const v2, 0xe6047857
    const v3, -0xcb2c67
    goto :colors_ready
  :selected_no
    const v2, 0xe6be123c
    const v3, -0x48e7b
    goto :colors_ready
  :inactive_colors
    if-eqz p4, :inactive_dark
    const/high16 v2, 0x1a000000
    const/high16 v3, 0x26000000
    const v4, -0x22e8e9
    goto :inactive_ready
  :inactive_dark
    const v2, 0x1affffff
    const v3, 0x26ffffff
    const v4, -0x330001
  :inactive_ready
    const v5, 0xccffffff
    if-eqz p4, :inactive_text_ready
    const v5, -0x22eee7d9
  :inactive_text_ready
    invoke-virtual {p1, v5}, Landroid/widget/TextView;->setTextColor(I)V
    goto :apply_shape
  :colors_ready
    const/4 v4, -0x1
    invoke-virtual {p1, v4}, Landroid/widget/TextView;->setTextColor(I)V
  :apply_shape
    new-instance v6, Landroid/graphics/drawable/GradientDrawable;
    invoke-direct {v6}, Landroid/graphics/drawable/GradientDrawable;-><init>()V
    const/4 v7, 0x0
    invoke-virtual {v6, v7}, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V
    invoke-virtual {v6, v2}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V
    const/high16 v7, 0x41800000    # 16.0f
    invoke-static {p0, v7}, LSLAgendaViews;->dpf(Landroid/content/Context;F)F
    move-result v7
    invoke-virtual {v6, v7}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V
    const/high16 v7, 0x3f800000    # 1.0f
    invoke-static {p0, v7}, LSLAgendaViews;->dp(Landroid/content/Context;F)I
    move-result v7
    invoke-virtual {v6, v7, v3}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V
    const v7, 0x33ffffff
    invoke-static {v7}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;
    move-result-object v7
    new-instance v8, Landroid/graphics/drawable/RippleDrawable;
    const/4 v4, 0x0
    invoke-direct {v8, v7, v6, v4}, Landroid/graphics/drawable/RippleDrawable;-><init>(Landroid/content/res/ColorStateList;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V
    invoke-virtual {p1, v8}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V
    return-void
.end method
