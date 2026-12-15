.class public final LSLAgendaItem;
.super Ljava/lang/Object;
.source "SLAgendaItem.java"


# static fields
.field public static final TYPE_CALENDAR:I = 0x1

.field public static final TYPE_ROUTINE_SUN:I = 0x0

.field public static final TYPE_TASK:I = 0x2


# instance fields
.field public calendarEventId:J

.field public completed:Z

.field public dateKey:Ljava/lang/String;

.field public endTimeText:Ljava/lang/String;

.field public id:Ljava/lang/String;

.field public isSystemCalendar:Z

.field public spanEndKey:Ljava/lang/String;

.field public overdueLabel:Ljava/lang/String;

.field public timeText:Ljava/lang/String;

.field public title:Ljava/lang/String;

.field public type:I


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IZ)V
    .locals 0

    .line 16
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 17
    iput-object p1, p0, LSLAgendaItem;->id:Ljava/lang/String;

    .line 18
    iput-object p2, p0, LSLAgendaItem;->title:Ljava/lang/String;

    .line 19
    iput-object p3, p0, LSLAgendaItem;->dateKey:Ljava/lang/String;

    if-nez p4, :cond_0

    const-string p4, ""

    .line 20
    :cond_0
    iput-object p4, p0, LSLAgendaItem;->timeText:Ljava/lang/String;

    .line 21
    iput p5, p0, LSLAgendaItem;->type:I

    .line 22
    iput-boolean p6, p0, LSLAgendaItem;->completed:Z

    const-wide/16 p1, -0x1

    .line 23
    iput-wide p1, p0, LSLAgendaItem;->calendarEventId:J

    const/4 p1, 0x0

    .line 24
    iput-boolean p1, p0, LSLAgendaItem;->isSystemCalendar:Z

    const/4 p1, 0x0

    .line 25
    iput-object p1, p0, LSLAgendaItem;->overdueLabel:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public sortGroup()I
    .locals 3

    .line 32
    iget v0, p0, LSLAgendaItem;->type:I

    const/4 v1, 0x2

    if-ne v0, v1, :cond_0

    iget-boolean v0, p0, LSLAgendaItem;->completed:Z

    if-eqz v0, :cond_0

    return v1

    .line 33
    :cond_0
    iget v0, p0, LSLAgendaItem;->type:I

    const/4 v1, 0x0

    if-eqz v0, :cond_3

    const/4 v2, 0x1

    if-ne v0, v2, :cond_1

    goto :goto_0

    .line 34
    :cond_1
    iget-object v0, p0, LSLAgendaItem;->timeText:Ljava/lang/String;

    if-eqz v0, :cond_2

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_2

    iget-object v0, p0, LSLAgendaItem;->overdueLabel:Ljava/lang/String;

    if-nez v0, :cond_2

    return v1

    :cond_2
    return v2

    :cond_3
    :goto_0
    return v1
.end method
