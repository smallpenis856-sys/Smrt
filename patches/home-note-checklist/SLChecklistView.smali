.class public LSLChecklistView;
.super Landroid/widget/FrameLayout;


# instance fields
.field private items:Ljava/util/ArrayList;
.field private widgetId:I
.field private scroll:Landroid/widget/ScrollView;
.field private list:Landroid/widget/LinearLayout;
.field private inputBar:Landroid/widget/LinearLayout;
.field private input:Landroid/widget/EditText;
.field private addButton:Landroid/widget/TextView;
.field private undoView:Landroid/widget/TextView;
.field private undoIndex:I
.field private undoText:Ljava/lang/String;
.field private handler:Landroid/os/Handler;
.field private hideAct:LSLChecklistView$Act;
.field private animating:Z


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 6
    invoke-direct {p0, p1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V
    iput-object v0, p0, LSLChecklistView;->items:Ljava/util/ArrayList;
    const/4 v0, -0x1
    iput v0, p0, LSLChecklistView;->widgetId:I
    iput v0, p0, LSLChecklistView;->undoIndex:I
    const/4 v0, 0x0
    iput-boolean v0, p0, LSLChecklistView;->animating:Z
    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;
    move-result-object v0
    new-instance v1, Landroid/os/Handler;
    invoke-direct {v1, v0}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V
    iput-object v1, p0, LSLChecklistView;->handler:Landroid/os/Handler;
    new-instance v0, LSLChecklistView$Act;
    const/4 v1, 0x3
    invoke-direct {v0, p0, v1}, LSLChecklistView$Act;-><init>(LSLChecklistView;I)V
    iput-object v0, p0, LSLChecklistView;->hideAct:LSLChecklistView$Act;
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;
    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V
    const v1, 0x2effffff
    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V
    const/high16 v1, 0x41800000
    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V
    const/4 v1, 0x1
    const v2, 0x4dffffff
    invoke-virtual {v0, v1, v2}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V
    invoke-virtual {p0, v0}, LSLChecklistView;->setBackground(Landroid/graphics/drawable/Drawable;)V
    const/4 v0, 0x1
    invoke-virtual {p0, v0}, LSLChecklistView;->setClipToOutline(Z)V
    const/high16 v0, 0x41000000
    invoke-direct {p0, v0}, LSLChecklistView;->px(F)I
    move-result v0
    invoke-virtual {p0, v0, v0, v0, v0}, LSLChecklistView;->setPadding(IIII)V
    new-instance v0, Landroid/widget/ScrollView;
    invoke-direct {v0, p1}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V
    iput-object v0, p0, LSLChecklistView;->scroll:Landroid/widget/ScrollView;
    const/4 v1, 0x1
    invoke-virtual {v0, v1}, Landroid/widget/ScrollView;->setFillViewport(Z)V
    new-instance v1, Landroid/widget/LinearLayout;
    invoke-direct {v1, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V
    iput-object v1, p0, LSLChecklistView;->list:Landroid/widget/LinearLayout;
    const/4 v2, 0x1
    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V
    const/4 v2, 0x0
    const/4 v3, 0x0
    const/high16 v4, 0x42400000
    invoke-direct {p0, v4}, LSLChecklistView;->px(F)I
    move-result v4
    invoke-virtual {v1, v2, v3, v2, v4}, Landroid/widget/LinearLayout;->setPadding(IIII)V
    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;
    const/4 v3, -0x1
    const/4 v4, -0x2
    invoke-direct {v2, v3, v4}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V
    invoke-virtual {v0, v1, v2}, Landroid/widget/ScrollView;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;
    const/4 v2, -0x1
    const/4 v3, -0x1
    invoke-direct {v1, v2, v3}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V
    invoke-virtual {p0, v0, v1}, LSLChecklistView;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    new-instance v0, Landroid/widget/LinearLayout;
    invoke-direct {v0, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V
    iput-object v0, p0, LSLChecklistView;->inputBar:Landroid/widget/LinearLayout;
    const/4 v1, 0x0
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V
    const/16 v1, 0x8
    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V
    new-instance v1, Landroid/widget/EditText;
    invoke-direct {v1, p1}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V
    iput-object v1, p0, LSLChecklistView;->input:Landroid/widget/EditText;
    const-string v2, "Add item"
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setHint(Ljava/lang/CharSequence;)V
    const v2, 0xb3ffffff
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setHintTextColor(I)V
    const/4 v2, -0x1
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextColor(I)V
    const/high16 v2, 0x41600000
    const/4 v3, 0x1
    invoke-virtual {v1, v3, v2}, Landroid/widget/TextView;->setTextSize(IF)V
    const/4 v2, 0x1
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setSingleLine(Z)V
    const/4 v2, 0x6
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setImeOptions(I)V
    const/4 v2, 0x1
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setInputType(I)V
    new-instance v2, Landroid/graphics/drawable/GradientDrawable;
    invoke-direct {v2}, Landroid/graphics/drawable/GradientDrawable;-><init>()V
    const v3, 0x26ffffff
    invoke-virtual {v2, v3}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V
    const/high16 v3, 0x41400000
    invoke-virtual {v2, v3}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V
    invoke-virtual {v1, v2}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V
    const/high16 v2, 0x41000000
    invoke-direct {p0, v2}, LSLChecklistView;->px(F)I
    move-result v2
    const/high16 v3, 0x40800000
    invoke-direct {p0, v3}, LSLChecklistView;->px(F)I
    move-result v3
    invoke-virtual {v1, v2, v3, v2, v3}, Landroid/view/View;->setPadding(IIII)V
    new-instance v2, LSLChecklistView$Act;
    const/4 v3, 0x2
    invoke-direct {v2, p0, v3}, LSLChecklistView$Act;-><init>(LSLChecklistView;I)V
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setOnEditorActionListener(Landroid/widget/TextView$OnEditorActionListener;)V
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;
    const/4 v3, 0x0
    const/4 v4, -0x2
    const/high16 v5, 0x3f800000
    invoke-direct {v2, v3, v4, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V
    invoke-virtual {v0, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;
    const/4 v2, -0x1
    const/4 v3, -0x2
    const v4, 0x800057
    invoke-direct {v1, v2, v3, v4}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V
    const/high16 v2, 0x41000000
    invoke-direct {p0, v2}, LSLChecklistView;->px(F)I
    move-result v2
    invoke-virtual {v1, v2, v2, v2, v2}, Landroid/widget/FrameLayout$LayoutParams;->setMargins(IIII)V
    invoke-virtual {p0, v0, v1}, LSLChecklistView;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    new-instance v0, Landroid/widget/TextView;
    invoke-direct {v0, p1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V
    iput-object v0, p0, LSLChecklistView;->addButton:Landroid/widget/TextView;
    const-string v1, "+"
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    const/4 v1, -0x1
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V
    const/high16 v1, 0x41c00000
    const/4 v2, 0x1
    invoke-virtual {v0, v2, v1}, Landroid/widget/TextView;->setTextSize(IF)V
    const/16 v1, 0x11
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setGravity(I)V
    new-instance v1, Landroid/graphics/drawable/GradientDrawable;
    invoke-direct {v1}, Landroid/graphics/drawable/GradientDrawable;-><init>()V
    const v2, 0x33ffffff
    invoke-virtual {v1, v2}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V
    const/high16 v2, 0x41900000
    invoke-virtual {v1, v2}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V
    invoke-virtual {v0, v1}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V
    new-instance v1, LSLChecklistView$Act;
    const/4 v2, 0x0
    invoke-direct {v1, p0, v2}, LSLChecklistView$Act;-><init>(LSLChecklistView;I)V
    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V
    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;
    const/high16 v2, 0x42100000
    invoke-direct {p0, v2}, LSLChecklistView;->px(F)I
    move-result v2
    const v3, 0x800053
    invoke-direct {v1, v2, v2, v3}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V
    const/high16 v2, 0x41000000
    invoke-direct {p0, v2}, LSLChecklistView;->px(F)I
    move-result v2
    invoke-virtual {v1, v2, v2, v2, v2}, Landroid/widget/FrameLayout$LayoutParams;->setMargins(IIII)V
    invoke-virtual {p0, v0, v1}, LSLChecklistView;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    new-instance v0, Landroid/widget/TextView;
    invoke-direct {v0, p1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V
    iput-object v0, p0, LSLChecklistView;->undoView:Landroid/widget/TextView;
    const-string v1, "Undo"
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    const/4 v1, -0x1
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V
    const/high16 v1, 0x41500000
    const/4 v2, 0x1
    invoke-virtual {v0, v2, v1}, Landroid/widget/TextView;->setTextSize(IF)V
    const/16 v1, 0x11
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setGravity(I)V
    new-instance v1, Landroid/graphics/drawable/GradientDrawable;
    invoke-direct {v1}, Landroid/graphics/drawable/GradientDrawable;-><init>()V
    const v2, 0xb3000000
    invoke-virtual {v1, v2}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V
    const/high16 v2, 0x41600000
    invoke-virtual {v1, v2}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V
    invoke-virtual {v0, v1}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V
    const/high16 v1, 0x41600000
    invoke-direct {p0, v1}, LSLChecklistView;->px(F)I
    move-result v1
    const/high16 v2, 0x40a00000
    invoke-direct {p0, v2}, LSLChecklistView;->px(F)I
    move-result v2
    invoke-virtual {v0, v1, v2, v1, v2}, Landroid/view/View;->setPadding(IIII)V
    const/4 v1, 0x4
    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V
    new-instance v1, LSLChecklistView$Act;
    const/4 v2, 0x1
    invoke-direct {v1, p0, v2}, LSLChecklistView$Act;-><init>(LSLChecklistView;I)V
    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V
    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;
    const/4 v2, -0x2
    const/4 v3, -0x2
    const/16 v4, 0x51
    invoke-direct {v1, v2, v3, v4}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V
    const/high16 v2, 0x42500000
    invoke-direct {p0, v2}, LSLChecklistView;->px(F)I
    move-result v2
    iput v2, v1, Landroid/widget/FrameLayout$LayoutParams;->bottomMargin:I
    invoke-virtual {p0, v0, v1}, LSLChecklistView;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    return-void
.end method

.method public static onAttach(Landroid/view/ViewGroup;)V
    .locals 4
    invoke-virtual {p0}, Landroid/view/View;->getClass()Ljava/lang/Class;
    move-result-object v0
    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;
    move-result-object v0
    const-string v1, "ginlemon.flower.widgets.note.NoteWidget"
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :done
    invoke-static {p0}, LSLChecklistView;->find(Landroid/view/ViewGroup;)LSLChecklistView;
    move-result-object v1
    if-nez v1, :haveView
    new-instance v1, LSLChecklistView;
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;
    move-result-object v2
    invoke-direct {v1, v2}, LSLChecklistView;-><init>(Landroid/content/Context;)V
    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;
    const/4 v3, -0x1
    invoke-direct {v2, v3, v3}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V
    invoke-virtual {p0, v1, v2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    :haveView
    invoke-direct {v1, p0}, LSLChecklistView;->bindFromHost(Landroid/view/ViewGroup;)V
    :done
    return-void
.end method

.method public static isActive(Landroid/view/ViewGroup;)Z
    .locals 2
    invoke-static {p0}, LSLChecklistView;->find(Landroid/view/ViewGroup;)LSLChecklistView;
    move-result-object v0
    const/4 v1, 0x0
    if-eqz v0, :zero
    const/4 v1, 0x1
    :zero
    return v1
.end method

.method private static find(Landroid/view/ViewGroup;)LSLChecklistView;
    .locals 3
    const/4 v0, 0x0
    :loop
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I
    move-result v1
    if-ge v0, v1, :done
    invoke-virtual {p0, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;
    move-result-object v1
    instance-of v2, v1, LSLChecklistView;
    if-eqz v2, :next
    check-cast v1, LSLChecklistView;
    return-object v1
    :next
    add-int/lit8 v0, v0, 0x1
    goto :loop
    :done
    const/4 v1, 0x0
    return-object v1
.end method

.method private bindFromHost(Landroid/view/ViewGroup;)V
    .locals 10
    check-cast p1, Lginlemon/flower/widgetUtils/compose/ViewWidgetComposableLayout;
    iget-object v0, p1, Lginlemon/flower/widgetUtils/compose/ViewWidgetComposableLayout;->E:Lcl5;
    if-eqz v0, :ret
    invoke-interface {v0}, Lcl5;->j()I
    move-result v0
    iput v0, p0, LSLChecklistView;->widgetId:I
    invoke-virtual {p0}, LSLChecklistView;->getContext()Landroid/content/Context;
    move-result-object v1
    const-string v2, "sl_checklist_v1"
    const/4 v3, 0x0
    invoke-virtual {v1, v2, v3}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;
    move-result-object v1
    invoke-direct {p0}, LSLChecklistView;->key()Ljava/lang/String;
    move-result-object v2
    invoke-interface {v1, v2}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z
    move-result v1
    if-nez v1, :load
    iget-object v1, p1, Lginlemon/flower/widgetUtils/compose/ViewWidgetComposableLayout;->D:Landroidx/lifecycle/ViewModel;
    if-eqz v1, :load
    check-cast v1, Lginlemon/flower/widgets/note/NoteWidgetViewModel;
    iget-object v2, v1, Lginlemon/flower/widgets/note/NoteWidgetViewModel;->F:Lcm7;
    iget-object v2, v2, Lcm7;->a:Lhdc;
    iget-object v2, v2, Lhdc;->e:Lidc;
    if-eqz v2, :load
    new-instance v3, Lhdc;
    iget v4, v1, Lginlemon/flower/widgets/note/NoteWidgetViewModel;->i:I
    const-string v5, "note_title"
    const-string v6, ""
    sget-object v7, Lf49;->Q:Lf49;
    move-object v8, v2
    invoke-direct/range {v3 .. v8}, Lhdc;-><init>(ILjava/lang/String;Ljava/lang/Object;Lop8;Lidc;)V
    invoke-virtual {v3}, Lhdc;->get()Ljava/lang/Object;
    move-result-object v3
    check-cast v3, Ljava/lang/String;
    new-instance v4, Lhdc;
    iget v5, v1, Lginlemon/flower/widgets/note/NoteWidgetViewModel;->i:I
    const-string v6, "note_text"
    const-string v7, ""
    sget-object v8, Lf49;->Q:Lf49;
    move-object v9, v2
    invoke-direct/range {v4 .. v9}, Lhdc;-><init>(ILjava/lang/String;Ljava/lang/Object;Lop8;Lidc;)V
    invoke-virtual {v4}, Lhdc;->get()Ljava/lang/Object;
    move-result-object v4
    check-cast v4, Ljava/lang/String;
    invoke-virtual {p0}, LSLChecklistView;->getContext()Landroid/content/Context;
    move-result-object v5
    const-string v6, "sl_checklist_v1"
    const/4 v7, 0x0
    invoke-virtual {v5, v6, v7}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;
    move-result-object v5
    invoke-interface {v5}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;
    move-result-object v5
    invoke-direct {p0}, LSLChecklistView;->key()Ljava/lang/String;
    move-result-object v6
    new-instance v7, Ljava/lang/StringBuilder;
    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V
    if-eqz v3, :body
    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;
    move-result-object v8
    invoke-virtual {v8}, Ljava/lang/String;->length()I
    move-result v8
    if-lez v8, :body
    invoke-virtual {v7, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    :body
    if-eqz v4, :saveVal
    invoke-virtual {v7}, Ljava/lang/StringBuilder;->length()I
    move-result v8
    if-lez v8, :noSep
    const/16 v8, 0xa
    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
    :noSep
    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    :saveVal
    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v7
    invoke-interface {v5, v6, v7}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;
    move-result-object v5
    invoke-interface {v5}, Landroid/content/SharedPreferences$Editor;->commit()Z
    :load
    invoke-direct {p0}, LSLChecklistView;->load()V
    :ret
    return-void
.end method

.method private key()Ljava/lang/String;
    .locals 2
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V
    const-string v1, "items_"
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    iget v1, p0, LSLChecklistView;->widgetId:I
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    return-object v0
.end method

.method private px(F)I
    .locals 2
    invoke-virtual {p0}, LSLChecklistView;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;
    move-result-object v0
    iget v0, v0, Landroid/util/DisplayMetrics;->density:F
    mul-float/2addr v0, p1
    const v1, 0x3f000000
    add-float/2addr v0, v1
    float-to-int v0, v0
    return v0
.end method

.method private load()V
    .locals 6
    iget v0, p0, LSLChecklistView;->widgetId:I
    const/4 v1, -0x1
    if-ne v0, v1, :proceed
    return-void
    :proceed
    invoke-virtual {p0}, LSLChecklistView;->getContext()Landroid/content/Context;
    move-result-object v0
    const-string v1, "sl_checklist_v1"
    const/4 v2, 0x0
    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;
    move-result-object v0
    invoke-direct {p0}, LSLChecklistView;->key()Ljava/lang/String;
    move-result-object v1
    const/4 v2, 0x0
    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
    iget-object v1, p0, LSLChecklistView;->items:Ljava/util/ArrayList;
    invoke-virtual {v1}, Ljava/util/ArrayList;->clear()V
    if-eqz v0, :render
    const-string v2, "\n"
    const/4 v3, -0x1
    invoke-virtual {v0, v2, v3}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;
    move-result-object v0
    array-length v2, v0
    const/4 v3, 0x0
    :loop
    if-ge v3, v2, :render
    aget-object v4, v0, v3
    invoke-virtual {v1, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    add-int/lit8 v3, v3, 0x1
    goto :loop
    :render
    invoke-direct {p0}, LSLChecklistView;->render()V
    return-void
.end method

.method private save()V
    .locals 5
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V
    iget-object v1, p0, LSLChecklistView;->items:Ljava/util/ArrayList;
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I
    move-result v2
    const/4 v3, 0x0
    :loop
    if-ge v3, v2, :done
    if-eqz v3, :add
    const/16 v4, 0xa
    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
    :add
    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v4
    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    add-int/lit8 v3, v3, 0x1
    goto :loop
    :done
    invoke-virtual {p0}, LSLChecklistView;->getContext()Landroid/content/Context;
    move-result-object v1
    const-string v2, "sl_checklist_v1"
    const/4 v3, 0x0
    invoke-virtual {v1, v2, v3}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;
    move-result-object v1
    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;
    move-result-object v1
    invoke-direct {p0}, LSLChecklistView;->key()Ljava/lang/String;
    move-result-object v2
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    invoke-interface {v1, v2, v0}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;
    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->commit()Z
    return-void
.end method

.method private render()V
    .locals 7
    iget-object v0, p0, LSLChecklistView;->list:Landroid/widget/LinearLayout;
    invoke-virtual {v0}, Landroid/view/ViewGroup;->removeAllViews()V
    iget-object v0, p0, LSLChecklistView;->items:Ljava/util/ArrayList;
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I
    move-result v1
    const/4 v2, 0x0
    :loop
    if-ge v2, v1, :done
    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v3
    check-cast v3, Ljava/lang/String;
    invoke-direct {p0, v3, v2}, LSLChecklistView;->makeRow(Ljava/lang/String;I)Landroid/view/View;
    move-result-object v3
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;
    const/4 v5, -0x1
    const/4 v6, -0x2
    invoke-direct {v4, v5, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V
    iget-object v5, p0, LSLChecklistView;->list:Landroid/widget/LinearLayout;
    invoke-virtual {v5, v3, v4}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    add-int/lit8 v2, v2, 0x1
    goto :loop
    :done
    const/4 v0, 0x0
    iput-boolean v0, p0, LSLChecklistView;->animating:Z
    return-void
.end method

.method private makeRow(Ljava/lang/String;I)Landroid/view/View;
    .locals 7
    new-instance v0, Landroid/widget/LinearLayout;
    invoke-virtual {p0}, LSLChecklistView;->getContext()Landroid/content/Context;
    move-result-object v1
    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V
    const/4 v1, 0x0
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V
    const/16 v1, 0x10
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setGravity(I)V
    const/high16 v1, 0x42000000
    invoke-direct {p0, v1}, LSLChecklistView;->px(F)I
    move-result v1
    invoke-virtual {v0, v1}, Landroid/view/View;->setMinimumHeight(I)V
    const/high16 v1, 0x40000000
    invoke-direct {p0, v1}, LSLChecklistView;->px(F)I
    move-result v1
    const/4 v2, 0x0
    invoke-virtual {v0, v2, v1, v2, v1}, Landroid/view/View;->setPadding(IIII)V
    new-instance v1, LSLChecklistView$TickView;
    invoke-direct {v1, p0, p2}, LSLChecklistView$TickView;-><init>(LSLChecklistView;I)V
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;
    const/high16 v3, 0x41a00000
    invoke-direct {p0, v3}, LSLChecklistView;->px(F)I
    move-result v3
    invoke-direct {v2, v3, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V
    const/high16 v3, 0x41200000
    invoke-direct {p0, v3}, LSLChecklistView;->px(F)I
    move-result v3
    iput v3, v2, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I
    invoke-virtual {v0, v1, v2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    new-instance v1, Landroid/widget/TextView;
    invoke-virtual {p0}, LSLChecklistView;->getContext()Landroid/content/Context;
    move-result-object v2
    invoke-direct {v1, v2}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V
    invoke-virtual {v1, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    const/4 v2, -0x1
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextColor(I)V
    const/high16 v2, 0x41600000
    const/4 v3, 0x1
    invoke-virtual {v1, v3, v2}, Landroid/widget/TextView;->setTextSize(IF)V
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;
    const/4 v3, 0x0
    const/4 v4, -0x2
    const/high16 v5, 0x3f800000
    invoke-direct {v2, v3, v4, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V
    invoke-virtual {v0, v1, v2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    return-object v0
.end method

.method public tickClick(LSLChecklistView$TickView;I)V
    .locals 7
    iget-boolean v0, p0, LSLChecklistView;->animating:Z
    if-eqz v0, :n1
    return-void
    :n1
    if-gez p2, :n2
    return-void
    :n2
    iget-object v0, p0, LSLChecklistView;->items:Ljava/util/ArrayList;
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I
    move-result v1
    if-lt p2, v1, :n3
    return-void
    :n3
    const/4 v0, 0x1
    iput-boolean v0, p0, LSLChecklistView;->animating:Z
    iget-object v0, p0, LSLChecklistView;->items:Ljava/util/ArrayList;
    invoke-virtual {v0, p2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Ljava/lang/String;
    new-instance v1, LSLChecklistView$Act;
    const/4 v2, 0x4
    invoke-direct {v1, p0, v2, v0, p2}, LSLChecklistView$Act;-><init>(LSLChecklistView;ILjava/lang/String;I)V
    invoke-virtual {p1}, LSLChecklistView$TickView;->getParent()Landroid/view/ViewParent;
    move-result-object v2
    check-cast v2, Landroid/view/View;
    invoke-virtual {v2}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;
    move-result-object v2
    const/4 v3, 0x0
    invoke-virtual {v2, v3}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;
    move-result-object v2
    const v3, 0x3f666666
    invoke-virtual {v2, v3}, Landroid/view/ViewPropertyAnimator;->scaleX(F)Landroid/view/ViewPropertyAnimator;
    move-result-object v2
    invoke-virtual {v2, v3}, Landroid/view/ViewPropertyAnimator;->scaleY(F)Landroid/view/ViewPropertyAnimator;
    move-result-object v2
    const-wide/16 v3, 0xc8
    invoke-virtual {v2, v3, v4}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;
    move-result-object v2
    invoke-virtual {v2}, Landroid/view/ViewPropertyAnimator;->start()V
    iget-object v2, p0, LSLChecklistView;->handler:Landroid/os/Handler;
    const-wide/16 v3, 0x104
    invoke-virtual {v2, v1, v3, v4}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z
    return-void
.end method

.method public finishRemove(ILjava/lang/String;)V
    .locals 3
    const/4 v0, 0x0
    iput-boolean v0, p0, LSLChecklistView;->animating:Z
    if-ltz p1, :skip
    iget-object v0, p0, LSLChecklistView;->items:Ljava/util/ArrayList;
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I
    move-result v1
    if-ge p1, v1, :skip
    iget-object v0, p0, LSLChecklistView;->items:Ljava/util/ArrayList;
    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;
    invoke-direct {p0}, LSLChecklistView;->save()V
    :skip
    invoke-direct {p0}, LSLChecklistView;->render()V
    invoke-direct {p0, p1, p2}, LSLChecklistView;->showUndo(ILjava/lang/String;)V
    return-void
.end method

.method private showUndo(ILjava/lang/String;)V
    .locals 4
    iput p1, p0, LSLChecklistView;->undoIndex:I
    iput-object p2, p0, LSLChecklistView;->undoText:Ljava/lang/String;
    iget-object v0, p0, LSLChecklistView;->undoView:Landroid/widget/TextView;
    const-string v1, "Undo"
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    iget-object v0, p0, LSLChecklistView;->undoView:Landroid/widget/TextView;
    const/4 v1, 0x0
    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V
    iget-object v0, p0, LSLChecklistView;->handler:Landroid/os/Handler;
    iget-object v1, p0, LSLChecklistView;->hideAct:LSLChecklistView$Act;
    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V
    iget-object v0, p0, LSLChecklistView;->handler:Landroid/os/Handler;
    iget-object v1, p0, LSLChecklistView;->hideAct:LSLChecklistView$Act;
    const-wide/16 v2, 0xdb4
    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z
    return-void
.end method

.method public hideUndo()V
    .locals 3
    const/4 v0, -0x1
    iput v0, p0, LSLChecklistView;->undoIndex:I
    const/4 v0, 0x0
    iput-object v0, p0, LSLChecklistView;->undoText:Ljava/lang/String;
    iget-object v1, p0, LSLChecklistView;->undoView:Landroid/widget/TextView;
    const/4 v2, 0x4
    invoke-virtual {v1, v2}, Landroid/view/View;->setVisibility(I)V
    iget-object v1, p0, LSLChecklistView;->handler:Landroid/os/Handler;
    iget-object v2, p0, LSLChecklistView;->hideAct:LSLChecklistView$Act;
    invoke-virtual {v1, v2}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V
    return-void
.end method

.method public undoClick()V
    .locals 4
    iget v0, p0, LSLChecklistView;->undoIndex:I
    if-ltz v0, :hide
    iget-object v1, p0, LSLChecklistView;->undoText:Ljava/lang/String;
    if-eqz v1, :hide
    iget-object v2, p0, LSLChecklistView;->items:Ljava/util/ArrayList;
    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I
    move-result v3
    if-le v0, v3, :n1
    move v0, v3
    :n1
    invoke-virtual {v2, v0, v1}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)Z
    invoke-direct {p0}, LSLChecklistView;->save()V
    invoke-direct {p0}, LSLChecklistView;->render()V
    :hide
    invoke-direct {p0}, LSLChecklistView;->hideUndo()V
    return-void
.end method

.method public plusClick()V
    .locals 4
    iget-boolean v0, p0, LSLChecklistView;->animating:Z
    if-eqz v0, :n0
    return-void
    :n0
    iget-object v0, p0, LSLChecklistView;->inputBar:Landroid/widget/LinearLayout;
    invoke-virtual {v0}, Landroid/view/View;->getVisibility()I
    move-result v1
    const/16 v2, 0x8
    if-ne v1, v2, :visible
    iget-object v0, p0, LSLChecklistView;->inputBar:Landroid/widget/LinearLayout;
    const/4 v1, 0x0
    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V
    iget-object v0, p0, LSLChecklistView;->input:Landroid/widget/EditText;
    invoke-virtual {v0}, Landroid/view/View;->requestFocus()Z
    invoke-virtual {p0}, LSLChecklistView;->getContext()Landroid/content/Context;
    move-result-object v0
    const-string v1, "input_method"
    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Landroid/view/inputmethod/InputMethodManager;
    iget-object v1, p0, LSLChecklistView;->input:Landroid/widget/EditText;
    const/4 v2, 0x0
    invoke-virtual {v0, v1, v2}, Landroid/view/inputmethod/InputMethodManager;->showSoftInput(Landroid/view/View;I)Z
    return-void
    :visible
    iget-object v0, p0, LSLChecklistView;->input:Landroid/widget/EditText;
    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;
    move-result-object v0
    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;
    move-result-object v0
    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;
    move-result-object v0
    invoke-virtual {v0}, Ljava/lang/String;->length()I
    move-result v1
    if-lez v1, :hideBar
    invoke-direct {p0}, LSLChecklistView;->commitInput()V
    return-void
    :hideBar
    iget-object v0, p0, LSLChecklistView;->inputBar:Landroid/widget/LinearLayout;
    const/16 v1, 0x8
    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V
    return-void
.end method

.method public editorAction(ILandroid/view/KeyEvent;)Z
    .locals 3
    const/4 v0, 0x6
    if-ne p1, v0, :ev
    invoke-direct {p0}, LSLChecklistView;->commitInput()V
    const/4 v0, 0x1
    return v0
    :ev
    if-eqz p2, :no
    invoke-virtual {p2}, Landroid/view/KeyEvent;->getAction()I
    move-result v1
    if-nez v1, :no
    invoke-virtual {p2}, Landroid/view/KeyEvent;->getKeyCode()I
    move-result v1
    const/16 v2, 0x42
    if-ne v1, v2, :no
    invoke-direct {p0}, LSLChecklistView;->commitInput()V
    const/4 v0, 0x1
    return v0
    :no
    const/4 v0, 0x0
    return v0
.end method

.method private commitInput()V
    .locals 4
    iget-object v0, p0, LSLChecklistView;->input:Landroid/widget/EditText;
    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;
    move-result-object v0
    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;
    move-result-object v0
    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;
    move-result-object v1
    invoke-virtual {v1}, Ljava/lang/String;->length()I
    move-result v1
    if-lez v1, :ret
    iget-object v1, p0, LSLChecklistView;->items:Ljava/util/ArrayList;
    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    invoke-direct {p0}, LSLChecklistView;->save()V
    invoke-direct {p0}, LSLChecklistView;->render()V
    iget-object v0, p0, LSLChecklistView;->input:Landroid/widget/EditText;
    const-string v1, ""
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    iget-object v0, p0, LSLChecklistView;->scroll:Landroid/widget/ScrollView;
    new-instance v1, LSLChecklistView$Act;
    const/4 v2, 0x5
    invoke-direct {v1, p0, v2}, LSLChecklistView$Act;-><init>(LSLChecklistView;I)V
    invoke-virtual {v0, v1}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z
    :ret
    return-void
.end method

.method public scrollEnd()V
    .locals 2
    iget-object v0, p0, LSLChecklistView;->scroll:Landroid/widget/ScrollView;
    const/16 v1, 0x82
    invoke-virtual {v0, v1}, Landroid/widget/ScrollView;->fullScroll(I)Z
    return-void
.end method
