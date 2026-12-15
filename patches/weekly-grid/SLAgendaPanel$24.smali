.class LSLAgendaPanel$24;
.super Ljava/lang/Object;
.source "SLAgendaPanel.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = LSLAgendaPanel;->buildUtilityFooter(Landroid/content/Context;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:LSLAgendaPanel;


# direct methods
.method constructor <init>(LSLAgendaPanel;)V
    .locals 0

    .line 1307
    iput-object p1, p0, LSLAgendaPanel$24;->this$0:LSLAgendaPanel;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    iget-object v0, p0, LSLAgendaPanel$24;->this$0:LSLAgendaPanel;
    invoke-static {v0}, LSLAgendaPanel;->access$9(LSLAgendaPanel;)LSLAgendaStore;
    move-result-object v1
    invoke-virtual {v1}, LSLAgendaStore;->hasCalendarPermission()Z
    move-result v1
    if-eqz v1, :calendar_permission_needed

    invoke-static {v0}, LSLAgendaPanel;->access$10(LSLAgendaPanel;)V
    return-void

    :calendar_permission_needed
    invoke-static {v0}, LSLAgendaPanel;->access$16(LSLAgendaPanel;)V
    return-void
.end method
