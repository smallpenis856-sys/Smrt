.class LSLModSettings$InterviewMenuClick;
.super Ljava/lang/Object;
.source "SLModSettings.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field private final synthetic val$host:Landroid/content/Context;

.field private final synthetic val$onChanged:Ljava/lang/Runnable;

.field private final synthetic val$store:LSLAgendaStore;

.field private final synthetic val$theme:LSLAgendaTheme;


# direct methods
.method constructor <init>(Landroid/content/Context;LSLAgendaTheme;LSLAgendaStore;Ljava/lang/Runnable;)V
    .locals 0

    iput-object p1, p0, LSLModSettings$InterviewMenuClick;->val$host:Landroid/content/Context;

    iput-object p2, p0, LSLModSettings$InterviewMenuClick;->val$theme:LSLAgendaTheme;

    iput-object p3, p0, LSLModSettings$InterviewMenuClick;->val$store:LSLAgendaStore;

    iput-object p4, p0, LSLModSettings$InterviewMenuClick;->val$onChanged:Ljava/lang/Runnable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 3

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Landroid/view/View;->performHapticFeedback(I)Z

    iget-object p1, p0, LSLModSettings$InterviewMenuClick;->val$host:Landroid/content/Context;

    iget-object v0, p0, LSLModSettings$InterviewMenuClick;->val$theme:LSLAgendaTheme;

    iget-object v1, p0, LSLModSettings$InterviewMenuClick;->val$store:LSLAgendaStore;

    iget-object v2, p0, LSLModSettings$InterviewMenuClick;->val$onChanged:Ljava/lang/Runnable;

    invoke-static {p1, v0, v1, v2}, LSLModSettings;->openInterviewFeatures(Landroid/content/Context;LSLAgendaTheme;LSLAgendaStore;Ljava/lang/Runnable;)V

    return-void
.end method
