.class final LSLAgendaStatus$Click;
.super Ljava/lang/Object;
.implements Landroid/view/View$OnClickListener;

.field private final panel:LSLAgendaPanel;
.field private final context:Landroid/content/Context;
.field private final itemId:Ljava/lang/String;
.field private final dateKey:Ljava/lang/String;
.field private final value:I

.method constructor <init>(LSLAgendaPanel;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;I)V
    .locals 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    iput-object p1, p0, LSLAgendaStatus$Click;->panel:LSLAgendaPanel;
    iput-object p2, p0, LSLAgendaStatus$Click;->context:Landroid/content/Context;
    iput-object p3, p0, LSLAgendaStatus$Click;->itemId:Ljava/lang/String;
    iput-object p4, p0, LSLAgendaStatus$Click;->dateKey:Ljava/lang/String;
    iput p5, p0, LSLAgendaStatus$Click;->value:I
    return-void
.end method

.method public onClick(Landroid/view/View;)V
    .locals 6
    iget-object v0, p0, LSLAgendaStatus$Click;->context:Landroid/content/Context;
    iget-object v1, p0, LSLAgendaStatus$Click;->itemId:Ljava/lang/String;
    iget-object v2, p0, LSLAgendaStatus$Click;->dateKey:Ljava/lang/String;
    invoke-static {v0, v1, v2}, LSLAgendaStatus;->getStatus(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I
    move-result v3
    iget v4, p0, LSLAgendaStatus$Click;->value:I
    if-ne v3, v4, :select_value
    const/4 v4, 0x0
  :select_value
    invoke-static {v0, v1, v2, v4}, LSLAgendaStatus;->setStatus(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;I)V
    iget-object v5, p0, LSLAgendaStatus$Click;->panel:LSLAgendaPanel;
    invoke-static {v5}, LSLAgendaPanel;->access$10(LSLAgendaPanel;)V
    return-void
.end method
