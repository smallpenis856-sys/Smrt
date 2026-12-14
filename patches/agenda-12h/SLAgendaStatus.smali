.class public final LSLAgendaStatus;
.super Landroid/widget/LinearLayout;
.implements Landroid/view/View$OnClickListener;

.field private prefs:Landroid/content/SharedPreferences;
.field private key:Ljava/lang/String;
.field private yes:Landroid/widget/TextView;
.field private no:Landroid/widget/TextView;

.method public constructor <init>(Landroid/content/Context;Ljava/lang/String;)V
    .locals 3
    invoke-direct {p0, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V
    iput-object p2, p0, LSLAgendaStatus;->key:Ljava/lang/String;
    const-string v0, "agenda_completion_status"
    const/4 v1, 0x0
    invoke-virtual {p1, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;
    move-result-object v0
    iput-object v0, p0, LSLAgendaStatus;->prefs:Landroid/content/SharedPreferences;
    invoke-virtual {p0, v1}, LSLAgendaStatus;->setOrientation(I)V
    const/4 v0, 0x5
    invoke-virtual {p0, v0}, LSLAgendaStatus;->setGravity(I)V
    invoke-direct {p0, p1}, LSLAgendaStatus;->button(Landroid/content/Context;)Landroid/widget/TextView;
    move-result-object v0
    iput-object v0, p0, LSLAgendaStatus;->yes:Landroid/widget/TextView;
    invoke-direct {p0, p1}, LSLAgendaStatus;->button(Landroid/content/Context;)Landroid/widget/TextView;
    move-result-object v0
    iput-object v0, p0, LSLAgendaStatus;->no:Landroid/widget/TextView;
    invoke-direct {p0}, LSLAgendaStatus;->refresh()V
    return-void
.end method

.method private button(Landroid/content/Context;)Landroid/widget/TextView;
    .locals 4
    new-instance v0, Landroid/widget/TextView;
    invoke-direct {v0, p1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V
    const/16 v1, 0x11
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setGravity(I)V
    const/4 v1, 0x2
    const/high16 v2, 0x41400000    # 12.0f
    invoke-virtual {v0, v1, v2}, Landroid/widget/TextView;->setTextSize(IF)V
    const/4 v1, -0x1
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V
    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V
    const/high16 v1, 0x42600000    # 56.0f
    invoke-static {p1, v1}, LSLAgendaViews;->dp(Landroid/content/Context;F)I
    move-result v1
    const/high16 v2, 0x42400000    # 48.0f
    invoke-static {p1, v2}, LSLAgendaViews;->dp(Landroid/content/Context;F)I
    move-result v2
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;
    invoke-direct {v3, v1, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V
    invoke-virtual {p0, v0, v3}, LSLAgendaStatus;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    return-object v0
.end method

.method private style(Landroid/widget/TextView;IZ)V
    .locals 6
    invoke-virtual {p1, p3}, Landroid/widget/TextView;->setSelected(Z)V
    if-eqz p3, :unselected
    const v1, -0x1
    goto :colors
    :unselected
    const p2, 0x19ffffff
    const v1, 0x40ffffff
    :colors
    move v0, p2
    const/high16 v2, 0x3f000000    # 0.5f
    const/high16 v3, 0x41c00000    # 24.0f
    invoke-virtual {p0}, LSLAgendaStatus;->getContext()Landroid/content/Context;
    move-result-object v4
    invoke-static {v0, v1, v2, v3, v4}, LSLAgendaViews;->roundedRect(IIFFLandroid/content/Context;)Landroid/graphics/drawable/GradientDrawable;
    move-result-object v0
    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V
    return-void
.end method

.method private refresh()V
    .locals 5
    iget-object v0, p0, LSLAgendaStatus;->prefs:Landroid/content/SharedPreferences;
    iget-object v1, p0, LSLAgendaStatus;->key:Ljava/lang/String;
    const/4 v2, 0x0
    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I
    move-result v0
    const/4 v1, 0x1
    if-ne v0, v1, :yes_off
    move v3, v1
    goto :yes_style
    :yes_off
    move v3, v2
    :yes_style
    iget-object v4, p0, LSLAgendaStatus;->yes:Landroid/widget/TextView;
    if-eqz v3, :yes_label_off
    const-string v1, "✓ Yes"
    goto :yes_label
    :yes_label_off
    const-string v1, "Yes"
    :yes_label
    invoke-virtual {v4, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    const v1, -0x19ef467f
    invoke-direct {p0, v4, v1, v3}, LSLAgendaStatus;->style(Landroid/widget/TextView;IZ)V
    const/4 v1, 0x2
    if-ne v0, v1, :no_off
    const/4 v2, 0x1
    :no_off
    iget-object v4, p0, LSLAgendaStatus;->no:Landroid/widget/TextView;
    if-eqz v2, :no_label_off
    const-string v1, "× No"
    goto :no_label
    :no_label_off
    const-string v1, "No"
    :no_label
    invoke-virtual {v4, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    const v1, -0x190bc0a2
    invoke-direct {p0, v4, v1, v2}, LSLAgendaStatus;->style(Landroid/widget/TextView;IZ)V
    return-void
.end method

.method public onClick(Landroid/view/View;)V
    .locals 4
    iget-object v0, p0, LSLAgendaStatus;->yes:Landroid/widget/TextView;
    if-ne p1, v0, :choose_no
    const/4 v0, 0x1
    goto :chosen
    :choose_no
    const/4 v0, 0x2
    :chosen
    iget-object v1, p0, LSLAgendaStatus;->prefs:Landroid/content/SharedPreferences;
    iget-object v2, p0, LSLAgendaStatus;->key:Ljava/lang/String;
    const/4 v3, 0x0
    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I
    move-result v1
    if-ne v0, v1, :save
    move v0, v3
    :save
    iget-object v1, p0, LSLAgendaStatus;->prefs:Landroid/content/SharedPreferences;
    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;
    move-result-object v1
    iget-object v2, p0, LSLAgendaStatus;->key:Ljava/lang/String;
    invoke-interface {v1, v2, v0}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;
    move-result-object v1
    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V
    invoke-direct {p0}, LSLAgendaStatus;->refresh()V
    return-void
.end method

.method public static wrap(Landroid/view/View;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/view/View;
    .locals 6
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;
    move-result-object v0
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    const-string v2, ":"
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
    new-instance v2, Landroid/widget/LinearLayout;
    invoke-direct {v2, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V
    const/4 v3, 0x1
    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V
    const/4 v3, -0x1
    const/4 v4, -0x2
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;
    invoke-direct {v5, v3, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V
    invoke-virtual {v2, p0, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    new-instance v5, LSLAgendaStatus;
    invoke-direct {v5, v0, v1}, LSLAgendaStatus;-><init>(Landroid/content/Context;Ljava/lang/String;)V
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;
    invoke-direct {v0, v3, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V
    invoke-virtual {v2, v5, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    return-object v2
.end method
