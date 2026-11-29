.class public final Lginlemon/flower/glass/SLPillSizeSettings$Listener;
.super Ljava/lang/Object;
.implements Landroid/widget/AdapterView$OnItemSelectedListener;
.field private final prefs:Landroid/content/SharedPreferences;
.method public constructor <init>(Landroid/content/SharedPreferences;)V
    .locals 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    iput-object p1, p0, Lginlemon/flower/glass/SLPillSizeSettings$Listener;->prefs:Landroid/content/SharedPreferences;
    return-void
.end method
.method public onItemSelected(Landroid/widget/AdapterView;Landroid/view/View;IJ)V
    .locals 2
    if-ltz p3, :done
    const/4 v0, 0x2
    if-gt p3, v0, :done
    iget-object v0, p0, Lginlemon/flower/glass/SLPillSizeSettings$Listener;->prefs:Landroid/content/SharedPreferences;
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;
    move-result-object v0
    const-string v1, "home_pill_size"
    invoke-interface {v0, v1, p3}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;
    move-result-object v0
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V
    :done
    return-void
.end method
.method public onNothingSelected(Landroid/widget/AdapterView;)V
    .locals 0
    return-void
.end method
