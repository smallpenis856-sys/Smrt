.class LSLAgendaPanel$39;
.super Landroid/database/ContentObserver;
.source "SLAgendaPanel.java"

# instance fields
.field final synthetic this$0:LSLAgendaPanel;

# direct methods
.method constructor <init>(LSLAgendaPanel;Landroid/os/Handler;)V
    .locals 0

    iput-object p1, p0, LSLAgendaPanel$39;->this$0:LSLAgendaPanel;
    invoke-direct {p0, p2}, Landroid/database/ContentObserver;-><init>(Landroid/os/Handler;)V
    return-void
.end method

# virtual methods
.method public onChange(Z)V
    .locals 1

    invoke-super {p0, p1}, Landroid/database/ContentObserver;->onChange(Z)V
    iget-object v0, p0, LSLAgendaPanel$39;->this$0:LSLAgendaPanel;
    invoke-static {v0}, LSLAgendaPanel;->access$10(LSLAgendaPanel;)V
    return-void
.end method
