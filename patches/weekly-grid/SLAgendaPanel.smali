.class public LSLAgendaPanel;
.super Landroid/widget/RelativeLayout;
.source "SLAgendaPanel.java"

# interfaces
.implements Lz38;
.implements Lg0b;


# static fields
.field private static final AMBER:I = -0x1c57c5

.field private static final WEEKDAY_LABELS:[Ljava/lang/String;


# instance fields
.field private final csvReplaceMode:[Z

.field private dayTitleView:Landroid/widget/TextView;

.field private final fmtDayShort:Ljava/text/SimpleDateFormat;

.field private final fmtMonthDay:Ljava/text/SimpleDateFormat;

.field private final fmtShortDate:Ljava/text/SimpleDateFormat;

.field private final fmtTimeShort:Ljava/text/SimpleDateFormat;

.field private final fmtUntilDate:Ljava/text/SimpleDateFormat;

.field private final fmtYear:Ljava/text/SimpleDateFormat;

.field private final insets:Landroid/graphics/Rect;

.field private lastLauncherTheme:Lp7b;

.field private listContainer:Landroid/widget/LinearLayout;

.field private monthDayView:Landroid/widget/TextView;

.field private progressLabelView:Landroid/widget/TextView;

.field private progressRingView:LSLAgendaViews$ProgressRingView;

.field private redDotView:LSLAgendaViews$RedDotView;

.field private rootColumn:Landroid/widget/LinearLayout;

.field private scrollView:Landroid/widget/ScrollView;

.field private final selectedDate:Ljava/util/Calendar;

.field private showAllInterviews:Z

.field private final store:LSLAgendaStore;

.field private theme:LSLAgendaTheme;

.field private weekDivider:LSLAgendaViews$DottedDividerView;

.field private weekStripRow:Landroid/widget/LinearLayout;

.field private yearView:Landroid/widget/TextView;


# direct methods
.method static constructor <clinit>()V
    .locals 7

    const-string v0, "MON"

    const-string v1, "TUE"

    const-string v2, "WED"

    const-string v3, "THU"

    const-string v4, "FRI"

    const-string v5, "SAT"

    const-string v6, "SUN"

    .line 40
    filled-new-array/range {v0 .. v6}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, LSLAgendaPanel;->WEEKDAY_LABELS:[Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    const/4 v0, 0x0

    .line 72
    invoke-direct {p0, p1, v0}, LSLAgendaPanel;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 2

    .line 76
    invoke-direct {p0, p1, p2}, Landroid/widget/RelativeLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 46
    new-instance p2, Landroid/graphics/Rect;

    invoke-direct {p2}, Landroid/graphics/Rect;-><init>()V

    iput-object p2, p0, LSLAgendaPanel;->insets:Landroid/graphics/Rect;

    .line 47
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object p2

    iput-object p2, p0, LSLAgendaPanel;->selectedDate:Ljava/util/Calendar;

    .line 61
    new-instance p2, Ljava/text/SimpleDateFormat;

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v0

    const-string v1, "EEE"

    invoke-direct {p2, v1, v0}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    iput-object p2, p0, LSLAgendaPanel;->fmtDayShort:Ljava/text/SimpleDateFormat;

    .line 62
    new-instance p2, Ljava/text/SimpleDateFormat;

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v0

    const-string v1, "MMMM d"

    invoke-direct {p2, v1, v0}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    iput-object p2, p0, LSLAgendaPanel;->fmtMonthDay:Ljava/text/SimpleDateFormat;

    .line 63
    new-instance p2, Ljava/text/SimpleDateFormat;

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v0

    const-string v1, "yyyy"

    invoke-direct {p2, v1, v0}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    iput-object p2, p0, LSLAgendaPanel;->fmtYear:Ljava/text/SimpleDateFormat;

    .line 64
    new-instance p2, Ljava/text/SimpleDateFormat;

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v0

    const-string v1, "d MMMM"

    invoke-direct {p2, v1, v0}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    iput-object p2, p0, LSLAgendaPanel;->fmtUntilDate:Ljava/text/SimpleDateFormat;

    .line 65
    new-instance p2, Ljava/text/SimpleDateFormat;

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v0

    const-string v1, "d MMM"

    invoke-direct {p2, v1, v0}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    iput-object p2, p0, LSLAgendaPanel;->fmtShortDate:Ljava/text/SimpleDateFormat;

    .line 66
    new-instance p2, Ljava/text/SimpleDateFormat;

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v0

    const-string v1, "h:mm a"

    invoke-direct {p2, v1, v0}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    iput-object p2, p0, LSLAgendaPanel;->fmtTimeShort:Ljava/text/SimpleDateFormat;

    const/4 p2, 0x1

    new-array v0, p2, [Z

    .line 68
    iput-object v0, p0, LSLAgendaPanel;->csvReplaceMode:[Z

    .line 69
    iput-boolean p2, p0, LSLAgendaPanel;->showAllInterviews:Z

    .line 77
    iget-object p2, p0, LSLAgendaPanel;->selectedDate:Ljava/util/Calendar;

    invoke-static {p2}, LSLAgendaPanel;->normalizeMidnight(Ljava/util/Calendar;)V

    .line 78
    new-instance p2, LSLAgendaStore;

    invoke-direct {p2, p1}, LSLAgendaStore;-><init>(Landroid/content/Context;)V

    iput-object p2, p0, LSLAgendaPanel;->store:LSLAgendaStore;

    const/4 p2, 0x0

    .line 79
    invoke-static {p1, p2}, LSLAgendaTheme;->resolve(Landroid/content/Context;Lp7b;)LSLAgendaTheme;

    move-result-object p2

    iput-object p2, p0, LSLAgendaPanel;->theme:LSLAgendaTheme;

    const/4 p2, 0x0

    .line 80
    invoke-virtual {p0, p2}, LSLAgendaPanel;->setBackgroundColor(I)V

    .line 81
    invoke-virtual {p0, p2}, LSLAgendaPanel;->setClipChildren(Z)V

    .line 82
    invoke-virtual {p0, p2}, LSLAgendaPanel;->setClipToPadding(Z)V

    .line 84
    invoke-direct {p0, p1}, LSLAgendaPanel;->buildLayout(Landroid/content/Context;)V

    .line 85
    invoke-direct {p0}, LSLAgendaPanel;->setupInsetsFallback()V

    .line 86
    invoke-direct {p0}, LSLAgendaPanel;->renderAll()V

    .line 87
    iget-object p2, p0, LSLAgendaPanel;->store:LSLAgendaStore;

    invoke-static {p1, p2}, LSLReminderEngine;->syncAllAlarms(Landroid/content/Context;LSLAgendaStore;)V

    return-void
.end method

.method static synthetic access$0(LSLAgendaPanel;)Landroid/graphics/Rect;
    .locals 0

    .line 46
    iget-object p0, p0, LSLAgendaPanel;->insets:Landroid/graphics/Rect;

    return-object p0
.end method

.method static synthetic access$1(LSLAgendaPanel;)V
    .locals 0

    .line 123
    invoke-direct {p0}, LSLAgendaPanel;->applyInsetsPadding()V

    return-void
.end method

.method static synthetic access$10(LSLAgendaPanel;)V
    .locals 0

    .line 410
    invoke-direct {p0}, LSLAgendaPanel;->renderList()V

    return-void
.end method

.method static synthetic access$11(LSLAgendaPanel;J)V
    .locals 0

    .line 1534
    invoke-direct {p0, p1, p2}, LSLAgendaPanel;->openCalendarEvent(J)V

    return-void
.end method

.method static synthetic access$12(LSLAgendaPanel;LSLAgendaItem;)V
    .locals 0

    .line 1566
    invoke-direct {p0, p1}, LSLAgendaPanel;->openEditDialog(LSLAgendaItem;)V

    return-void
.end method

.method static synthetic access$13(LSLAgendaPanel;)Z
    .locals 0

    .line 69
    iget-boolean p0, p0, LSLAgendaPanel;->showAllInterviews:Z

    return p0
.end method

.method static synthetic access$14(LSLAgendaPanel;Z)V
    .locals 0

    .line 69
    iput-boolean p1, p0, LSLAgendaPanel;->showAllInterviews:Z

    return-void
.end method

.method static synthetic access$15(LSLAgendaPanel;)V
    .locals 0

    .line 1326
    invoke-direct {p0}, LSLAgendaPanel;->openCsvImportFlow()V

    return-void
.end method

.method static synthetic access$16(LSLAgendaPanel;)V
    .locals 0

    .line 1525
    invoke-direct {p0}, LSLAgendaPanel;->requestCalendarPermission()V

    return-void
.end method

.method static synthetic access$17(LSLAgendaPanel;)Ljava/text/SimpleDateFormat;
    .locals 0

    .line 64
    iget-object p0, p0, LSLAgendaPanel;->fmtUntilDate:Ljava/text/SimpleDateFormat;

    return-object p0
.end method

.method static synthetic access$2(Ljava/util/Calendar;)V
    .locals 0

    .line 90
    invoke-static {p0}, LSLAgendaPanel;->normalizeMidnight(Ljava/util/Calendar;)V

    return-void
.end method

.method static synthetic access$3(LSLAgendaPanel;)Ljava/util/Calendar;
    .locals 0

    .line 47
    iget-object p0, p0, LSLAgendaPanel;->selectedDate:Ljava/util/Calendar;

    return-object p0
.end method

.method static synthetic access$4(LSLAgendaPanel;)V
    .locals 0

    .line 264
    invoke-direct {p0}, LSLAgendaPanel;->renderAll()V

    return-void
.end method

.method static synthetic access$5(LSLAgendaPanel;)V
    .locals 0

    .line 1543
    invoke-direct {p0}, LSLAgendaPanel;->openDatePicker()V

    return-void
.end method

.method static synthetic access$6(LSLAgendaPanel;)V
    .locals 0

    .line 1400
    invoke-direct {p0}, LSLAgendaPanel;->openCountdownDialog()V

    return-void
.end method

.method static synthetic access$7(LSLAgendaPanel;)Landroid/app/Activity;
    .locals 0

    .line 1516
    invoke-direct {p0}, LSLAgendaPanel;->findActivity()Landroid/app/Activity;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$8(LSLAgendaPanel;)LSLAgendaTheme;
    .locals 0

    .line 44
    iget-object p0, p0, LSLAgendaPanel;->theme:LSLAgendaTheme;

    return-object p0
.end method

.method static synthetic access$9(LSLAgendaPanel;)LSLAgendaStore;
    .locals 0

    .line 43
    iget-object p0, p0, LSLAgendaPanel;->store:LSLAgendaStore;

    return-object p0
.end method

.method private applyInsetsPadding()V
    .locals 8

    .line 124
    invoke-virtual {p0}, LSLAgendaPanel;->getContext()Landroid/content/Context;

    move-result-object v0

    .line 125
    iget-object v1, p0, LSLAgendaPanel;->insets:Landroid/graphics/Rect;

    iget v1, v1, Landroid/graphics/Rect;->top:I

    const/high16 v2, 0x41e00000    # 28.0f

    invoke-static {v0, v2}, LSLAgendaViews;->dp(Landroid/content/Context;F)I

    move-result v3

    invoke-static {v1, v3}, Ljava/lang/Math;->max(II)I

    move-result v1

    .line 126
    iget-object v3, p0, LSLAgendaPanel;->insets:Landroid/graphics/Rect;

    iget v3, v3, Landroid/graphics/Rect;->bottom:I

    const/high16 v4, 0x41a00000    # 20.0f

    invoke-static {v0, v4}, LSLAgendaViews;->dp(Landroid/content/Context;F)I

    move-result v4

    invoke-static {v3, v4}, Ljava/lang/Math;->max(II)I

    move-result v3

    .line 127
    iget-object v4, p0, LSLAgendaPanel;->rootColumn:Landroid/widget/LinearLayout;

    const/4 v5, 0x0

    if-eqz v4, :cond_0

    .line 128
    iget-object v6, p0, LSLAgendaPanel;->insets:Landroid/graphics/Rect;

    iget v6, v6, Landroid/graphics/Rect;->left:I

    iget-object v7, p0, LSLAgendaPanel;->insets:Landroid/graphics/Rect;

    iget v7, v7, Landroid/graphics/Rect;->right:I

    invoke-virtual {v4, v6, v1, v7, v5}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 130
    :cond_0
    iget-object v1, p0, LSLAgendaPanel;->listContainer:Landroid/widget/LinearLayout;

    if-eqz v1, :cond_1

    .line 131
    invoke-static {v0, v2}, LSLAgendaViews;->dp(Landroid/content/Context;F)I

    move-result v0

    add-int/2addr v3, v0

    invoke-virtual {v1, v5, v5, v5, v3}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    :cond_1
    return-void
.end method

.method private buildCountdownBlock(Landroid/content/Context;)Landroid/view/View;
    .locals 23

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    .line 447
    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v3, 0x1

    .line 448
    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/high16 v4, 0x41c00000    # 24.0f

    .line 450
    invoke-static {v1, v4}, LSLAgendaViews;->dp(Landroid/content/Context;F)I

    move-result v5

    const/high16 v6, 0x41500000    # 13.0f

    invoke-static {v1, v6}, LSLAgendaViews;->dp(Landroid/content/Context;F)I

    move-result v6

    .line 451
    invoke-static {v1, v4}, LSLAgendaViews;->dp(Landroid/content/Context;F)I

    move-result v4

    const/high16 v7, 0x41700000    # 15.0f

    invoke-static {v1, v7}, LSLAgendaViews;->dp(Landroid/content/Context;F)I

    move-result v7

    .line 449
    invoke-virtual {v2, v5, v6, v4, v7}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 452
    new-instance v4, LSLAgendaPanel$5;

    invoke-direct {v4, v0}, LSLAgendaPanel$5;-><init>(LSLAgendaPanel;)V

    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 460
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v4

    .line 461
    invoke-static {v4}, LSLAgendaPanel;->normalizeMidnight(Ljava/util/Calendar;)V

    .line 462
    invoke-static {v4}, LSLAgendaStore;->dateKey(Ljava/util/Calendar;)Ljava/lang/String;

    move-result-object v5

    .line 469
    iget-object v6, v0, LSLAgendaPanel;->store:LSLAgendaStore;

    invoke-virtual {v6}, LSLAgendaStore;->isCustomCountdownEnabled()Z

    move-result v6

    const-string v7, "until "

    const-string v8, " countdown"

    const/16 v9, 0x16d

    const/high16 v10, 0x3f800000    # 1.0f

    const/4 v11, 0x0

    if-eqz v6, :cond_3

    iget-object v6, v0, LSLAgendaPanel;->store:LSLAgendaStore;

    invoke-virtual {v6}, LSLAgendaStore;->getCustomCountdownTargetKey()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/String;->length()I

    move-result v6

    if-lez v6, :cond_3

    .line 470
    iget-object v4, v0, LSLAgendaPanel;->store:LSLAgendaStore;

    invoke-virtual {v4}, LSLAgendaStore;->getCustomCountdownTargetKey()Ljava/lang/String;

    move-result-object v4

    .line 471
    iget-object v6, v0, LSLAgendaPanel;->store:LSLAgendaStore;

    invoke-virtual {v6}, LSLAgendaStore;->getCustomCountdownStartKey()Ljava/lang/String;

    move-result-object v6

    .line 472
    invoke-static {v4}, LSLAgendaStore;->parseDateKey(Ljava/lang/String;)Ljava/util/Calendar;

    move-result-object v12

    .line 473
    iget-object v13, v0, LSLAgendaPanel;->store:LSLAgendaStore;

    invoke-virtual {v13}, LSLAgendaStore;->getCustomCountdownTitle()Ljava/lang/String;

    move-result-object v13

    .line 474
    invoke-virtual {v13}, Ljava/lang/String;->length()I

    move-result v14

    if-lez v14, :cond_0

    goto :goto_0

    :cond_0
    new-instance v13, Ljava/lang/StringBuilder;

    invoke-virtual {v12, v3}, Ljava/util/Calendar;->get(I)I

    move-result v14

    invoke-static {v14}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v14

    invoke-direct {v13, v14}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v13, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v13

    .line 475
    :goto_0
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v7, v0, LSLAgendaPanel;->fmtUntilDate:Ljava/text/SimpleDateFormat;

    invoke-virtual {v12}, Ljava/util/Calendar;->getTime()Ljava/util/Date;

    move-result-object v12

    invoke-virtual {v7, v12}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    .line 476
    invoke-static {v5, v4}, LSLAgendaStore;->daysBetween(Ljava/lang/String;Ljava/lang/String;)I

    move-result v5

    invoke-static {v11, v5}, Ljava/lang/Math;->max(II)I

    move-result v5

    .line 477
    invoke-virtual {v6}, Ljava/lang/String;->length()I

    move-result v8

    if-lez v8, :cond_1

    invoke-static {v6, v4}, LSLAgendaStore;->daysBetween(Ljava/lang/String;Ljava/lang/String;)I

    move-result v9

    :cond_1
    if-gtz v9, :cond_2

    move v4, v10

    goto :goto_1

    :cond_2
    const v4, 0x3cf5c28f    # 0.03f

    sub-int v6, v9, v5

    int-to-float v6, v6

    int-to-float v8, v9

    div-float/2addr v6, v8

    .line 478
    invoke-static {v10, v6}, Ljava/lang/Math;->min(FF)F

    move-result v6

    invoke-static {v4, v6}, Ljava/lang/Math;->max(FF)F

    move-result v4

    :goto_1
    move v6, v4

    move-object v4, v13

    goto/16 :goto_2

    .line 480
    :cond_3
    invoke-virtual {v4, v3}, Ljava/util/Calendar;->get(I)I

    move-result v15

    add-int/lit8 v4, v15, 0x1

    .line 482
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v6

    const/16 v16, 0x0

    const/16 v17, 0x1

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    move-object v14, v6

    .line 483
    invoke-virtual/range {v14 .. v20}, Ljava/util/Calendar;->set(IIIIII)V

    const/16 v12, 0xe

    .line 484
    invoke-virtual {v6, v12, v11}, Ljava/util/Calendar;->set(II)V

    .line 485
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v13

    const/16 v19, 0x1

    const/16 v21, 0x0

    const/16 v22, 0x0

    move-object/from16 v16, v13

    move/from16 v17, v4

    .line 486
    invoke-virtual/range {v16 .. v22}, Ljava/util/Calendar;->set(IIIIII)V

    .line 487
    invoke-virtual {v13, v12, v11}, Ljava/util/Calendar;->set(II)V

    .line 489
    invoke-static {v6}, LSLAgendaStore;->dateKey(Ljava/util/Calendar;)Ljava/lang/String;

    move-result-object v6

    .line 490
    invoke-static {v13}, LSLAgendaStore;->dateKey(Ljava/util/Calendar;)Ljava/lang/String;

    move-result-object v12

    .line 491
    invoke-static {v5, v12}, LSLAgendaStore;->daysBetween(Ljava/lang/String;Ljava/lang/String;)I

    move-result v5

    invoke-static {v11, v5}, Ljava/lang/Math;->max(II)I

    move-result v5

    .line 492
    invoke-static {v6, v12}, LSLAgendaStore;->daysBetween(Ljava/lang/String;Ljava/lang/String;)I

    move-result v6

    invoke-static {v9, v6}, Ljava/lang/Math;->max(II)I

    move-result v6

    const/4 v9, 0x0

    sub-int v12, v6, v5

    int-to-float v12, v12

    int-to-float v6, v6

    div-float/2addr v12, v6

    .line 493
    invoke-static {v10, v12}, Ljava/lang/Math;->min(FF)F

    move-result v6

    invoke-static {v9, v6}, Ljava/lang/Math;->max(FF)F

    move-result v6

    .line 494
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-static {v4}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v4

    invoke-direct {v9, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 495
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v7, v0, LSLAgendaPanel;->fmtUntilDate:Ljava/text/SimpleDateFormat;

    invoke-virtual {v13}, Ljava/util/Calendar;->getTime()Ljava/util/Date;

    move-result-object v9

    invoke-virtual {v7, v9}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    .line 498
    :goto_2
    new-instance v8, Landroid/widget/TextView;

    invoke-direct {v8, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 499
    invoke-virtual {v8, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 v4, 0x41480000    # 12.5f

    const/4 v9, 0x2

    .line 500
    invoke-virtual {v8, v9, v4}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 501
    invoke-virtual {v8, v11}, Landroid/widget/TextView;->setIncludeFontPadding(Z)V

    .line 502
    iget-object v4, v0, LSLAgendaPanel;->theme:LSLAgendaTheme;

    iget v4, v4, LSLAgendaTheme;->textMuted:I

    invoke-virtual {v8, v4}, Landroid/widget/TextView;->setTextColor(I)V

    .line 503
    iget-object v4, v0, LSLAgendaPanel;->theme:LSLAgendaTheme;

    iget-object v4, v4, LSLAgendaTheme;->fontMedium:Landroid/graphics/Typeface;

    invoke-virtual {v8, v4}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 504
    invoke-virtual {v2, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 506
    new-instance v4, Landroid/widget/LinearLayout;

    invoke-direct {v4, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 507
    invoke-virtual {v4, v11}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v8, 0x50

    .line 508
    invoke-virtual {v4, v8}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 509
    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v12, -0x2

    const/4 v13, -0x1

    invoke-direct {v8, v13, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v14, 0x40800000    # 4.0f

    .line 511
    invoke-static {v1, v14}, LSLAgendaViews;->dp(Landroid/content/Context;F)I

    move-result v14

    iput v14, v8, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 513
    new-instance v14, Landroid/widget/TextView;

    invoke-direct {v14, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    if-ne v5, v3, :cond_4

    const-string v3, "1 day"

    goto :goto_3

    .line 514
    :cond_4
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-static {v5}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v5

    invoke-direct {v3, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v5, " days"

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    :goto_3
    invoke-virtual {v14, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 v3, 0x41a80000    # 21.0f

    .line 515
    invoke-virtual {v14, v9, v3}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 516
    invoke-virtual {v14, v11}, Landroid/widget/TextView;->setIncludeFontPadding(Z)V

    const v3, -0x435c28f6    # -0.02f

    .line 517
    invoke-virtual {v14, v3}, Landroid/widget/TextView;->setLetterSpacing(F)V

    .line 518
    iget-object v3, v0, LSLAgendaPanel;->theme:LSLAgendaTheme;

    iget v3, v3, LSLAgendaTheme;->textPrimary:I

    invoke-virtual {v14, v3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 519
    iget-object v3, v0, LSLAgendaPanel;->theme:LSLAgendaTheme;

    iget-object v3, v3, LSLAgendaTheme;->fontBold:Landroid/graphics/Typeface;

    invoke-virtual {v14, v3}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 520
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v3, v11, v12, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v4, v14, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 522
    new-instance v3, Landroid/widget/TextView;

    invoke-direct {v3, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 523
    invoke-virtual {v3, v7}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 v5, 0x41580000    # 13.5f

    .line 524
    invoke-virtual {v3, v9, v5}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 525
    invoke-virtual {v3, v11}, Landroid/widget/TextView;->setIncludeFontPadding(Z)V

    const v5, 0x800005

    .line 526
    invoke-virtual {v3, v5}, Landroid/widget/TextView;->setGravity(I)V

    .line 527
    iget-object v5, v0, LSLAgendaPanel;->theme:LSLAgendaTheme;

    iget v5, v5, LSLAgendaTheme;->textMuted:I

    invoke-virtual {v3, v5}, Landroid/widget/TextView;->setTextColor(I)V

    .line 528
    iget-object v5, v0, LSLAgendaPanel;->theme:LSLAgendaTheme;

    iget-object v5, v5, LSLAgendaTheme;->fontMedium:Landroid/graphics/Typeface;

    invoke-virtual {v3, v5}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 529
    invoke-virtual {v4, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 530
    invoke-virtual {v2, v4, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 532
    new-instance v3, LSLAgendaViews$CountdownBarView;

    invoke-direct {v3, v1}, LSLAgendaViews$CountdownBarView;-><init>(Landroid/content/Context;)V

    .line 533
    iget-object v4, v0, LSLAgendaPanel;->theme:LSLAgendaTheme;

    iget-boolean v4, v4, LSLAgendaTheme;->isLight:Z

    if-eqz v4, :cond_5

    const/high16 v4, 0x1a000000

    goto :goto_4

    :cond_5
    const v4, 0x26ffffff

    :goto_4
    const v5, -0x1c57c5

    const v7, -0xa36ac

    .line 534
    invoke-virtual {v3, v6, v4, v5, v7}, LSLAgendaViews$CountdownBarView;->configure(FIII)V

    .line 535
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v5, 0x40900000    # 4.5f

    .line 536
    invoke-static {v1, v5}, LSLAgendaViews;->dp(Landroid/content/Context;F)I

    move-result v5

    .line 535
    invoke-direct {v4, v13, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v5, 0x41200000    # 10.0f

    .line 537
    invoke-static {v1, v5}, LSLAgendaViews;->dp(Landroid/content/Context;F)I

    move-result v1

    iput v1, v4, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 538
    invoke-virtual {v2, v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-object v2
.end method

.method private buildGhostAddRow(Landroid/content/Context;)Landroid/view/View;
    .locals 12

    .line 691
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x0

    .line 692
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v2, 0x10

    .line 693
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    const/high16 v2, 0x42680000    # 58.0f

    .line 694
    invoke-static {p1, v2}, LSLAgendaViews;->dp(Landroid/content/Context;F)I

    move-result v2

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setMinimumHeight(I)V

    const/high16 v2, 0x41c00000    # 24.0f

    .line 696
    invoke-static {p1, v2}, LSLAgendaViews;->dp(Landroid/content/Context;F)I

    move-result v3

    const/high16 v4, 0x41500000    # 13.0f

    invoke-static {p1, v4}, LSLAgendaViews;->dp(Landroid/content/Context;F)I

    move-result v5

    .line 697
    invoke-static {p1, v2}, LSLAgendaViews;->dp(Landroid/content/Context;F)I

    move-result v2

    invoke-static {p1, v4}, LSLAgendaViews;->dp(Landroid/content/Context;F)I

    move-result v4

    .line 695
    invoke-virtual {v0, v3, v5, v2, v4}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 699
    new-instance v2, Landroid/widget/FrameLayout;

    invoke-direct {v2, p1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    const/high16 v3, 0x42000000    # 32.0f

    .line 700
    invoke-static {p1, v3}, LSLAgendaViews;->dp(Landroid/content/Context;F)I

    move-result v3

    .line 701
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v4, v3, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v3, 0x40a00000    # 5.0f

    .line 702
    invoke-static {p1, v3}, LSLAgendaViews;->dp(Landroid/content/Context;F)I

    move-result v3

    neg-int v3, v3

    invoke-virtual {v4, v3}, Landroid/widget/LinearLayout$LayoutParams;->setMarginStart(I)V

    const/high16 v3, 0x41400000    # 12.0f

    .line 703
    invoke-static {p1, v3}, LSLAgendaViews;->dp(Landroid/content/Context;F)I

    move-result v3

    invoke-virtual {v4, v3}, Landroid/widget/LinearLayout$LayoutParams;->setMarginEnd(I)V

    .line 705
    new-instance v3, LSLAgendaViews$RowIconView;

    .line 707
    iget-object v5, p0, LSLAgendaPanel;->theme:LSLAgendaTheme;

    iget v9, v5, LSLAgendaTheme;->dashedStroke:I

    iget-object v5, p0, LSLAgendaPanel;->theme:LSLAgendaTheme;

    iget v10, v5, LSLAgendaTheme;->accentCoral:I

    iget-object v5, p0, LSLAgendaPanel;->theme:LSLAgendaTheme;

    iget v11, v5, LSLAgendaTheme;->sunAmber:I

    const/4 v7, 0x3

    const/4 v8, 0x0

    move-object v5, v3

    move-object v6, p1

    .line 705
    invoke-direct/range {v5 .. v11}, LSLAgendaViews$RowIconView;-><init>(Landroid/content/Context;IZIII)V

    const/high16 v5, 0x41b00000    # 22.0f

    .line 708
    invoke-static {p1, v5}, LSLAgendaViews;->dp(Landroid/content/Context;F)I

    move-result v5

    .line 709
    new-instance v6, Landroid/widget/FrameLayout$LayoutParams;

    const/16 v7, 0x11

    invoke-direct {v6, v5, v5, v7}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    invoke-virtual {v2, v3, v6}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 710
    invoke-virtual {v0, v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 712
    new-instance v2, Landroid/widget/TextView;

    invoke-direct {v2, p1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const-string p1, "Add task..."

    .line 713
    invoke-virtual {v2, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/4 p1, 0x2

    const/high16 v3, 0x41840000    # 16.5f

    .line 714
    invoke-virtual {v2, p1, v3}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 715
    iget-object p1, p0, LSLAgendaPanel;->theme:LSLAgendaTheme;

    iget-object p1, p1, LSLAgendaTheme;->fontMedium:Landroid/graphics/Typeface;

    invoke-virtual {v2, p1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 716
    iget-object p1, p0, LSLAgendaPanel;->theme:LSLAgendaTheme;

    iget p1, p1, LSLAgendaTheme;->ghostText:I

    invoke-virtual {v2, p1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 717
    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, -0x2

    const/high16 v4, 0x3f800000    # 1.0f

    invoke-direct {p1, v1, v3, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, v2, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 719
    new-instance p1, LSLAgendaPanel$9;

    invoke-direct {p1, p0}, LSLAgendaPanel$9;-><init>(LSLAgendaPanel;)V

    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-object v0
.end method

.method private buildInterviewEmptyRow(Landroid/content/Context;)Landroid/view/View;
    .locals 12

    .line 908
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x0

    .line 909
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v2, 0x10

    .line 910
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    const/high16 v2, 0x42840000    # 66.0f

    .line 911
    invoke-static {p1, v2}, LSLAgendaViews;->dp(Landroid/content/Context;F)I

    move-result v2

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setMinimumHeight(I)V

    const/high16 v2, 0x41600000    # 14.0f

    .line 913
    invoke-static {p1, v2}, LSLAgendaViews;->dp(Landroid/content/Context;F)I

    move-result v2

    const/high16 v3, 0x41200000    # 10.0f

    invoke-static {p1, v3}, LSLAgendaViews;->dp(Landroid/content/Context;F)I

    move-result v4

    const/high16 v5, 0x41800000    # 16.0f

    .line 914
    invoke-static {p1, v5}, LSLAgendaViews;->dp(Landroid/content/Context;F)I

    move-result v5

    invoke-static {p1, v3}, LSLAgendaViews;->dp(Landroid/content/Context;F)I

    move-result v3

    .line 912
    invoke-virtual {v0, v2, v4, v5, v3}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 915
    new-instance v2, LSLAgendaViews$GlassPillDrawable;

    iget-object v3, p0, LSLAgendaPanel;->theme:LSLAgendaTheme;

    iget-boolean v3, v3, LSLAgendaTheme;->isLight:Z

    invoke-direct {v2, p1, v3}, LSLAgendaViews$GlassPillDrawable;-><init>(Landroid/content/Context;Z)V

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 917
    new-instance v2, Landroid/widget/FrameLayout;

    invoke-direct {v2, p1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    const/high16 v3, 0x42380000    # 46.0f

    .line 918
    invoke-static {p1, v3}, LSLAgendaViews;->dp(Landroid/content/Context;F)I

    move-result v3

    .line 919
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v4, v3, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v3, 0x41400000    # 12.0f

    .line 920
    invoke-static {p1, v3}, LSLAgendaViews;->dp(Landroid/content/Context;F)I

    move-result v3

    invoke-virtual {v4, v3}, Landroid/widget/LinearLayout$LayoutParams;->setMarginEnd(I)V

    .line 922
    new-instance v3, LSLAgendaViews$InterviewAvatarView;

    .line 923
    iget-object v5, p0, LSLAgendaPanel;->theme:LSLAgendaTheme;

    iget-boolean v8, v5, LSLAgendaTheme;->isLight:Z

    const/4 v7, 0x0

    const/4 v9, 0x0

    const v10, -0x207484

    const/4 v11, 0x0

    move-object v5, v3

    move-object v6, p1

    .line 922
    invoke-direct/range {v5 .. v11}, LSLAgendaViews$InterviewAvatarView;-><init>(Landroid/content/Context;IZIIZ)V

    const/high16 v5, 0x42280000    # 42.0f

    .line 924
    invoke-static {p1, v5}, LSLAgendaViews;->dp(Landroid/content/Context;F)I

    move-result v5

    .line 925
    new-instance v6, Landroid/widget/FrameLayout$LayoutParams;

    const/16 v7, 0x11

    invoke-direct {v6, v5, v5, v7}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    invoke-virtual {v2, v3, v6}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 926
    invoke-virtual {v0, v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 928
    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v3, 0x1

    .line 929
    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 931
    new-instance v3, Landroid/widget/TextView;

    invoke-direct {v3, p1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const-string v4, "Import interviews from CSV..."

    .line 932
    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/4 v4, 0x2

    const/high16 v5, 0x41780000    # 15.5f

    .line 933
    invoke-virtual {v3, v4, v5}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 934
    iget-object v5, p0, LSLAgendaPanel;->theme:LSLAgendaTheme;

    iget-object v5, v5, LSLAgendaTheme;->fontMedium:Landroid/graphics/Typeface;

    invoke-virtual {v3, v5}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 935
    iget-object v5, p0, LSLAgendaPanel;->theme:LSLAgendaTheme;

    iget v5, v5, LSLAgendaTheme;->ghostText:I

    invoke-virtual {v3, v5}, Landroid/widget/TextView;->setTextColor(I)V

    .line 936
    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 938
    new-instance v3, Landroid/widget/TextView;

    invoke-direct {v3, p1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const-string v5, "Tap to import or use + to add"

    .line 939
    invoke-virtual {v3, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 v5, 0x41480000    # 12.5f

    .line 940
    invoke-virtual {v3, v4, v5}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 941
    iget-object v4, p0, LSLAgendaPanel;->theme:LSLAgendaTheme;

    iget-object v4, v4, LSLAgendaTheme;->fontMedium:Landroid/graphics/Typeface;

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 942
    iget-object v4, p0, LSLAgendaPanel;->theme:LSLAgendaTheme;

    iget v4, v4, LSLAgendaTheme;->textMuted:I

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setTextColor(I)V

    .line 943
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v5, -0x2

    invoke-direct {v4, v5, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v6, 0x40000000    # 2.0f

    .line 945
    invoke-static {p1, v6}, LSLAgendaViews;->dp(Landroid/content/Context;F)I

    move-result p1

    iput p1, v4, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 946
    invoke-virtual {v2, v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 948
    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-direct {p1, v1, v5, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, v2, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 950
    new-instance p1, LSLAgendaPanel$14;

    invoke-direct {p1, p0}, LSLAgendaPanel$14;-><init>(LSLAgendaPanel;)V

    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-object v0
.end method

.method private buildInterviewRow(Landroid/content/Context;LSLInterviewItem;Ljava/lang/String;)Landroid/view/View;
    .locals 22

    move-object/from16 v0, p0

    move-object/from16 v8, p1

    move-object/from16 v9, p2

    move-object/from16 v10, p3

    .line 961
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    .line 962
    invoke-virtual {v9, v1, v2}, LSLInterviewItem;->isFollowUpDue(J)Z

    move-result v11

    .line 963
    invoke-virtual/range {p2 .. p2}, LSLInterviewItem;->hasFollowUp()Z

    move-result v12

    .line 965
    new-instance v13, Landroid/widget/LinearLayout;

    invoke-direct {v13, v8}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v14, 0x0

    .line 966
    invoke-virtual {v13, v14}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v15, 0x10

    .line 967
    invoke-virtual {v13, v15}, Landroid/widget/LinearLayout;->setGravity(I)V

    const/high16 v1, 0x42880000    # 68.0f

    .line 968
    invoke-static {v8, v1}, LSLAgendaViews;->dp(Landroid/content/Context;F)I

    move-result v1

    invoke-virtual {v13, v1}, Landroid/widget/LinearLayout;->setMinimumHeight(I)V

    const/high16 v1, 0x41400000    # 12.0f

    .line 970
    invoke-static {v8, v1}, LSLAgendaViews;->dp(Landroid/content/Context;F)I

    move-result v2

    const/high16 v3, 0x41200000    # 10.0f

    invoke-static {v8, v3}, LSLAgendaViews;->dp(Landroid/content/Context;F)I

    move-result v4

    .line 971
    invoke-static {v8, v1}, LSLAgendaViews;->dp(Landroid/content/Context;F)I

    move-result v5

    invoke-static {v8, v3}, LSLAgendaViews;->dp(Landroid/content/Context;F)I

    move-result v3

    .line 969
    invoke-virtual {v13, v2, v4, v5, v3}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 972
    new-instance v2, LSLAgendaViews$GlassPillDrawable;

    iget-object v3, v0, LSLAgendaPanel;->theme:LSLAgendaTheme;

    iget-boolean v3, v3, LSLAgendaTheme;->isLight:Z

    invoke-direct {v2, v8, v3}, LSLAgendaViews$GlassPillDrawable;-><init>(Landroid/content/Context;Z)V

    invoke-virtual {v13, v2}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 973
    iget-boolean v2, v9, LSLInterviewItem;->completed:Z

    const/high16 v7, 0x3f800000    # 1.0f

    if-eqz v2, :cond_0

    const v2, 0x3f3851ec    # 0.72f

    goto :goto_0

    :cond_0
    move v2, v7

    :goto_0
    invoke-virtual {v13, v2}, Landroid/widget/LinearLayout;->setAlpha(F)V

    .line 976
    new-instance v6, Landroid/widget/FrameLayout;

    invoke-direct {v6, v8}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    const/high16 v2, 0x42400000    # 48.0f

    .line 977
    invoke-static {v8, v2}, LSLAgendaViews;->dp(Landroid/content/Context;F)I

    move-result v2

    .line 978
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v5, v2, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 979
    invoke-static {v8, v1}, LSLAgendaViews;->dp(Landroid/content/Context;F)I

    move-result v1

    invoke-virtual {v5, v1}, Landroid/widget/LinearLayout$LayoutParams;->setMarginEnd(I)V

    .line 982
    iget-boolean v1, v9, LSLInterviewItem;->completed:Z

    const v16, -0x1c57c5

    if-eqz v1, :cond_1

    const v1, -0xd73891

    :goto_1
    move/from16 v17, v1

    goto :goto_2

    :cond_1
    if-eqz v11, :cond_2

    const v1, -0x1ca2b1

    goto :goto_1

    :cond_2
    if-eqz v12, :cond_3

    move/from16 v17, v16

    goto :goto_2

    :cond_3
    const v1, -0x207484

    goto :goto_1

    .line 991
    :goto_2
    new-instance v4, LSLAgendaViews$InterviewAvatarView;

    const/4 v3, 0x0

    .line 992
    iget-object v1, v0, LSLAgendaPanel;->theme:LSLAgendaTheme;

    iget-boolean v2, v1, LSLAgendaTheme;->isLight:Z

    const/16 v18, 0x0

    const/16 v19, 0x1

    move-object v1, v4

    move/from16 v20, v2

    move-object/from16 v2, p1

    move-object v14, v4

    move/from16 v4, v20

    move-object v15, v5

    move/from16 v5, v18

    move-object/from16 v21, v6

    move/from16 v6, v17

    move/from16 v7, v19

    .line 991
    invoke-direct/range {v1 .. v7}, LSLAgendaViews$InterviewAvatarView;-><init>(Landroid/content/Context;IZIIZ)V

    const/high16 v1, 0x42300000    # 44.0f

    .line 993
    invoke-static {v8, v1}, LSLAgendaViews;->dp(Landroid/content/Context;F)I

    move-result v1

    .line 994
    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;

    const/16 v3, 0x11

    invoke-direct {v2, v1, v1, v3}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    move-object/from16 v1, v21

    invoke-virtual {v1, v14, v2}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 995
    iget-boolean v2, v9, LSLInterviewItem;->completed:Z

    if-eqz v2, :cond_4

    const-string v2, "Mark interview pending"

    goto :goto_3

    :cond_4
    const-string v2, "Mark interview done"

    :goto_3
    invoke-virtual {v1, v2}, Landroid/widget/FrameLayout;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 996
    new-instance v2, LSLAgendaPanel$15;

    invoke-direct {v2, v0, v9}, LSLAgendaPanel$15;-><init>(LSLAgendaPanel;LSLInterviewItem;)V

    invoke-virtual {v1, v2}, Landroid/widget/FrameLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1005
    invoke-virtual {v13, v1, v15}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1008
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, v8}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v2, 0x1

    .line 1009
    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1011
    new-instance v4, Landroid/widget/TextView;

    invoke-direct {v4, v8}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 1012
    invoke-virtual/range {p2 .. p2}, LSLInterviewItem;->displayCardNumber()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 v5, 0x41780000    # 15.5f

    const/4 v6, 0x2

    .line 1013
    invoke-virtual {v4, v6, v5}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 1014
    iget-object v5, v0, LSLAgendaPanel;->theme:LSLAgendaTheme;

    iget-object v5, v5, LSLAgendaTheme;->fontSemiBold:Landroid/graphics/Typeface;

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 1015
    invoke-virtual {v4, v2}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 1016
    sget-object v5, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 1017
    iget-boolean v5, v9, LSLInterviewItem;->completed:Z

    if-eqz v5, :cond_5

    .line 1018
    iget-object v5, v0, LSLAgendaPanel;->theme:LSLAgendaTheme;

    iget v5, v5, LSLAgendaTheme;->textMuted:I

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1019
    invoke-virtual {v4}, Landroid/widget/TextView;->getPaintFlags()I

    move-result v5

    const/16 v7, 0x10

    or-int/2addr v5, v7

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setPaintFlags(I)V

    goto :goto_4

    .line 1021
    :cond_5
    iget-object v5, v0, LSLAgendaPanel;->theme:LSLAgendaTheme;

    iget v5, v5, LSLAgendaTheme;->textPrimary:I

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1023
    :goto_4
    invoke-virtual {v1, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1026
    iget-object v4, v9, LSLInterviewItem;->dateKey:Ljava/lang/String;

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v4

    if-lez v4, :cond_6

    iget-object v4, v9, LSLInterviewItem;->dateKey:Ljava/lang/String;

    invoke-virtual {v4, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_6

    .line 1027
    iget-object v4, v0, LSLAgendaPanel;->fmtShortDate:Ljava/text/SimpleDateFormat;

    iget-object v5, v9, LSLInterviewItem;->dateKey:Ljava/lang/String;

    invoke-static {v5}, LSLAgendaStore;->parseDateKey(Ljava/lang/String;)Ljava/util/Calendar;

    move-result-object v5

    invoke-virtual {v5}, Ljava/util/Calendar;->getTime()Ljava/util/Date;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v4

    goto :goto_5

    :cond_6
    const-string v4, ""

    .line 1029
    :goto_5
    invoke-virtual {v9, v10, v4}, LSLInterviewItem;->displayCardTime(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 1030
    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v5

    const/high16 v7, 0x40000000    # 2.0f

    const/4 v10, -0x2

    if-lez v5, :cond_7

    .line 1031
    new-instance v5, Landroid/widget/TextView;

    invoke-direct {v5, v8}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 1032
    invoke-virtual {v5, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 v4, 0x41500000    # 13.0f

    .line 1033
    invoke-virtual {v5, v6, v4}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 1034
    iget-object v4, v0, LSLAgendaPanel;->theme:LSLAgendaTheme;

    iget-object v4, v4, LSLAgendaTheme;->fontMedium:Landroid/graphics/Typeface;

    invoke-virtual {v5, v4}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 1035
    iget-object v4, v0, LSLAgendaPanel;->theme:LSLAgendaTheme;

    iget v4, v4, LSLAgendaTheme;->textMuted:I

    invoke-virtual {v5, v4}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1036
    invoke-virtual {v5, v2}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 1037
    sget-object v2, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v5, v2}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 1038
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v4, -0x1

    invoke-direct {v2, v4, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 1040
    invoke-static {v8, v7}, LSLAgendaViews;->dp(Landroid/content/Context;F)I

    move-result v4

    iput v4, v2, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 1041
    invoke-virtual {v1, v5, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    :cond_7
    if-eqz v12, :cond_a

    .line 1045
    new-instance v2, Landroid/widget/TextView;

    invoke-direct {v2, v8}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    if-eqz v11, :cond_8

    const-string v4, "Follow-up due!"

    goto :goto_6

    .line 1046
    :cond_8
    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "Follow-up "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v5, v0, LSLAgendaPanel;->fmtTimeShort:Ljava/text/SimpleDateFormat;

    new-instance v14, Ljava/util/Date;

    iget-wide v7, v9, LSLInterviewItem;->followUpAtMs:J

    invoke-direct {v14, v7, v8}, Ljava/util/Date;-><init>(J)V

    invoke-virtual {v5, v14}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    :goto_6
    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 v4, 0x41300000    # 11.0f

    .line 1047
    invoke-virtual {v2, v6, v4}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 1048
    iget-object v4, v0, LSLAgendaPanel;->theme:LSLAgendaTheme;

    iget-object v4, v4, LSLAgendaTheme;->fontSemiBold:Landroid/graphics/Typeface;

    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    if-eqz v11, :cond_9

    .line 1049
    iget-object v4, v0, LSLAgendaPanel;->theme:LSLAgendaTheme;

    iget v4, v4, LSLAgendaTheme;->accentCoral:I

    goto :goto_7

    :cond_9
    move/from16 v4, v16

    :goto_7
    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1050
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v4, v10, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    move-object/from16 v5, p1

    const/high16 v6, 0x40000000    # 2.0f

    .line 1052
    invoke-static {v5, v6}, LSLAgendaViews;->dp(Landroid/content/Context;F)I

    move-result v6

    iput v6, v4, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 1053
    invoke-virtual {v1, v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    goto :goto_8

    :cond_a
    move-object v5, v8

    .line 1056
    :goto_8
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v4, 0x3f800000    # 1.0f

    const/4 v6, 0x0

    invoke-direct {v2, v6, v10, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v13, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1058
    iget-boolean v1, v9, LSLInterviewItem;->completed:Z

    const/high16 v2, 0x41e00000    # 28.0f

    const/high16 v4, 0x42080000    # 34.0f

    if-nez v1, :cond_10

    .line 1059
    new-instance v1, Landroid/widget/FrameLayout;

    invoke-direct {v1, v5}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 1060
    invoke-static {v5, v4}, LSLAgendaViews;->dp(Landroid/content/Context;F)I

    move-result v6

    .line 1061
    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v7, v6, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v6, 0x40c00000    # 6.0f

    .line 1062
    invoke-static {v5, v6}, LSLAgendaViews;->dp(Landroid/content/Context;F)I

    move-result v6

    invoke-virtual {v7, v6}, Landroid/widget/LinearLayout$LayoutParams;->setMarginStart(I)V

    if-eqz v12, :cond_c

    .line 1064
    iget-object v6, v0, LSLAgendaPanel;->theme:LSLAgendaTheme;

    iget-boolean v6, v6, LSLAgendaTheme;->isLight:Z

    if-eqz v6, :cond_b

    const v6, 0x24e3a83b

    goto :goto_9

    :cond_b
    const v6, 0x33e3a83b

    goto :goto_9

    .line 1065
    :cond_c
    iget-object v6, v0, LSLAgendaPanel;->theme:LSLAgendaTheme;

    iget-boolean v6, v6, LSLAgendaTheme;->isLight:Z

    if-eqz v6, :cond_d

    const/high16 v6, 0x10000000

    goto :goto_9

    :cond_d
    const v6, 0x14ffffff

    :goto_9
    if-eqz v11, :cond_e

    .line 1066
    iget-object v8, v0, LSLAgendaPanel;->theme:LSLAgendaTheme;

    iget v8, v8, LSLAgendaTheme;->accentCoral:I

    goto :goto_a

    :cond_e
    if-eqz v12, :cond_f

    move/from16 v8, v16

    goto :goto_a

    :cond_f
    iget-object v8, v0, LSLAgendaPanel;->theme:LSLAgendaTheme;

    iget v8, v8, LSLAgendaTheme;->textMuted:I

    .line 1067
    :goto_a
    new-instance v10, LSLAgendaViews$SnoozeClockView;

    invoke-direct {v10, v5, v6, v8}, LSLAgendaViews$SnoozeClockView;-><init>(Landroid/content/Context;II)V

    .line 1068
    invoke-static {v5, v2}, LSLAgendaViews;->dp(Landroid/content/Context;F)I

    move-result v6

    .line 1069
    new-instance v8, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v8, v6, v6, v3}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    invoke-virtual {v1, v10, v8}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1070
    new-instance v6, LSLAgendaPanel$16;

    invoke-direct {v6, v0, v9}, LSLAgendaPanel$16;-><init>(LSLAgendaPanel;LSLInterviewItem;)V

    invoke-virtual {v1, v6}, Landroid/widget/FrameLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1081
    invoke-virtual {v13, v1, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1084
    :cond_10
    new-instance v1, Landroid/widget/FrameLayout;

    invoke-direct {v1, v5}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 1085
    invoke-static {v5, v4}, LSLAgendaViews;->dp(Landroid/content/Context;F)I

    move-result v4

    .line 1086
    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v6, v4, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v4, 0x40800000    # 4.0f

    .line 1087
    invoke-static {v5, v4}, LSLAgendaViews;->dp(Landroid/content/Context;F)I

    move-result v4

    invoke-virtual {v6, v4}, Landroid/widget/LinearLayout$LayoutParams;->setMarginStart(I)V

    .line 1089
    iget-boolean v4, v9, LSLInterviewItem;->completed:Z

    if-eqz v4, :cond_12

    .line 1090
    iget-object v4, v0, LSLAgendaPanel;->theme:LSLAgendaTheme;

    iget-boolean v4, v4, LSLAgendaTheme;->isLight:Z

    if-eqz v4, :cond_11

    const/high16 v4, 0xc000000

    goto :goto_b

    :cond_11
    const v4, 0x10ffffff

    goto :goto_b

    .line 1091
    :cond_12
    iget-object v4, v0, LSLAgendaPanel;->theme:LSLAgendaTheme;

    iget-boolean v4, v4, LSLAgendaTheme;->isLight:Z

    if-eqz v4, :cond_13

    const v4, 0x1616a34a

    goto :goto_b

    :cond_13
    const v4, 0x2025d366

    .line 1092
    :goto_b
    iget-boolean v7, v9, LSLInterviewItem;->completed:Z

    if-eqz v7, :cond_14

    .line 1093
    iget-object v7, v0, LSLAgendaPanel;->theme:LSLAgendaTheme;

    iget v7, v7, LSLAgendaTheme;->textMuted:I

    goto :goto_c

    .line 1094
    :cond_14
    iget-object v7, v0, LSLAgendaPanel;->theme:LSLAgendaTheme;

    iget-boolean v7, v7, LSLAgendaTheme;->isLight:Z

    if-eqz v7, :cond_15

    const v7, -0xea7fc3

    goto :goto_c

    :cond_15
    const v7, -0xb52180

    .line 1095
    :goto_c
    new-instance v8, LSLAgendaViews$WhatsAppBusinessIconView;

    invoke-direct {v8, v5, v4, v7}, LSLAgendaViews$WhatsAppBusinessIconView;-><init>(Landroid/content/Context;II)V

    .line 1096
    invoke-static {v5, v2}, LSLAgendaViews;->dp(Landroid/content/Context;F)I

    move-result v2

    .line 1097
    new-instance v4, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v4, v2, v2, v3}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    invoke-virtual {v1, v8, v4}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const-string v2, "Open WhatsApp Business chat"

    .line 1098
    invoke-virtual {v1, v2}, Landroid/widget/FrameLayout;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 1099
    new-instance v2, LSLAgendaPanel$17;

    invoke-direct {v2, v0, v9}, LSLAgendaPanel$17;-><init>(LSLAgendaPanel;LSLInterviewItem;)V

    invoke-virtual {v1, v2}, Landroid/widget/FrameLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1109
    new-instance v2, LSLAgendaPanel$18;

    invoke-direct {v2, v0, v9}, LSLAgendaPanel$18;-><init>(LSLAgendaPanel;LSLInterviewItem;)V

    invoke-virtual {v1, v2}, Landroid/widget/FrameLayout;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    .line 1118
    invoke-virtual {v13, v1, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1120
    new-instance v1, LSLAgendaPanel$19;

    invoke-direct {v1, v0, v9}, LSLAgendaPanel$19;-><init>(LSLAgendaPanel;LSLInterviewItem;)V

    invoke-virtual {v13, v1}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-object v13
.end method

.method private buildItemRow(Landroid/content/Context;LSLAgendaItem;)Landroid/view/View;
    .locals 19

    move-object/from16 v0, p0

    move-object/from16 v8, p1

    move-object/from16 v9, p2

    .line 594
    new-instance v10, Landroid/widget/LinearLayout;

    invoke-direct {v10, v8}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v11, 0x0

    .line 595
    invoke-virtual {v10, v11}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v12, 0x10

    .line 596
    invoke-virtual {v10, v12}, Landroid/widget/LinearLayout;->setGravity(I)V

    const/high16 v1, 0x42700000    # 60.0f

    .line 597
    invoke-static {v8, v1}, LSLAgendaViews;->dp(Landroid/content/Context;F)I

    move-result v1

    invoke-virtual {v10, v1}, Landroid/widget/LinearLayout;->setMinimumHeight(I)V

    const/high16 v1, 0x41c00000    # 24.0f

    .line 599
    invoke-static {v8, v1}, LSLAgendaViews;->dp(Landroid/content/Context;F)I

    move-result v2

    const/high16 v3, 0x41600000    # 14.0f

    invoke-static {v8, v3}, LSLAgendaViews;->dp(Landroid/content/Context;F)I

    move-result v4

    .line 600
    invoke-static {v8, v1}, LSLAgendaViews;->dp(Landroid/content/Context;F)I

    move-result v1

    invoke-static {v8, v3}, LSLAgendaViews;->dp(Landroid/content/Context;F)I

    move-result v3

    .line 598
    invoke-virtual {v10, v2, v4, v1, v3}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 604
    iget v1, v9, LSLAgendaItem;->type:I

    const/4 v13, 0x1

    const/4 v14, 0x2

    if-nez v1, :cond_0

    .line 606
    iget-object v1, v0, LSLAgendaPanel;->theme:LSLAgendaTheme;

    iget v1, v1, LSLAgendaTheme;->sunAmber:I

    move v5, v1

    move v3, v11

    goto :goto_0

    .line 607
    :cond_0
    iget v1, v9, LSLAgendaItem;->type:I

    if-ne v1, v13, :cond_1

    .line 609
    iget-object v1, v0, LSLAgendaPanel;->theme:LSLAgendaTheme;

    iget v1, v1, LSLAgendaTheme;->calendarIconColor:I

    move v5, v1

    move v3, v13

    goto :goto_0

    .line 612
    :cond_1
    iget-object v1, v0, LSLAgendaPanel;->theme:LSLAgendaTheme;

    iget v1, v1, LSLAgendaTheme;->checkboxStroke:I

    move v5, v1

    move v3, v14

    .line 615
    :goto_0
    new-instance v15, Landroid/widget/FrameLayout;

    invoke-direct {v15, v8}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    const/high16 v1, 0x42000000    # 32.0f

    .line 616
    invoke-static {v8, v1}, LSLAgendaViews;->dp(Landroid/content/Context;F)I

    move-result v1

    .line 617
    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v7, v1, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v1, 0x40a00000    # 5.0f

    .line 618
    invoke-static {v8, v1}, LSLAgendaViews;->dp(Landroid/content/Context;F)I

    move-result v1

    neg-int v1, v1

    invoke-virtual {v7, v1}, Landroid/widget/LinearLayout$LayoutParams;->setMarginStart(I)V

    const/high16 v6, 0x41400000    # 12.0f

    .line 619
    invoke-static {v8, v6}, LSLAgendaViews;->dp(Landroid/content/Context;F)I

    move-result v1

    invoke-virtual {v7, v1}, Landroid/widget/LinearLayout$LayoutParams;->setMarginEnd(I)V

    .line 621
    new-instance v4, LSLAgendaViews$RowIconView;

    .line 622
    iget-boolean v2, v9, LSLAgendaItem;->completed:Z

    iget-object v1, v0, LSLAgendaPanel;->theme:LSLAgendaTheme;

    iget v1, v1, LSLAgendaTheme;->accentCoral:I

    iget-object v6, v0, LSLAgendaPanel;->theme:LSLAgendaTheme;

    iget v6, v6, LSLAgendaTheme;->sunAmber:I

    move/from16 v17, v1

    move-object v1, v4

    move/from16 v18, v2

    move-object/from16 v2, p1

    move-object v11, v4

    move/from16 v4, v18

    move/from16 v16, v6

    move/from16 v6, v17

    move-object v12, v7

    move/from16 v7, v16

    .line 621
    invoke-direct/range {v1 .. v7}, LSLAgendaViews$RowIconView;-><init>(Landroid/content/Context;IZIII)V

    const/high16 v1, 0x41b00000    # 22.0f

    .line 623
    invoke-static {v8, v1}, LSLAgendaViews;->dp(Landroid/content/Context;F)I

    move-result v1

    .line 624
    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;

    const/16 v3, 0x11

    invoke-direct {v2, v1, v1, v3}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    invoke-virtual {v15, v11, v2}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 626
    iget v1, v9, LSLAgendaItem;->type:I

    if-ne v1, v14, :cond_2

    iget-boolean v1, v9, LSLAgendaItem;->isSystemCalendar:Z

    if-nez v1, :cond_2

    .line 627
    new-instance v1, LSLAgendaPanel$7;

    invoke-direct {v1, v0, v9}, LSLAgendaPanel$7;-><init>(LSLAgendaPanel;LSLAgendaItem;)V

    invoke-virtual {v15, v1}, Landroid/widget/FrameLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 636
    :cond_2
    invoke-virtual {v10, v15, v12}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 638
    new-instance v1, Landroid/widget/TextView;

    invoke-direct {v1, v8}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 639
    iget-object v2, v9, LSLAgendaItem;->title:Ljava/lang/String;

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 v2, 0x41840000    # 16.5f

    .line 640
    invoke-virtual {v1, v14, v2}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 641
    iget-object v2, v0, LSLAgendaPanel;->theme:LSLAgendaTheme;

    iget-object v2, v2, LSLAgendaTheme;->fontSemiBold:Landroid/graphics/Typeface;

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 642
    invoke-virtual {v1, v13}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 643
    sget-object v2, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 644
    iget-boolean v2, v9, LSLAgendaItem;->completed:Z

    if-eqz v2, :cond_3

    .line 645
    iget-object v2, v0, LSLAgendaPanel;->theme:LSLAgendaTheme;

    iget v2, v2, LSLAgendaTheme;->textMuted:I

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 646
    invoke-virtual {v1}, Landroid/widget/TextView;->getPaintFlags()I

    move-result v2

    const/16 v3, 0x10

    or-int/2addr v2, v3

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setPaintFlags(I)V

    goto :goto_1

    .line 648
    :cond_3
    iget-object v2, v0, LSLAgendaPanel;->theme:LSLAgendaTheme;

    iget v2, v2, LSLAgendaTheme;->textPrimary:I

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 650
    :goto_1
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v3, 0x3f800000    # 1.0f

    const/4 v4, -0x2

    const/4 v5, 0x0

    invoke-direct {v2, v5, v4, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v10, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 652
    iget-object v1, v9, LSLAgendaItem;->overdueLabel:Ljava/lang/String;

    if-eqz v1, :cond_4

    iget-object v1, v9, LSLAgendaItem;->overdueLabel:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_4

    iget-boolean v1, v9, LSLAgendaItem;->completed:Z

    if-nez v1, :cond_4

    .line 653
    new-instance v1, Landroid/widget/TextView;

    invoke-direct {v1, v8}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 654
    iget-object v2, v9, LSLAgendaItem;->overdueLabel:Ljava/lang/String;

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 v2, 0x41480000    # 12.5f

    .line 655
    invoke-virtual {v1, v14, v2}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 656
    iget-object v2, v0, LSLAgendaPanel;->theme:LSLAgendaTheme;

    iget-object v2, v2, LSLAgendaTheme;->fontMedium:Landroid/graphics/Typeface;

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 657
    iget-object v2, v0, LSLAgendaPanel;->theme:LSLAgendaTheme;

    iget v2, v2, LSLAgendaTheme;->badgeText:I

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v2, 0x41200000    # 10.0f

    .line 658
    invoke-static {v8, v2}, LSLAgendaViews;->dp(Landroid/content/Context;F)I

    move-result v3

    const/high16 v5, 0x40800000    # 4.0f

    invoke-static {v8, v5}, LSLAgendaViews;->dp(Landroid/content/Context;F)I

    move-result v6

    .line 659
    invoke-static {v8, v2}, LSLAgendaViews;->dp(Landroid/content/Context;F)I

    move-result v2

    invoke-static {v8, v5}, LSLAgendaViews;->dp(Landroid/content/Context;F)I

    move-result v5

    .line 658
    invoke-virtual {v1, v3, v6, v2, v5}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 660
    iget-object v2, v0, LSLAgendaPanel;->theme:LSLAgendaTheme;

    iget v2, v2, LSLAgendaTheme;->badgeBg:I

    const/4 v3, 0x0

    const/high16 v5, 0x41000000    # 8.0f

    const/4 v6, 0x0

    invoke-static {v2, v6, v3, v5, v8}, LSLAgendaViews;->roundedRect(IIFFLandroid/content/Context;)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 661
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v2, v4, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v3, 0x41400000    # 12.0f

    .line 663
    invoke-static {v8, v3}, LSLAgendaViews;->dp(Landroid/content/Context;F)I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout$LayoutParams;->setMarginStart(I)V

    .line 664
    invoke-virtual {v10, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    goto :goto_2

    :cond_4
    const/high16 v3, 0x41400000    # 12.0f

    .line 665
    iget-object v1, v9, LSLAgendaItem;->timeText:Ljava/lang/String;

    if-eqz v1, :cond_5

    iget-object v1, v9, LSLAgendaItem;->timeText:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_5

    .line 666
    new-instance v1, Landroid/widget/TextView;

    invoke-direct {v1, v8}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 667
    iget-object v2, v9, LSLAgendaItem;->timeText:Ljava/lang/String;

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 v2, 0x41700000    # 15.0f

    .line 668
    invoke-virtual {v1, v14, v2}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 669
    iget-object v2, v0, LSLAgendaPanel;->theme:LSLAgendaTheme;

    iget-object v2, v2, LSLAgendaTheme;->fontMedium:Landroid/graphics/Typeface;

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 670
    iget-object v2, v0, LSLAgendaPanel;->theme:LSLAgendaTheme;

    iget v2, v2, LSLAgendaTheme;->textMuted:I

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 671
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v2, v4, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 673
    invoke-static {v8, v3}, LSLAgendaViews;->dp(Landroid/content/Context;F)I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout$LayoutParams;->setMarginStart(I)V

    .line 674
    invoke-virtual {v10, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 677
    :cond_5
    :goto_2
    new-instance v1, LSLAgendaPanel$8;

    invoke-direct {v1, v0, v9}, LSLAgendaPanel$8;-><init>(LSLAgendaPanel;LSLAgendaItem;)V

    invoke-virtual {v10, v1}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-object v10
.end method

.method private buildLayout(Landroid/content/Context;)V
    .locals 16

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    .line 136
    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v2, v0, LSLAgendaPanel;->rootColumn:Landroid/widget/LinearLayout;

    .line 137
    iget-object v2, v0, LSLAgendaPanel;->rootColumn:Landroid/widget/LinearLayout;

    const/4 v3, 0x1

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 138
    new-instance v2, Landroid/widget/RelativeLayout$LayoutParams;

    const/4 v4, -0x1

    invoke-direct {v2, v4, v4}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    .line 140
    iget-object v5, v0, LSLAgendaPanel;->rootColumn:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v5, v2}, LSLAgendaPanel;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 142
    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v5, 0x0

    .line 143
    invoke-virtual {v2, v5}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v6, 0x10

    .line 144
    invoke-virtual {v2, v6}, Landroid/widget/LinearLayout;->setGravity(I)V

    const/high16 v7, 0x41c00000    # 24.0f

    .line 146
    invoke-static {v1, v7}, LSLAgendaViews;->dp(Landroid/content/Context;F)I

    move-result v8

    const/high16 v9, 0x41900000    # 18.0f

    invoke-static {v1, v9}, LSLAgendaViews;->dp(Landroid/content/Context;F)I

    move-result v9

    .line 147
    invoke-static {v1, v7}, LSLAgendaViews;->dp(Landroid/content/Context;F)I

    move-result v7

    const/high16 v10, 0x41600000    # 14.0f

    invoke-static {v1, v10}, LSLAgendaViews;->dp(Landroid/content/Context;F)I

    move-result v11

    .line 145
    invoke-virtual {v2, v8, v9, v7, v11}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 149
    new-instance v7, Landroid/widget/LinearLayout;

    invoke-direct {v7, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 150
    invoke-virtual {v7, v5}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 151
    invoke-virtual {v7, v6}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 152
    new-instance v8, LSLAgendaPanel$2;

    invoke-direct {v8, v0}, LSLAgendaPanel$2;-><init>(LSLAgendaPanel;)V

    invoke-virtual {v7, v8}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 162
    new-instance v8, Landroid/widget/TextView;

    invoke-direct {v8, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v8, v0, LSLAgendaPanel;->dayTitleView:Landroid/widget/TextView;

    .line 163
    iget-object v8, v0, LSLAgendaPanel;->dayTitleView:Landroid/widget/TextView;

    const/4 v9, 0x2

    const/high16 v11, 0x42280000    # 42.0f

    invoke-virtual {v8, v9, v11}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 164
    iget-object v8, v0, LSLAgendaPanel;->dayTitleView:Landroid/widget/TextView;

    invoke-virtual {v8, v5}, Landroid/widget/TextView;->setIncludeFontPadding(Z)V

    .line 165
    iget-object v8, v0, LSLAgendaPanel;->dayTitleView:Landroid/widget/TextView;

    const v11, -0x430a3d71    # -0.03f

    invoke-virtual {v8, v11}, Landroid/widget/TextView;->setLetterSpacing(F)V

    .line 166
    iget-object v8, v0, LSLAgendaPanel;->dayTitleView:Landroid/widget/TextView;

    invoke-virtual {v7, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 168
    new-instance v8, LSLAgendaViews$RedDotView;

    iget-object v11, v0, LSLAgendaPanel;->theme:LSLAgendaTheme;

    iget v11, v11, LSLAgendaTheme;->accentCoral:I

    invoke-direct {v8, v1, v11}, LSLAgendaViews$RedDotView;-><init>(Landroid/content/Context;I)V

    iput-object v8, v0, LSLAgendaPanel;->redDotView:LSLAgendaViews$RedDotView;

    .line 169
    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v11, 0x41300000    # 11.0f

    .line 170
    invoke-static {v1, v11}, LSLAgendaViews;->dp(Landroid/content/Context;F)I

    move-result v12

    invoke-static {v1, v11}, LSLAgendaViews;->dp(Landroid/content/Context;F)I

    move-result v11

    .line 169
    invoke-direct {v8, v12, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v11, 0x41000000    # 8.0f

    .line 171
    invoke-static {v1, v11}, LSLAgendaViews;->dp(Landroid/content/Context;F)I

    move-result v12

    invoke-virtual {v8, v12}, Landroid/widget/LinearLayout$LayoutParams;->setMarginStart(I)V

    const/high16 v12, 0x40800000    # 4.0f

    .line 172
    invoke-static {v1, v12}, LSLAgendaViews;->dp(Landroid/content/Context;F)I

    move-result v12

    iput v12, v8, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 173
    iget-object v12, v0, LSLAgendaPanel;->redDotView:LSLAgendaViews$RedDotView;

    invoke-virtual {v7, v12, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 175
    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v12, 0x3f800000    # 1.0f

    const/4 v13, -0x2

    .line 176
    invoke-direct {v8, v5, v13, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 175
    invoke-virtual {v2, v7, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 178
    new-instance v7, Landroid/widget/LinearLayout;

    invoke-direct {v7, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 179
    invoke-virtual {v7, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const v8, 0x800015

    .line 180
    invoke-virtual {v7, v8}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 181
    new-instance v14, LSLAgendaPanel$3;

    invoke-direct {v14, v0}, LSLAgendaPanel$3;-><init>(LSLAgendaPanel;)V

    invoke-virtual {v7, v14}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 186
    new-instance v14, Landroid/widget/TextView;

    invoke-direct {v14, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v14, v0, LSLAgendaPanel;->monthDayView:Landroid/widget/TextView;

    .line 187
    iget-object v14, v0, LSLAgendaPanel;->monthDayView:Landroid/widget/TextView;

    const/high16 v15, 0x41840000    # 16.5f

    invoke-virtual {v14, v9, v15}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 188
    iget-object v14, v0, LSLAgendaPanel;->monthDayView:Landroid/widget/TextView;

    invoke-virtual {v14, v5}, Landroid/widget/TextView;->setIncludeFontPadding(Z)V

    .line 189
    iget-object v14, v0, LSLAgendaPanel;->monthDayView:Landroid/widget/TextView;

    const v15, 0x800005

    invoke-virtual {v14, v15}, Landroid/widget/TextView;->setGravity(I)V

    .line 190
    iget-object v14, v0, LSLAgendaPanel;->monthDayView:Landroid/widget/TextView;

    invoke-virtual {v7, v14}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 192
    new-instance v14, Landroid/widget/LinearLayout;

    invoke-direct {v14, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 193
    invoke-virtual {v14, v5}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 194
    invoke-virtual {v14, v8}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 195
    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v8, v13, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v12, 0x40400000    # 3.0f

    .line 197
    invoke-static {v1, v12}, LSLAgendaViews;->dp(Landroid/content/Context;F)I

    move-result v12

    iput v12, v8, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 199
    new-instance v12, LSLAgendaViews$ProgressRingView;

    invoke-direct {v12, v1}, LSLAgendaViews$ProgressRingView;-><init>(Landroid/content/Context;)V

    iput-object v12, v0, LSLAgendaPanel;->progressRingView:LSLAgendaViews$ProgressRingView;

    const/high16 v12, 0x41700000    # 15.0f

    .line 200
    invoke-static {v1, v12}, LSLAgendaViews;->dp(Landroid/content/Context;F)I

    move-result v12

    .line 201
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v3, v12, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v12, 0x40a00000    # 5.0f

    .line 202
    invoke-static {v1, v12}, LSLAgendaViews;->dp(Landroid/content/Context;F)I

    move-result v12

    invoke-virtual {v3, v12}, Landroid/widget/LinearLayout$LayoutParams;->setMarginEnd(I)V

    .line 203
    iget-object v12, v0, LSLAgendaPanel;->progressRingView:LSLAgendaViews$ProgressRingView;

    invoke-virtual {v14, v12, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 205
    new-instance v3, Landroid/widget/TextView;

    invoke-direct {v3, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v3, v0, LSLAgendaPanel;->progressLabelView:Landroid/widget/TextView;

    .line 206
    iget-object v3, v0, LSLAgendaPanel;->progressLabelView:Landroid/widget/TextView;

    const/high16 v12, 0x41400000    # 12.0f

    invoke-virtual {v3, v9, v12}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 207
    iget-object v3, v0, LSLAgendaPanel;->progressLabelView:Landroid/widget/TextView;

    invoke-virtual {v3, v5}, Landroid/widget/TextView;->setIncludeFontPadding(Z)V

    .line 208
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v3, v13, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 210
    invoke-static {v1, v11}, LSLAgendaViews;->dp(Landroid/content/Context;F)I

    move-result v11

    invoke-virtual {v3, v11}, Landroid/widget/LinearLayout$LayoutParams;->setMarginEnd(I)V

    .line 211
    iget-object v11, v0, LSLAgendaPanel;->progressLabelView:Landroid/widget/TextView;

    invoke-virtual {v14, v11, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 213
    new-instance v3, Landroid/widget/TextView;

    invoke-direct {v3, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v3, v0, LSLAgendaPanel;->yearView:Landroid/widget/TextView;

    .line 214
    iget-object v3, v0, LSLAgendaPanel;->yearView:Landroid/widget/TextView;

    const/high16 v11, 0x41780000    # 15.5f

    invoke-virtual {v3, v9, v11}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 215
    iget-object v3, v0, LSLAgendaPanel;->yearView:Landroid/widget/TextView;

    invoke-virtual {v3, v5}, Landroid/widget/TextView;->setIncludeFontPadding(Z)V

    .line 216
    iget-object v3, v0, LSLAgendaPanel;->yearView:Landroid/widget/TextView;

    invoke-virtual {v3, v15}, Landroid/widget/TextView;->setGravity(I)V

    .line 217
    iget-object v3, v0, LSLAgendaPanel;->yearView:Landroid/widget/TextView;

    invoke-virtual {v14, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 219
    invoke-virtual {v7, v14, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 220
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    .line 221
    invoke-direct {v3, v13, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 220
    invoke-virtual {v2, v7, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 222
    iget-object v3, v0, LSLAgendaPanel;->rootColumn:Landroid/widget/LinearLayout;

    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    .line 223
    invoke-direct {v7, v4, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 222
    invoke-virtual {v3, v2, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 225
    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v2, v0, LSLAgendaPanel;->weekStripRow:Landroid/widget/LinearLayout;

    .line 226
    iget-object v2, v0, LSLAgendaPanel;->weekStripRow:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v5}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 227
    iget-object v2, v0, LSLAgendaPanel;->weekStripRow:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v6}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 228
    iget-object v2, v0, LSLAgendaPanel;->weekStripRow:Landroid/widget/LinearLayout;

    .line 229
    invoke-static {v1, v10}, LSLAgendaViews;->dp(Landroid/content/Context;F)I

    move-result v3

    const/high16 v6, 0x40000000    # 2.0f

    invoke-static {v1, v6}, LSLAgendaViews;->dp(Landroid/content/Context;F)I

    move-result v6

    .line 230
    invoke-static {v1, v10}, LSLAgendaViews;->dp(Landroid/content/Context;F)I

    move-result v7

    invoke-static {v1, v10}, LSLAgendaViews;->dp(Landroid/content/Context;F)I

    move-result v8

    .line 228
    invoke-virtual {v2, v3, v6, v7, v8}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 231
    iget-object v2, v0, LSLAgendaPanel;->rootColumn:Landroid/widget/LinearLayout;

    iget-object v3, v0, LSLAgendaPanel;->weekStripRow:Landroid/widget/LinearLayout;

    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    .line 232
    invoke-direct {v6, v4, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 231
    invoke-virtual {v2, v3, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 234
    invoke-direct/range {p0 .. p1}, LSLAgendaPanel;->createDivider(Landroid/content/Context;)LSLAgendaViews$DottedDividerView;

    move-result-object v2

    iput-object v2, v0, LSLAgendaPanel;->weekDivider:LSLAgendaViews$DottedDividerView;

    .line 235
    iget-object v2, v0, LSLAgendaPanel;->rootColumn:Landroid/widget/LinearLayout;

    iget-object v3, v0, LSLAgendaPanel;->weekDivider:LSLAgendaViews$DottedDividerView;

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 237
    new-instance v2, Landroid/widget/ScrollView;

    invoke-direct {v2, v1}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    iput-object v2, v0, LSLAgendaPanel;->scrollView:Landroid/widget/ScrollView;

    .line 238
    iget-object v2, v0, LSLAgendaPanel;->scrollView:Landroid/widget/ScrollView;

    const/4 v3, 0x1

    invoke-virtual {v2, v3}, Landroid/widget/ScrollView;->setFillViewport(Z)V

    .line 239
    iget-object v2, v0, LSLAgendaPanel;->scrollView:Landroid/widget/ScrollView;

    invoke-virtual {v2, v5}, Landroid/widget/ScrollView;->setVerticalScrollBarEnabled(Z)V

    .line 240
    iget-object v2, v0, LSLAgendaPanel;->scrollView:Landroid/widget/ScrollView;

    invoke-virtual {v2, v9}, Landroid/widget/ScrollView;->setOverScrollMode(I)V

    .line 242
    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v2, v0, LSLAgendaPanel;->listContainer:Landroid/widget/LinearLayout;

    .line 243
    iget-object v1, v0, LSLAgendaPanel;->listContainer:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 244
    iget-object v1, v0, LSLAgendaPanel;->scrollView:Landroid/widget/ScrollView;

    iget-object v2, v0, LSLAgendaPanel;->listContainer:Landroid/widget/LinearLayout;

    new-instance v3, Landroid/widget/FrameLayout$LayoutParams;

    .line 245
    invoke-direct {v3, v4, v13}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    .line 244
    invoke-virtual {v1, v2, v3}, Landroid/widget/ScrollView;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 247
    iget-object v1, v0, LSLAgendaPanel;->rootColumn:Landroid/widget/LinearLayout;

    iget-object v2, v0, LSLAgendaPanel;->scrollView:Landroid/widget/ScrollView;

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v6, 0x3f800000    # 1.0f

    .line 248
    invoke-direct {v3, v4, v5, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 247
    invoke-virtual {v1, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 250
    invoke-direct/range {p0 .. p0}, LSLAgendaPanel;->applyInsetsPadding()V

    return-void
.end method

.method private buildPrayerBar(Landroid/content/Context;)Landroid/view/View;
    .locals 10

    .line 544
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v0

    .line 546
    iget-object v1, p0, LSLAgendaPanel;->store:LSLAgendaStore;

    invoke-virtual {v1}, LSLAgendaStore;->getPrayerLat()D

    move-result-wide v1

    iget-object v3, p0, LSLAgendaPanel;->store:LSLAgendaStore;

    invoke-virtual {v3}, LSLAgendaStore;->getPrayerLng()D

    move-result-wide v3

    iget-object v5, p0, LSLAgendaPanel;->store:LSLAgendaStore;

    invoke-virtual {v5}, LSLAgendaStore;->isPrayerHanafi()Z

    move-result v5

    iget-object v6, p0, LSLAgendaPanel;->store:LSLAgendaStore;

    invoke-virtual {v6}, LSLAgendaStore;->getPrayerMethod()I

    move-result v6

    .line 545
    invoke-static/range {v0 .. v6}, LSLPrayerCalc;->computeFor(Ljava/util/Calendar;DDZI)LSLPrayerCalc$DayTimes;

    move-result-object v0

    .line 548
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v2, 0x0

    .line 549
    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v3, 0x10

    .line 550
    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->setGravity(I)V

    const/high16 v3, 0x41c00000    # 24.0f

    .line 552
    invoke-static {p1, v3}, LSLAgendaViews;->dp(Landroid/content/Context;F)I

    move-result v4

    const/high16 v5, 0x41400000    # 12.0f

    invoke-static {p1, v5}, LSLAgendaViews;->dp(Landroid/content/Context;F)I

    move-result v6

    .line 553
    invoke-static {p1, v3}, LSLAgendaViews;->dp(Landroid/content/Context;F)I

    move-result v3

    invoke-static {p1, v5}, LSLAgendaViews;->dp(Landroid/content/Context;F)I

    move-result v7

    .line 551
    invoke-virtual {v1, v4, v6, v3, v7}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 555
    new-instance v3, LSLAgendaViews$CrescentIconView;

    const v4, -0x1c57c5

    invoke-direct {v3, p1, v4}, LSLAgendaViews$CrescentIconView;-><init>(Landroid/content/Context;I)V

    const/high16 v4, 0x41980000    # 19.0f

    .line 556
    invoke-static {p1, v4}, LSLAgendaViews;->dp(Landroid/content/Context;F)I

    move-result v4

    .line 557
    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v6, v4, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v4, 0x41200000    # 10.0f

    .line 558
    invoke-static {p1, v4}, LSLAgendaViews;->dp(Landroid/content/Context;F)I

    move-result v7

    invoke-virtual {v6, v7}, Landroid/widget/LinearLayout$LayoutParams;->setMarginEnd(I)V

    .line 559
    invoke-virtual {v1, v3, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 561
    new-instance v3, Landroid/widget/TextView;

    invoke-direct {v3, p1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 562
    new-instance v6, Ljava/lang/StringBuilder;

    iget-object v7, v0, LSLPrayerCalc$DayTimes;->nextName:Ljava/lang/String;

    invoke-static {v7}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v7

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v7, "  \u2022  "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v7, v0, LSLPrayerCalc$DayTimes;->nextMinutes:I

    invoke-static {v7}, LSLPrayerCalc;->formatMinutes(I)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v3, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/4 v6, 0x2

    const/high16 v7, 0x41680000    # 14.5f

    .line 563
    invoke-virtual {v3, v6, v7}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 564
    iget-object v7, p0, LSLAgendaPanel;->theme:LSLAgendaTheme;

    iget-object v7, v7, LSLAgendaTheme;->fontSemiBold:Landroid/graphics/Typeface;

    invoke-virtual {v3, v7}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 565
    iget-object v7, p0, LSLAgendaPanel;->theme:LSLAgendaTheme;

    iget v7, v7, LSLAgendaTheme;->textPrimary:I

    invoke-virtual {v3, v7}, Landroid/widget/TextView;->setTextColor(I)V

    .line 566
    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v8, -0x2

    const/high16 v9, 0x3f800000    # 1.0f

    invoke-direct {v7, v2, v8, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v1, v3, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 568
    new-instance v3, Landroid/widget/TextView;

    invoke-direct {v3, p1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 569
    iget v0, v0, LSLPrayerCalc$DayTimes;->minsRemaining:I

    invoke-static {v0}, LSLPrayerCalc;->formatCountdown(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 570
    invoke-virtual {v3, v6, v5}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 571
    iget-object v0, p0, LSLAgendaPanel;->theme:LSLAgendaTheme;

    iget-object v0, v0, LSLAgendaTheme;->fontSemiBold:Landroid/graphics/Typeface;

    invoke-virtual {v3, v0}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 572
    iget-object v0, p0, LSLAgendaPanel;->theme:LSLAgendaTheme;

    iget-boolean v0, v0, LSLAgendaTheme;->isLight:Z

    if-eqz v0, :cond_0

    const v0, -0x598ff0

    goto :goto_0

    :cond_0
    const v0, -0xa36ac

    :goto_0
    invoke-virtual {v3, v0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 573
    invoke-static {p1, v4}, LSLAgendaViews;->dp(Landroid/content/Context;F)I

    move-result v0

    const/high16 v5, 0x40800000    # 4.0f

    invoke-static {p1, v5}, LSLAgendaViews;->dp(Landroid/content/Context;F)I

    move-result v6

    .line 574
    invoke-static {p1, v4}, LSLAgendaViews;->dp(Landroid/content/Context;F)I

    move-result v4

    invoke-static {p1, v5}, LSLAgendaViews;->dp(Landroid/content/Context;F)I

    move-result v5

    .line 573
    invoke-virtual {v3, v0, v6, v4, v5}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 576
    iget-object v0, p0, LSLAgendaPanel;->theme:LSLAgendaTheme;

    iget-boolean v0, v0, LSLAgendaTheme;->isLight:Z

    if-eqz v0, :cond_1

    const v0, 0x1fe3a83b

    goto :goto_1

    :cond_1
    const v0, 0x2be3a83b

    :goto_1
    const/4 v4, 0x0

    const/high16 v5, 0x41100000    # 9.0f

    .line 575
    invoke-static {v0, v2, v4, v5, p1}, LSLAgendaViews;->roundedRect(IIFFLandroid/content/Context;)Landroid/graphics/drawable/GradientDrawable;

    move-result-object p1

    invoke-virtual {v3, p1}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 577
    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 579
    new-instance p1, LSLAgendaPanel$6;

    invoke-direct {p1, p0}, LSLAgendaPanel$6;-><init>(LSLAgendaPanel;)V

    invoke-virtual {v1, p1}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-object v1
.end method

.method private buildUtilityFooter(Landroid/content/Context;)Landroid/view/View;
    .locals 5

    .line 1299
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x0

    .line 1300
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v1, 0x11

    .line 1301
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setGravity(I)V

    const/high16 v1, 0x41a00000    # 20.0f

    .line 1303
    invoke-static {p1, v1}, LSLAgendaViews;->dp(Landroid/content/Context;F)I

    move-result v2

    const/high16 v3, 0x41900000    # 18.0f

    invoke-static {p1, v3}, LSLAgendaViews;->dp(Landroid/content/Context;F)I

    move-result v3

    .line 1304
    invoke-static {p1, v1}, LSLAgendaViews;->dp(Landroid/content/Context;F)I

    move-result v1

    const/high16 v4, 0x41400000    # 12.0f

    invoke-static {p1, v4}, LSLAgendaViews;->dp(Landroid/content/Context;F)I

    move-result v4

    .line 1302
    invoke-virtual {v0, v2, v3, v1, v4}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 1306
    iget-object v1, p0, LSLAgendaPanel;->theme:LSLAgendaTheme;

    iget v1, v1, LSLAgendaTheme;->textMuted:I

    const-string v2, "Sync Calendar"

    invoke-direct {p0, p1, v2, v1}, LSLAgendaPanel;->makeFooterLink(Landroid/content/Context;Ljava/lang/String;I)Landroid/widget/TextView;

    move-result-object p1

    .line 1307
    new-instance v1, LSLAgendaPanel$24;

    invoke-direct {v1, p0}, LSLAgendaPanel$24;-><init>(LSLAgendaPanel;)V

    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1311
    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    return-object v0
.end method

.method private createDivider(Landroid/content/Context;)LSLAgendaViews$DottedDividerView;
    .locals 4

    .line 254
    new-instance v0, LSLAgendaViews$DottedDividerView;

    iget-object v1, p0, LSLAgendaPanel;->theme:LSLAgendaTheme;

    iget v1, v1, LSLAgendaTheme;->dividerDot:I

    invoke-direct {v0, p1, v1}, LSLAgendaViews$DottedDividerView;-><init>(Landroid/content/Context;I)V

    .line 255
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v2, 0x40000000    # 2.0f

    .line 256
    invoke-static {p1, v2}, LSLAgendaViews;->dp(Landroid/content/Context;F)I

    move-result v2

    const/4 v3, -0x1

    .line 255
    invoke-direct {v1, v3, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v2, 0x41c00000    # 24.0f

    .line 257
    invoke-static {p1, v2}, LSLAgendaViews;->dp(Landroid/content/Context;F)I

    move-result p1

    .line 258
    invoke-virtual {v1, p1}, Landroid/widget/LinearLayout$LayoutParams;->setMarginStart(I)V

    .line 259
    invoke-virtual {v1, p1}, Landroid/widget/LinearLayout$LayoutParams;->setMarginEnd(I)V

    .line 260
    invoke-virtual {v0, v1}, LSLAgendaViews$DottedDividerView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    return-object v0
.end method

.method private exportBackupToUri(Landroid/net/Uri;)V
    .locals 2

    .line 1377
    iget-object v0, p0, LSLAgendaPanel;->store:LSLAgendaStore;

    invoke-virtual {v0}, LSLAgendaStore;->exportFullBackupJson()Ljava/lang/String;

    move-result-object v0

    .line 1378
    invoke-virtual {p0}, LSLAgendaPanel;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1, p1, v0}, LSLInterviewHelper;->writeTextToUri(Landroid/content/Context;Landroid/net/Uri;Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 1380
    iget-object v0, p0, LSLAgendaPanel;->store:LSLAgendaStore;

    invoke-virtual {v0}, LSLAgendaStore;->markBackupDoneNow()V

    .line 1381
    invoke-direct {p0}, LSLAgendaPanel;->renderList()V

    .line 1383
    :cond_0
    invoke-virtual {p0}, LSLAgendaPanel;->getContext()Landroid/content/Context;

    move-result-object v0

    if-eqz p1, :cond_1

    const-string p1, "Backup saved successfully!"

    goto :goto_0

    :cond_1
    const-string p1, "Failed to save backup"

    :goto_0
    const/4 v1, 0x0

    invoke-static {v0, p1, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    return-void
.end method

.method private findActivity()Landroid/app/Activity;
    .locals 2

    .line 1517
    invoke-virtual {p0}, LSLAgendaPanel;->getContext()Landroid/content/Context;

    move-result-object v0

    .line 1518
    :goto_0
    instance-of v1, v0, Landroid/content/ContextWrapper;

    if-nez v1, :cond_0

    const/4 v0, 0x0

    return-object v0

    .line 1519
    :cond_0
    instance-of v1, v0, Landroid/app/Activity;

    if-eqz v1, :cond_1

    check-cast v0, Landroid/app/Activity;

    return-object v0

    .line 1520
    :cond_1
    check-cast v0, Landroid/content/ContextWrapper;

    invoke-virtual {v0}, Landroid/content/ContextWrapper;->getBaseContext()Landroid/content/Context;

    move-result-object v0

    goto :goto_0
.end method

.method private importBackupFromUri(Landroid/net/Uri;)V
    .locals 2

    .line 1387
    invoke-virtual {p0}, LSLAgendaPanel;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0, p1}, LSLInterviewHelper;->readCsvFromUri(Landroid/content/Context;Landroid/net/Uri;)Ljava/lang/String;

    move-result-object p1

    .line 1388
    iget-object v0, p0, LSLAgendaPanel;->store:LSLAgendaStore;

    invoke-virtual {v0, p1}, LSLAgendaStore;->importFullBackupJson(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-nez p1, :cond_0

    .line 1390
    invoke-virtual {p0}, LSLAgendaPanel;->getContext()Landroid/content/Context;

    move-result-object p1

    const/4 v0, 0x0

    const-string v1, "Invalid backup JSON file"

    invoke-static {p1, v1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    return-void

    .line 1393
    :cond_0
    invoke-virtual {p0}, LSLAgendaPanel;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, LSLAnimSpeed;->init(Landroid/content/Context;)V

    .line 1394
    invoke-virtual {p0}, LSLAgendaPanel;->getContext()Landroid/content/Context;

    move-result-object v0

    iget-object v1, p0, LSLAgendaPanel;->store:LSLAgendaStore;

    invoke-static {v0, v1}, LSLReminderEngine;->syncAllAlarms(Landroid/content/Context;LSLAgendaStore;)V

    const/4 v0, 0x1

    .line 1395
    iput-boolean v0, p0, LSLAgendaPanel;->showAllInterviews:Z

    .line 1396
    invoke-direct {p0}, LSLAgendaPanel;->renderAll()V

    .line 1397
    invoke-virtual {p0}, LSLAgendaPanel;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    return-void
.end method

.method private importCsvFromUri(Landroid/net/Uri;)V
    .locals 6

    .line 1352
    invoke-virtual {p0}, LSLAgendaPanel;->getContext()Landroid/content/Context;

    move-result-object v0

    .line 1353
    invoke-static {v0, p1}, LSLInterviewHelper;->readCsvFromUri(Landroid/content/Context;Landroid/net/Uri;)Ljava/lang/String;

    move-result-object p1

    const/4 v1, 0x0

    if-nez p1, :cond_0

    const-string p1, "Please select a valid CSV or text file"

    .line 1355
    invoke-static {v0, p1, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    return-void

    .line 1358
    :cond_0
    iget-object v2, p0, LSLAgendaPanel;->store:LSLAgendaStore;

    invoke-virtual {v2}, LSLAgendaStore;->getDefaultCountryCode()Ljava/lang/String;

    move-result-object v2

    const-string v3, ""

    invoke-static {p1, v2, v3}, LSLInterviewCsv;->parse(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/util/List;

    move-result-object p1

    .line 1359
    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_1

    const-string p1, "No phone numbers found in CSV"

    .line 1360
    invoke-static {v0, p1, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    return-void

    .line 1363
    :cond_1
    iget-object v2, p0, LSLAgendaPanel;->store:LSLAgendaStore;

    iget-object v4, p0, LSLAgendaPanel;->csvReplaceMode:[Z

    aget-boolean v4, v4, v1

    invoke-virtual {v2, p1, v4}, LSLAgendaStore;->importInterviews(Ljava/util/List;Z)I

    move-result v2

    .line 1364
    iget-object v4, p0, LSLAgendaPanel;->store:LSLAgendaStore;

    invoke-static {v0, v4}, LSLReminderEngine;->syncAllAlarms(Landroid/content/Context;LSLAgendaStore;)V

    .line 1365
    invoke-direct {p0}, LSLAgendaPanel;->findActivity()Landroid/app/Activity;

    move-result-object v4

    if-eqz v4, :cond_2

    .line 1366
    invoke-static {v4}, LSLReminderEngine;->requestNotificationPermissionIfNeeded(Landroid/app/Activity;)V

    :cond_2
    const/4 v4, 0x1

    .line 1367
    iput-boolean v4, p0, LSLAgendaPanel;->showAllInterviews:Z

    .line 1368
    invoke-direct {p0}, LSLAgendaPanel;->renderList()V

    if-lez v2, :cond_4

    .line 1370
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v5, "Imported "

    invoke-direct {p1, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, " interview"

    invoke-virtual {p1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-ne v2, v4, :cond_3

    goto :goto_0

    :cond_3
    const-string v3, "s"

    :goto_0
    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    goto :goto_1

    .line 1372
    :cond_4
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "All "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " interviews already in list"

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    :goto_1
    return-void
.end method

.method private makeFooterLink(Landroid/content/Context;Ljava/lang/String;I)Landroid/widget/TextView;
    .locals 3

    .line 1316
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 1317
    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/4 p2, 0x2

    const/high16 v1, 0x41480000    # 12.5f

    .line 1318
    invoke-virtual {v0, p2, v1}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 1319
    iget-object p2, p0, LSLAgendaPanel;->theme:LSLAgendaTheme;

    iget-object p2, p2, LSLAgendaTheme;->fontMedium:Landroid/graphics/Typeface;

    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 1320
    invoke-virtual {v0, p3}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 p2, 0x40c00000    # 6.0f

    .line 1321
    invoke-static {p1, p2}, LSLAgendaViews;->dp(Landroid/content/Context;F)I

    move-result p3

    invoke-static {p1, p2}, LSLAgendaViews;->dp(Landroid/content/Context;F)I

    move-result v1

    .line 1322
    invoke-static {p1, p2}, LSLAgendaViews;->dp(Landroid/content/Context;F)I

    move-result v2

    invoke-static {p1, p2}, LSLAgendaViews;->dp(Landroid/content/Context;F)I

    move-result p1

    .line 1321
    invoke-virtual {v0, p3, v1, v2, p1}, Landroid/widget/TextView;->setPadding(IIII)V

    return-object v0
.end method

.method private makeInterviewPillLp(Landroid/content/Context;Z)Landroid/widget/LinearLayout$LayoutParams;
    .locals 3

    .line 897
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x1

    const/4 v2, -0x2

    invoke-direct {v0, v1, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v1, 0x41800000    # 16.0f

    .line 899
    invoke-static {p1, v1}, LSLAgendaViews;->dp(Landroid/content/Context;F)I

    move-result v1

    .line 900
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout$LayoutParams;->setMarginStart(I)V

    .line 901
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout$LayoutParams;->setMarginEnd(I)V

    if-eqz p2, :cond_0

    const/high16 p2, 0x40800000    # 4.0f

    .line 902
    invoke-static {p1, p2}, LSLAgendaViews;->dp(Landroid/content/Context;F)I

    move-result p2

    goto :goto_0

    :cond_0
    const/4 p2, 0x0

    :goto_0
    iput p2, v0, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    const/high16 p2, 0x41200000    # 10.0f

    .line 903
    invoke-static {p1, p2}, LSLAgendaViews;->dp(Landroid/content/Context;F)I

    move-result p1

    iput p1, v0, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    return-object v0
.end method

.method private static normalizeMidnight(Ljava/util/Calendar;)V
    .locals 2

    const/4 v0, 0x0

    const/16 v1, 0xb

    .line 91
    invoke-virtual {p0, v1, v0}, Ljava/util/Calendar;->set(II)V

    const/16 v1, 0xc

    .line 92
    invoke-virtual {p0, v1, v0}, Ljava/util/Calendar;->set(II)V

    const/16 v1, 0xd

    .line 93
    invoke-virtual {p0, v1, v0}, Ljava/util/Calendar;->set(II)V

    const/16 v1, 0xe

    .line 94
    invoke-virtual {p0, v1, v0}, Ljava/util/Calendar;->set(II)V

    return-void
.end method

.method private openCalendarEvent(J)V
    .locals 1

    .line 1536
    :try_start_0
    sget-object v0, Landroid/provider/CalendarContract$Events;->CONTENT_URI:Landroid/net/Uri;

    invoke-static {v0, p1, p2}, Landroid/content/ContentUris;->withAppendedId(Landroid/net/Uri;J)Landroid/net/Uri;

    move-result-object p1

    .line 1537
    new-instance p2, Landroid/content/Intent;

    const-string v0, "android.intent.action.VIEW"

    invoke-direct {p2, v0}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Landroid/content/Intent;->setData(Landroid/net/Uri;)Landroid/content/Intent;

    move-result-object p1

    const/high16 p2, 0x10000000

    .line 1538
    invoke-virtual {p1, p2}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 1539
    invoke-virtual {p0}, LSLAgendaPanel;->getContext()Landroid/content/Context;

    move-result-object p2

    invoke-virtual {p2, p1}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method

.method private openCountdownDialog()V
    .locals 16

    move-object/from16 v0, p0

    .line 1401
    invoke-direct/range {p0 .. p0}, LSLAgendaPanel;->findActivity()Landroid/app/Activity;

    move-result-object v1

    if-eqz v1, :cond_0

    invoke-direct/range {p0 .. p0}, LSLAgendaPanel;->findActivity()Landroid/app/Activity;

    move-result-object v1

    goto :goto_0

    :cond_0
    invoke-virtual/range {p0 .. p0}, LSLAgendaPanel;->getContext()Landroid/content/Context;

    move-result-object v1

    .line 1402
    :goto_0
    iget-object v2, v0, LSLAgendaPanel;->store:LSLAgendaStore;

    invoke-virtual {v2}, LSLAgendaStore;->isCustomCountdownEnabled()Z

    move-result v2

    .line 1404
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v3

    .line 1405
    invoke-static {v3}, LSLAgendaPanel;->normalizeMidnight(Ljava/util/Calendar;)V

    const/4 v4, 0x0

    const/4 v5, 0x1

    if-eqz v2, :cond_1

    .line 1406
    iget-object v6, v0, LSLAgendaPanel;->store:LSLAgendaStore;

    invoke-virtual {v6}, LSLAgendaStore;->getCustomCountdownTargetKey()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/String;->length()I

    move-result v6

    if-lez v6, :cond_1

    .line 1407
    iget-object v3, v0, LSLAgendaPanel;->store:LSLAgendaStore;

    invoke-virtual {v3}, LSLAgendaStore;->getCustomCountdownTargetKey()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, LSLAgendaStore;->parseDateKey(Ljava/lang/String;)Ljava/util/Calendar;

    move-result-object v3

    goto :goto_1

    .line 1409
    :cond_1
    invoke-virtual {v3, v5}, Ljava/util/Calendar;->get(I)I

    move-result v6

    add-int/2addr v6, v5

    invoke-virtual {v3, v6, v4, v5}, Ljava/util/Calendar;->set(III)V

    .line 1411
    :goto_1
    invoke-virtual {v3}, Ljava/util/Calendar;->clone()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/Calendar;

    .line 1413
    new-instance v6, Landroid/widget/LinearLayout;

    invoke-direct {v6, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1414
    invoke-virtual {v6, v5}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/high16 v7, 0x41b00000    # 22.0f

    .line 1415
    invoke-static {v1, v7}, LSLAgendaViews;->dp(Landroid/content/Context;F)I

    move-result v7

    const/high16 v8, 0x41900000    # 18.0f

    .line 1416
    invoke-static {v1, v8}, LSLAgendaViews;->dp(Landroid/content/Context;F)I

    move-result v9

    invoke-virtual {v6, v7, v7, v7, v9}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 1417
    iget-object v7, v0, LSLAgendaPanel;->theme:LSLAgendaTheme;

    iget v7, v7, LSLAgendaTheme;->dialogSurfaceBg:I

    iget-object v9, v0, LSLAgendaPanel;->theme:LSLAgendaTheme;

    iget v9, v9, LSLAgendaTheme;->dialogStroke:I

    const/high16 v10, 0x3f800000    # 1.0f

    const/high16 v11, 0x41a00000    # 20.0f

    invoke-static {v7, v9, v10, v11, v1}, LSLAgendaViews;->roundedRect(IIFFLandroid/content/Context;)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v7

    invoke-virtual {v6, v7}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1419
    new-instance v7, Landroid/widget/TextView;

    invoke-direct {v7, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const-string v9, "Day countdown"

    .line 1420
    invoke-virtual {v7, v9}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 v9, 0x41980000    # 19.0f

    const/4 v12, 0x2

    .line 1421
    invoke-virtual {v7, v12, v9}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 1422
    iget-object v9, v0, LSLAgendaPanel;->theme:LSLAgendaTheme;

    iget-object v9, v9, LSLAgendaTheme;->fontBold:Landroid/graphics/Typeface;

    invoke-virtual {v7, v9}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 1423
    iget-object v9, v0, LSLAgendaPanel;->theme:LSLAgendaTheme;

    iget v9, v9, LSLAgendaTheme;->textPrimary:I

    invoke-virtual {v7, v9}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1424
    invoke-virtual {v6, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1426
    iget-object v7, v0, LSLAgendaPanel;->theme:LSLAgendaTheme;

    if-eqz v2, :cond_2

    .line 1427
    iget-object v9, v0, LSLAgendaPanel;->store:LSLAgendaStore;

    invoke-virtual {v9}, LSLAgendaStore;->getCustomCountdownTitle()Ljava/lang/String;

    move-result-object v9

    goto :goto_2

    :cond_2
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-virtual {v3, v5}, Ljava/util/Calendar;->get(I)I

    move-result v13

    invoke-static {v13}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v13

    invoke-direct {v9, v13}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v13, " countdown"

    invoke-virtual {v9, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    :goto_2
    const/16 v13, 0x4001

    const-string v14, "Label (e.g. 2027 countdown)"

    .line 1426
    invoke-static {v1, v7, v14, v9, v13}, LSLInterviewHelper;->makeField(Landroid/content/Context;LSLAgendaTheme;Ljava/lang/String;Ljava/lang/String;I)Landroid/widget/EditText;

    move-result-object v7

    const/high16 v9, 0x41600000    # 14.0f

    .line 1429
    invoke-static {v6, v7, v1, v9}, LSLInterviewHelper;->addTopMargin(Landroid/widget/LinearLayout;Landroid/view/View;Landroid/content/Context;F)V

    .line 1431
    new-instance v13, Landroid/widget/TextView;

    invoke-direct {v13, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const/high16 v14, 0x41680000    # 14.5f

    .line 1432
    invoke-virtual {v13, v12, v14}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 1433
    iget-object v15, v0, LSLAgendaPanel;->theme:LSLAgendaTheme;

    iget-object v15, v15, LSLAgendaTheme;->fontMedium:Landroid/graphics/Typeface;

    invoke-virtual {v13, v15}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 1434
    iget-object v15, v0, LSLAgendaPanel;->theme:LSLAgendaTheme;

    iget v15, v15, LSLAgendaTheme;->textSecondary:I

    invoke-virtual {v13, v15}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1435
    invoke-static {v1, v9}, LSLAgendaViews;->dp(Landroid/content/Context;F)I

    move-result v15

    const/high16 v8, 0x41400000    # 12.0f

    invoke-static {v1, v8}, LSLAgendaViews;->dp(Landroid/content/Context;F)I

    move-result v11

    .line 1436
    invoke-static {v1, v9}, LSLAgendaViews;->dp(Landroid/content/Context;F)I

    move-result v14

    invoke-static {v1, v8}, LSLAgendaViews;->dp(Landroid/content/Context;F)I

    move-result v10

    .line 1435
    invoke-virtual {v13, v15, v11, v14, v10}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 1437
    iget-object v10, v0, LSLAgendaPanel;->theme:LSLAgendaTheme;

    iget v10, v10, LSLAgendaTheme;->dialogInputBg:I

    const/4 v11, 0x0

    invoke-static {v10, v4, v11, v8, v1}, LSLAgendaViews;->roundedRect(IIFFLandroid/content/Context;)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v10

    invoke-virtual {v13, v10}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1438
    new-instance v10, Ljava/lang/StringBuilder;

    const-string v14, "Target date: "

    invoke-direct {v10, v14}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v14, v0, LSLAgendaPanel;->fmtUntilDate:Ljava/text/SimpleDateFormat;

    invoke-virtual {v3}, Ljava/util/Calendar;->getTime()Ljava/util/Date;

    move-result-object v15

    invoke-virtual {v14, v15}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v10, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v14, " "

    invoke-virtual {v10, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v5}, Ljava/util/Calendar;->get(I)I

    move-result v5

    invoke-virtual {v10, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v13, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1439
    new-instance v5, LSLAgendaPanel$27;

    invoke-direct {v5, v0, v1, v3, v13}, LSLAgendaPanel$27;-><init>(LSLAgendaPanel;Landroid/content/Context;Ljava/util/Calendar;Landroid/widget/TextView;)V

    invoke-virtual {v13, v5}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1452
    invoke-static {v6, v13, v1, v8}, LSLInterviewHelper;->addTopMargin(Landroid/widget/LinearLayout;Landroid/view/View;Landroid/content/Context;F)V

    .line 1454
    new-instance v5, Landroid/widget/LinearLayout;

    invoke-direct {v5, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1455
    invoke-virtual {v5, v4}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const v10, 0x800015

    .line 1456
    invoke-virtual {v5, v10}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 1457
    new-instance v10, Landroid/app/AlertDialog$Builder;

    invoke-direct {v10, v1}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    invoke-virtual {v10, v6}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    move-result-object v10

    invoke-virtual {v10}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object v10

    const v13, -0x1c57c5

    const/4 v14, -0x2

    const/high16 v15, 0x41200000    # 10.0f

    if-eqz v2, :cond_3

    .line 1460
    new-instance v2, Landroid/widget/TextView;

    invoke-direct {v2, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const-string v11, "New Year"

    .line 1461
    invoke-virtual {v2, v11}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1462
    invoke-virtual {v2, v12, v9}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 1463
    iget-object v11, v0, LSLAgendaPanel;->theme:LSLAgendaTheme;

    iget-object v11, v11, LSLAgendaTheme;->fontSemiBold:Landroid/graphics/Typeface;

    invoke-virtual {v2, v11}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 1464
    invoke-virtual {v2, v13}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v11, 0x40800000    # 4.0f

    .line 1465
    invoke-static {v1, v11}, LSLAgendaViews;->dp(Landroid/content/Context;F)I

    move-result v11

    invoke-static {v1, v15}, LSLAgendaViews;->dp(Landroid/content/Context;F)I

    move-result v13

    .line 1466
    invoke-static {v1, v8}, LSLAgendaViews;->dp(Landroid/content/Context;F)I

    move-result v9

    invoke-static {v1, v15}, LSLAgendaViews;->dp(Landroid/content/Context;F)I

    move-result v8

    .line 1465
    invoke-virtual {v2, v11, v13, v9, v8}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 1467
    new-instance v8, LSLAgendaPanel$28;

    invoke-direct {v8, v0, v10}, LSLAgendaPanel$28;-><init>(LSLAgendaPanel;Landroid/app/AlertDialog;)V

    invoke-virtual {v2, v8}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1475
    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v9, 0x3f800000    # 1.0f

    invoke-direct {v8, v4, v14, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v5, v2, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1478
    :cond_3
    new-instance v2, Landroid/widget/TextView;

    invoke-direct {v2, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const-string v8, "Cancel"

    .line 1479
    invoke-virtual {v2, v8}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 v8, 0x41680000    # 14.5f

    .line 1480
    invoke-virtual {v2, v12, v8}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 1481
    iget-object v8, v0, LSLAgendaPanel;->theme:LSLAgendaTheme;

    iget-object v8, v8, LSLAgendaTheme;->fontMedium:Landroid/graphics/Typeface;

    invoke-virtual {v2, v8}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 1482
    iget-object v8, v0, LSLAgendaPanel;->theme:LSLAgendaTheme;

    iget v8, v8, LSLAgendaTheme;->textSecondary:I

    invoke-virtual {v2, v8}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v8, 0x41600000    # 14.0f

    .line 1483
    invoke-static {v1, v8}, LSLAgendaViews;->dp(Landroid/content/Context;F)I

    move-result v9

    invoke-static {v1, v15}, LSLAgendaViews;->dp(Landroid/content/Context;F)I

    move-result v11

    .line 1484
    invoke-static {v1, v8}, LSLAgendaViews;->dp(Landroid/content/Context;F)I

    move-result v8

    invoke-static {v1, v15}, LSLAgendaViews;->dp(Landroid/content/Context;F)I

    move-result v13

    .line 1483
    invoke-virtual {v2, v9, v11, v8, v13}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 1485
    new-instance v8, LSLAgendaPanel$29;

    invoke-direct {v8, v0, v10}, LSLAgendaPanel$29;-><init>(LSLAgendaPanel;Landroid/app/AlertDialog;)V

    invoke-virtual {v2, v8}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1489
    invoke-virtual {v5, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1491
    new-instance v2, Landroid/widget/TextView;

    invoke-direct {v2, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const-string v8, "Save"

    .line 1492
    invoke-virtual {v2, v8}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 v8, 0x41680000    # 14.5f

    .line 1493
    invoke-virtual {v2, v12, v8}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 1494
    iget-object v8, v0, LSLAgendaPanel;->theme:LSLAgendaTheme;

    iget-object v8, v8, LSLAgendaTheme;->fontBold:Landroid/graphics/Typeface;

    invoke-virtual {v2, v8}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    const/4 v8, -0x1

    .line 1495
    invoke-virtual {v2, v8}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v8, 0x41a00000    # 20.0f

    .line 1496
    invoke-static {v1, v8}, LSLAgendaViews;->dp(Landroid/content/Context;F)I

    move-result v9

    invoke-static {v1, v15}, LSLAgendaViews;->dp(Landroid/content/Context;F)I

    move-result v11

    .line 1497
    invoke-static {v1, v8}, LSLAgendaViews;->dp(Landroid/content/Context;F)I

    move-result v8

    invoke-static {v1, v15}, LSLAgendaViews;->dp(Landroid/content/Context;F)I

    move-result v12

    .line 1496
    invoke-virtual {v2, v9, v11, v8, v12}, Landroid/widget/TextView;->setPadding(IIII)V

    const v8, -0x1c57c5

    const/4 v9, 0x0

    const/high16 v11, 0x41400000    # 12.0f

    .line 1498
    invoke-static {v8, v4, v9, v11, v1}, LSLAgendaViews;->roundedRect(IIFFLandroid/content/Context;)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v4

    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1499
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v4, v14, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v8, 0x41000000    # 8.0f

    .line 1501
    invoke-static {v1, v8}, LSLAgendaViews;->dp(Landroid/content/Context;F)I

    move-result v8

    invoke-virtual {v4, v8}, Landroid/widget/LinearLayout$LayoutParams;->setMarginStart(I)V

    .line 1502
    new-instance v8, LSLAgendaPanel$30;

    invoke-direct {v8, v0, v7, v3, v10}, LSLAgendaPanel$30;-><init>(LSLAgendaPanel;Landroid/widget/EditText;Ljava/util/Calendar;Landroid/app/AlertDialog;)V

    invoke-virtual {v2, v8}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1510
    invoke-virtual {v5, v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const/high16 v2, 0x41900000    # 18.0f

    .line 1511
    invoke-static {v6, v5, v1, v2}, LSLInterviewHelper;->addTopMargin(Landroid/widget/LinearLayout;Landroid/view/View;Landroid/content/Context;F)V

    .line 1513
    invoke-static {v10}, LSLInterviewHelper;->showTransparentDialog(Landroid/app/AlertDialog;)V

    return-void
.end method

.method private openCsvImportFlow()V
    .locals 7

    .line 1327
    invoke-direct {p0}, LSLAgendaPanel;->findActivity()Landroid/app/Activity;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-direct {p0}, LSLAgendaPanel;->findActivity()Landroid/app/Activity;

    move-result-object v0

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, LSLAgendaPanel;->getContext()Landroid/content/Context;

    move-result-object v0

    :goto_0
    move-object v1, v0

    .line 1329
    iget-object v2, p0, LSLAgendaPanel;->theme:LSLAgendaTheme;

    iget-object v3, p0, LSLAgendaPanel;->store:LSLAgendaStore;

    iget-object v4, p0, LSLAgendaPanel;->csvReplaceMode:[Z

    .line 1330
    new-instance v5, LSLAgendaPanel$25;

    invoke-direct {v5, p0}, LSLAgendaPanel$25;-><init>(LSLAgendaPanel;)V

    .line 1341
    new-instance v6, LSLAgendaPanel$26;

    invoke-direct {v6, p0}, LSLAgendaPanel$26;-><init>(LSLAgendaPanel;)V

    .line 1328
    invoke-static/range {v1 .. v6}, LSLInterviewHelper;->openCsvImportDialog(Landroid/content/Context;LSLAgendaTheme;LSLAgendaStore;[ZLjava/lang/Runnable;Ljava/lang/Runnable;)V

    return-void
.end method

.method private openDatePicker()V
    .locals 7

    .line 1544
    invoke-direct {p0}, LSLAgendaPanel;->findActivity()Landroid/app/Activity;

    move-result-object v0

    if-nez v0, :cond_0

    .line 1545
    invoke-virtual {p0}, LSLAgendaPanel;->getContext()Landroid/content/Context;

    move-result-object v0

    :cond_0
    move-object v2, v0

    .line 1547
    :try_start_0
    new-instance v0, Landroid/app/DatePickerDialog;

    .line 1549
    new-instance v3, LSLAgendaPanel$31;

    invoke-direct {v3, p0}, LSLAgendaPanel$31;-><init>(LSLAgendaPanel;)V

    .line 1559
    iget-object v1, p0, LSLAgendaPanel;->selectedDate:Ljava/util/Calendar;

    const/4 v4, 0x1

    invoke-virtual {v1, v4}, Ljava/util/Calendar;->get(I)I

    move-result v4

    .line 1560
    iget-object v1, p0, LSLAgendaPanel;->selectedDate:Ljava/util/Calendar;

    const/4 v5, 0x2

    invoke-virtual {v1, v5}, Ljava/util/Calendar;->get(I)I

    move-result v5

    .line 1561
    iget-object v1, p0, LSLAgendaPanel;->selectedDate:Ljava/util/Calendar;

    const/4 v6, 0x5

    invoke-virtual {v1, v6}, Ljava/util/Calendar;->get(I)I

    move-result v6

    move-object v1, v0

    .line 1547
    invoke-direct/range {v1 .. v6}, Landroid/app/DatePickerDialog;-><init>(Landroid/content/Context;Landroid/app/DatePickerDialog$OnDateSetListener;III)V

    .line 1562
    invoke-virtual {v0}, Landroid/app/DatePickerDialog;->show()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method

.method private openEditDialog(LSLAgendaItem;)V
    .locals 25

    move-object/from16 v8, p0

    move-object/from16 v6, p1

    .line 1567
    invoke-direct/range {p0 .. p0}, LSLAgendaPanel;->findActivity()Landroid/app/Activity;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-direct/range {p0 .. p0}, LSLAgendaPanel;->findActivity()Landroid/app/Activity;

    move-result-object v0

    goto :goto_0

    :cond_0
    invoke-virtual/range {p0 .. p0}, LSLAgendaPanel;->getContext()Landroid/content/Context;

    move-result-object v0

    :goto_0
    move-object v9, v0

    const/4 v0, 0x1

    const/4 v7, 0x0

    if-eqz v6, :cond_1

    move v10, v0

    goto :goto_1

    :cond_1
    move v10, v7

    :goto_1
    new-array v11, v0, [I

    const/4 v12, 0x2

    if-eqz v10, :cond_2

    .line 1570
    iget v1, v6, LSLAgendaItem;->type:I

    goto :goto_2

    :cond_2
    move v1, v12

    :goto_2
    aput v1, v11, v7

    new-array v13, v0, [Ljava/lang/String;

    const-string v1, ""

    if-eqz v10, :cond_3

    .line 1571
    iget-object v2, v6, LSLAgendaItem;->timeText:Ljava/lang/String;

    goto :goto_3

    :cond_3
    move-object v2, v1

    :goto_3
    aput-object v2, v13, v7

    .line 1573
    new-instance v14, Landroid/widget/LinearLayout;

    invoke-direct {v14, v9}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1574
    invoke-virtual {v14, v0}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/high16 v2, 0x41b00000    # 22.0f

    .line 1575
    invoke-static {v9, v2}, LSLAgendaViews;->dp(Landroid/content/Context;F)I

    move-result v2

    const/high16 v15, 0x41900000    # 18.0f

    .line 1576
    invoke-static {v9, v15}, LSLAgendaViews;->dp(Landroid/content/Context;F)I

    move-result v3

    invoke-virtual {v14, v2, v2, v2, v3}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 1577
    iget-object v2, v8, LSLAgendaPanel;->theme:LSLAgendaTheme;

    iget v2, v2, LSLAgendaTheme;->dialogSurfaceBg:I

    iget-object v3, v8, LSLAgendaPanel;->theme:LSLAgendaTheme;

    iget v3, v3, LSLAgendaTheme;->dialogStroke:I

    const/high16 v5, 0x41a00000    # 20.0f

    const/high16 v4, 0x3f800000    # 1.0f

    invoke-static {v2, v3, v4, v5, v9}, LSLAgendaViews;->roundedRect(IIFFLandroid/content/Context;)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v2

    invoke-virtual {v14, v2}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1579
    new-instance v2, Landroid/widget/TextView;

    invoke-direct {v2, v9}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    if-eqz v10, :cond_4

    const-string v3, "Edit item"

    goto :goto_4

    :cond_4
    const-string v3, "New item"

    .line 1580
    :goto_4
    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 v3, 0x41980000    # 19.0f

    .line 1581
    invoke-virtual {v2, v12, v3}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 1582
    iget-object v3, v8, LSLAgendaPanel;->theme:LSLAgendaTheme;

    iget-object v3, v3, LSLAgendaTheme;->fontBold:Landroid/graphics/Typeface;

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 1583
    iget-object v3, v8, LSLAgendaPanel;->theme:LSLAgendaTheme;

    iget v3, v3, LSLAgendaTheme;->textPrimary:I

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1584
    invoke-virtual {v14, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1586
    iget-object v2, v8, LSLAgendaPanel;->theme:LSLAgendaTheme;

    if-eqz v10, :cond_5

    .line 1587
    iget-object v1, v6, LSLAgendaItem;->title:Ljava/lang/String;

    :cond_5
    const/16 v3, 0x4001

    const-string v4, "Task or event title"

    .line 1586
    invoke-static {v9, v2, v4, v1, v3}, LSLInterviewHelper;->makeField(Landroid/content/Context;LSLAgendaTheme;Ljava/lang/String;Ljava/lang/String;I)Landroid/widget/EditText;

    move-result-object v4

    const/high16 v3, 0x41600000    # 14.0f

    .line 1588
    invoke-static {v14, v4, v9, v3}, LSLInterviewHelper;->addTopMargin(Landroid/widget/LinearLayout;Landroid/view/View;Landroid/content/Context;F)V

    .line 1590
    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, v9}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1591
    invoke-virtual {v2, v7}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/4 v1, 0x3

    new-array v15, v1, [Landroid/widget/TextView;

    const-string v3, "Task"

    const-string v5, "Routine"

    const-string v0, "Event"

    .line 1593
    filled-new-array {v3, v5, v0}, [Ljava/lang/String;

    move-result-object v20

    new-array v5, v1, [I

    aput v12, v5, v7

    const/4 v0, 0x1

    aput v0, v5, v12

    .line 1596
    new-instance v19, LSLAgendaPanel$32;

    move-object/from16 v0, v19

    move v3, v1

    move-object/from16 v1, p0

    move-object v12, v2

    move-object v2, v11

    move v7, v3

    move-object v3, v5

    move-object/from16 v16, v4

    move-object v4, v15

    move-object/from16 v18, v5

    move-object v5, v9

    invoke-direct/range {v0 .. v5}, LSLAgendaPanel$32;-><init>(LSLAgendaPanel;[I[I[Landroid/widget/TextView;Landroid/content/Context;)V

    const/4 v5, 0x0

    :goto_5
    const/high16 v0, 0x41580000    # 13.5f

    const/4 v3, -0x2

    if-lt v5, v7, :cond_8

    .line 1628
    invoke-interface/range {v19 .. v19}, Ljava/lang/Runnable;->run()V

    const/high16 v2, 0x41600000    # 14.0f

    .line 1629
    invoke-static {v14, v12, v9, v2}, LSLInterviewHelper;->addTopMargin(Landroid/widget/LinearLayout;Landroid/view/View;Landroid/content/Context;F)V

    .line 1631
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, v9}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v5, 0x0

    .line 1632
    invoke-virtual {v1, v5}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v5, 0x10

    .line 1633
    invoke-virtual {v1, v5}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 1635
    new-instance v5, Landroid/widget/TextView;

    invoke-direct {v5, v9}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const/4 v7, 0x2

    .line 1636
    invoke-virtual {v5, v7, v2}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 1637
    iget-object v7, v8, LSLAgendaPanel;->theme:LSLAgendaTheme;

    iget-object v7, v7, LSLAgendaTheme;->fontMedium:Landroid/graphics/Typeface;

    invoke-virtual {v5, v7}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 1638
    iget-object v7, v8, LSLAgendaPanel;->theme:LSLAgendaTheme;

    iget v7, v7, LSLAgendaTheme;->textSecondary:I

    invoke-virtual {v5, v7}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1639
    invoke-static {v9, v2}, LSLAgendaViews;->dp(Landroid/content/Context;F)I

    move-result v7

    const/high16 v12, 0x41200000    # 10.0f

    invoke-static {v9, v12}, LSLAgendaViews;->dp(Landroid/content/Context;F)I

    move-result v15

    .line 1640
    invoke-static {v9, v2}, LSLAgendaViews;->dp(Landroid/content/Context;F)I

    move-result v4

    invoke-static {v9, v12}, LSLAgendaViews;->dp(Landroid/content/Context;F)I

    move-result v2

    .line 1639
    invoke-virtual {v5, v7, v15, v4, v2}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 1641
    iget-object v2, v8, LSLAgendaPanel;->theme:LSLAgendaTheme;

    iget v2, v2, LSLAgendaTheme;->dialogInputBg:I

    const/4 v4, 0x0

    const/4 v7, 0x0

    invoke-static {v2, v7, v4, v12, v9}, LSLAgendaViews;->roundedRect(IIFFLandroid/content/Context;)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v2

    invoke-virtual {v5, v2}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1642
    aget-object v2, v13, v7

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    if-lez v2, :cond_6

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v4, "Time: "

    invoke-direct {v2, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    aget-object v4, v13, v7

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    goto :goto_6

    :cond_6
    const-string v2, "Add time (optional)"

    :goto_6
    invoke-virtual {v5, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1643
    new-instance v2, LSLAgendaPanel$34;

    invoke-direct {v2, v8, v13, v9, v5}, LSLAgendaPanel$34;-><init>(LSLAgendaPanel;[Ljava/lang/String;Landroid/content/Context;Landroid/widget/TextView;)V

    invoke-virtual {v5, v2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1663
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v4, 0x3f800000    # 1.0f

    invoke-direct {v2, v7, v3, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v1, v5, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1665
    new-instance v2, Landroid/widget/TextView;

    invoke-direct {v2, v9}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const-string v7, "Clear"

    .line 1666
    invoke-virtual {v2, v7}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/4 v7, 0x2

    .line 1667
    invoke-virtual {v2, v7, v0}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 1668
    iget-object v0, v8, LSLAgendaPanel;->theme:LSLAgendaTheme;

    iget-object v0, v0, LSLAgendaTheme;->fontMedium:Landroid/graphics/Typeface;

    invoke-virtual {v2, v0}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 1669
    iget-object v0, v8, LSLAgendaPanel;->theme:LSLAgendaTheme;

    iget v0, v0, LSLAgendaTheme;->textMuted:I

    invoke-virtual {v2, v0}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v0, 0x41400000    # 12.0f

    .line 1670
    invoke-static {v9, v0}, LSLAgendaViews;->dp(Landroid/content/Context;F)I

    move-result v7

    invoke-static {v9, v12}, LSLAgendaViews;->dp(Landroid/content/Context;F)I

    move-result v15

    const/high16 v3, 0x41000000    # 8.0f

    .line 1671
    invoke-static {v9, v3}, LSLAgendaViews;->dp(Landroid/content/Context;F)I

    move-result v4

    invoke-static {v9, v12}, LSLAgendaViews;->dp(Landroid/content/Context;F)I

    move-result v3

    .line 1670
    invoke-virtual {v2, v7, v15, v4, v3}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 1672
    new-instance v3, LSLAgendaPanel$35;

    invoke-direct {v3, v8, v13, v5}, LSLAgendaPanel$35;-><init>(LSLAgendaPanel;[Ljava/lang/String;Landroid/widget/TextView;)V

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1679
    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1680
    invoke-static {v14, v1, v9, v0}, LSLInterviewHelper;->addTopMargin(Landroid/widget/LinearLayout;Landroid/view/View;Landroid/content/Context;F)V

    .line 1682
    new-instance v15, Landroid/widget/LinearLayout;

    invoke-direct {v15, v9}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x0

    .line 1683
    invoke-virtual {v15, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const v1, 0x800015

    .line 1684
    invoke-virtual {v15, v1}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 1685
    new-instance v1, Landroid/app/AlertDialog$Builder;

    invoke-direct {v1, v9}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    invoke-virtual {v1, v14}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    invoke-virtual {v1}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object v7

    const/high16 v1, 0x41680000    # 14.5f

    if-eqz v10, :cond_7

    .line 1688
    new-instance v2, Landroid/widget/TextView;

    invoke-direct {v2, v9}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const-string v3, "Delete"

    .line 1689
    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/4 v3, 0x2

    .line 1690
    invoke-virtual {v2, v3, v1}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 1691
    iget-object v3, v8, LSLAgendaPanel;->theme:LSLAgendaTheme;

    iget-object v3, v3, LSLAgendaTheme;->fontSemiBold:Landroid/graphics/Typeface;

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 1692
    iget-object v3, v8, LSLAgendaPanel;->theme:LSLAgendaTheme;

    iget v3, v3, LSLAgendaTheme;->accentCoral:I

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v3, 0x40800000    # 4.0f

    .line 1693
    invoke-static {v9, v3}, LSLAgendaViews;->dp(Landroid/content/Context;F)I

    move-result v3

    invoke-static {v9, v12}, LSLAgendaViews;->dp(Landroid/content/Context;F)I

    move-result v4

    const/high16 v5, 0x41600000    # 14.0f

    .line 1694
    invoke-static {v9, v5}, LSLAgendaViews;->dp(Landroid/content/Context;F)I

    move-result v0

    invoke-static {v9, v12}, LSLAgendaViews;->dp(Landroid/content/Context;F)I

    move-result v5

    .line 1693
    invoke-virtual {v2, v3, v4, v0, v5}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 1695
    new-instance v0, LSLAgendaPanel$36;

    invoke-direct {v0, v8, v6, v7}, LSLAgendaPanel$36;-><init>(LSLAgendaPanel;LSLAgendaItem;Landroid/app/AlertDialog;)V

    invoke-virtual {v2, v0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1703
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, -0x2

    const/high16 v4, 0x3f800000    # 1.0f

    const/4 v5, 0x0

    invoke-direct {v0, v5, v3, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v15, v2, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1706
    :cond_7
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, v9}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const-string v2, "Cancel"

    .line 1707
    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/4 v2, 0x2

    .line 1708
    invoke-virtual {v0, v2, v1}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 1709
    iget-object v2, v8, LSLAgendaPanel;->theme:LSLAgendaTheme;

    iget-object v2, v2, LSLAgendaTheme;->fontMedium:Landroid/graphics/Typeface;

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 1710
    iget-object v2, v8, LSLAgendaPanel;->theme:LSLAgendaTheme;

    iget v2, v2, LSLAgendaTheme;->textSecondary:I

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v2, 0x41600000    # 14.0f

    .line 1711
    invoke-static {v9, v2}, LSLAgendaViews;->dp(Landroid/content/Context;F)I

    move-result v3

    invoke-static {v9, v12}, LSLAgendaViews;->dp(Landroid/content/Context;F)I

    move-result v4

    .line 1712
    invoke-static {v9, v2}, LSLAgendaViews;->dp(Landroid/content/Context;F)I

    move-result v2

    invoke-static {v9, v12}, LSLAgendaViews;->dp(Landroid/content/Context;F)I

    move-result v5

    .line 1711
    invoke-virtual {v0, v3, v4, v2, v5}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 1713
    new-instance v2, LSLAgendaPanel$37;

    invoke-direct {v2, v8, v7}, LSLAgendaPanel$37;-><init>(LSLAgendaPanel;Landroid/app/AlertDialog;)V

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1717
    invoke-virtual {v15, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1719
    new-instance v5, Landroid/widget/TextView;

    invoke-direct {v5, v9}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const-string v0, "Save"

    .line 1720
    invoke-virtual {v5, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/4 v0, 0x2

    .line 1721
    invoke-virtual {v5, v0, v1}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 1722
    iget-object v0, v8, LSLAgendaPanel;->theme:LSLAgendaTheme;

    iget-object v0, v0, LSLAgendaTheme;->fontBold:Landroid/graphics/Typeface;

    invoke-virtual {v5, v0}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    const/4 v0, -0x1

    .line 1723
    invoke-virtual {v5, v0}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v3, 0x41a00000    # 20.0f

    .line 1724
    invoke-static {v9, v3}, LSLAgendaViews;->dp(Landroid/content/Context;F)I

    move-result v0

    invoke-static {v9, v12}, LSLAgendaViews;->dp(Landroid/content/Context;F)I

    move-result v1

    .line 1725
    invoke-static {v9, v3}, LSLAgendaViews;->dp(Landroid/content/Context;F)I

    move-result v2

    invoke-static {v9, v12}, LSLAgendaViews;->dp(Landroid/content/Context;F)I

    move-result v3

    .line 1724
    invoke-virtual {v5, v0, v1, v2, v3}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 1726
    iget-object v0, v8, LSLAgendaPanel;->theme:LSLAgendaTheme;

    iget v0, v0, LSLAgendaTheme;->accentCoral:I

    const/4 v1, 0x0

    const/high16 v2, 0x41400000    # 12.0f

    const/4 v3, 0x0

    invoke-static {v0, v3, v1, v2, v9}, LSLAgendaViews;->roundedRect(IIFFLandroid/content/Context;)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v0

    invoke-virtual {v5, v0}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1727
    new-instance v12, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x2

    invoke-direct {v12, v1, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v0, 0x41000000    # 8.0f

    .line 1729
    invoke-static {v9, v0}, LSLAgendaViews;->dp(Landroid/content/Context;F)I

    move-result v0

    invoke-virtual {v12, v0}, Landroid/widget/LinearLayout$LayoutParams;->setMarginStart(I)V

    .line 1730
    new-instance v4, LSLAgendaPanel$38;

    move-object v0, v4

    move-object/from16 v1, p0

    move-object/from16 v2, v16

    move-object v3, v7

    move-object v8, v4

    move v4, v10

    move-object v10, v5

    move-object/from16 v5, p1

    move-object v6, v13

    move-object v13, v7

    move-object v7, v11

    invoke-direct/range {v0 .. v7}, LSLAgendaPanel$38;-><init>(LSLAgendaPanel;Landroid/widget/EditText;Landroid/app/AlertDialog;ZLSLAgendaItem;[Ljava/lang/String;[I)V

    invoke-virtual {v10, v8}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1747
    invoke-virtual {v15, v10, v12}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const/high16 v8, 0x41900000    # 18.0f

    .line 1748
    invoke-static {v14, v15, v9, v8}, LSLInterviewHelper;->addTopMargin(Landroid/widget/LinearLayout;Landroid/view/View;Landroid/content/Context;F)V

    .line 1750
    invoke-static {v13}, LSLInterviewHelper;->showTransparentDialog(Landroid/app/AlertDialog;)V

    return-void

    :cond_8
    move v1, v3

    const/high16 v2, 0x41600000    # 14.0f

    const/high16 v3, 0x41a00000    # 20.0f

    const/high16 v4, 0x3f800000    # 1.0f

    const/high16 v8, 0x41900000    # 18.0f

    const/high16 v17, 0x41000000    # 8.0f

    .line 1611
    new-instance v7, Landroid/widget/TextView;

    invoke-direct {v7, v9}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 1612
    aget-object v1, v20, v5

    invoke-virtual {v7, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/4 v1, 0x2

    .line 1613
    invoke-virtual {v7, v1, v0}, Landroid/widget/TextView;->setTextSize(IF)V

    const/16 v0, 0x11

    .line 1614
    invoke-virtual {v7, v0}, Landroid/widget/TextView;->setGravity(I)V

    const/high16 v0, 0x41100000    # 9.0f

    .line 1615
    invoke-static {v9, v0}, LSLAgendaViews;->dp(Landroid/content/Context;F)I

    move-result v0

    const/high16 v1, 0x41100000    # 9.0f

    invoke-static {v9, v1}, LSLAgendaViews;->dp(Landroid/content/Context;F)I

    move-result v1

    const/4 v2, 0x0

    invoke-virtual {v7, v2, v0, v2, v1}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 1616
    new-instance v2, LSLAgendaPanel$33;

    move-object v0, v2

    const/16 v21, -0x2

    const/16 v23, 0x2

    move-object/from16 v1, p0

    move-object v8, v2

    const/high16 v22, 0x41600000    # 14.0f

    move-object v2, v11

    move/from16 v6, v21

    move/from16 v21, v3

    move-object/from16 v3, v18

    move v6, v4

    move v4, v5

    move/from16 v24, v5

    move-object/from16 v5, v19

    invoke-direct/range {v0 .. v5}, LSLAgendaPanel$33;-><init>(LSLAgendaPanel;[I[IILjava/lang/Runnable;)V

    invoke-virtual {v7, v8}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1623
    aput-object v7, v15, v24

    .line 1624
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x2

    const/4 v2, 0x0

    invoke-direct {v0, v2, v1, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    if-lez v24, :cond_9

    const/high16 v1, 0x41000000    # 8.0f

    .line 1625
    invoke-static {v9, v1}, LSLAgendaViews;->dp(Landroid/content/Context;F)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout$LayoutParams;->setMarginStart(I)V

    .line 1626
    :cond_9
    invoke-virtual {v12, v7, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    add-int/lit8 v5, v24, 0x1

    const/4 v7, 0x3

    move-object/from16 v8, p0

    move-object/from16 v6, p1

    goto/16 :goto_5
.end method

.method private renderAll()V
    .locals 2

    .line 265
    invoke-direct {p0}, LSLAgendaPanel;->renderHeader()V

    .line 266
    invoke-direct {p0}, LSLAgendaPanel;->renderWeekStrip()V

    .line 267
    iget-object v0, p0, LSLAgendaPanel;->weekDivider:LSLAgendaViews$DottedDividerView;

    if-eqz v0, :cond_0

    .line 268
    iget-object v1, p0, LSLAgendaPanel;->theme:LSLAgendaTheme;

    iget v1, v1, LSLAgendaTheme;->dividerDot:I

    invoke-virtual {v0, v1}, LSLAgendaViews$DottedDividerView;->setDotColor(I)V

    .line 270
    :cond_0
    invoke-direct {p0}, LSLAgendaPanel;->renderList()V

    return-void
.end method

.method private renderDailyProgressRing()V
    .locals 9

    .line 294
    iget-object v0, p0, LSLAgendaPanel;->progressRingView:LSLAgendaViews$ProgressRingView;

    if-eqz v0, :cond_a

    iget-object v0, p0, LSLAgendaPanel;->progressLabelView:Landroid/widget/TextView;

    if-nez v0, :cond_0

    goto/16 :goto_6

    .line 295
    :cond_0
    iget-object v0, p0, LSLAgendaPanel;->store:LSLAgendaStore;

    iget-object v1, p0, LSLAgendaPanel;->selectedDate:Ljava/util/Calendar;

    invoke-virtual {v0, v1}, LSLAgendaStore;->getItemsForDate(Ljava/util/Calendar;)Ljava/util/List;

    move-result-object v0

    .line 296
    iget-object v1, p0, LSLAgendaPanel;->store:LSLAgendaStore;

    iget-object v2, p0, LSLAgendaPanel;->selectedDate:Ljava/util/Calendar;

    iget-boolean v3, p0, LSLAgendaPanel;->showAllInterviews:Z

    invoke-virtual {v1, v2, v3}, LSLAgendaStore;->getInterviewsForView(Ljava/util/Calendar;Z)Ljava/util/List;

    move-result-object v1

    const/4 v2, 0x0

    move v3, v2

    move v4, v3

    move v5, v4

    .line 300
    :goto_0
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v6

    if-lt v3, v6, :cond_8

    move v0, v2

    .line 307
    :goto_1
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v3

    if-lt v0, v3, :cond_6

    .line 312
    iget-object v0, p0, LSLAgendaPanel;->store:LSLAgendaStore;

    invoke-virtual {v0}, LSLAgendaStore;->isShowProgressRing()Z

    move-result v0

    if-eqz v0, :cond_5

    if-nez v4, :cond_1

    goto :goto_5

    .line 317
    :cond_1
    iget-object v0, p0, LSLAgendaPanel;->progressRingView:LSLAgendaViews$ProgressRingView;

    invoke-virtual {v0, v2}, LSLAgendaViews$ProgressRingView;->setVisibility(I)V

    .line 318
    iget-object v0, p0, LSLAgendaPanel;->progressLabelView:Landroid/widget/TextView;

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setVisibility(I)V

    int-to-float v0, v5

    int-to-float v1, v4

    div-float/2addr v0, v1

    const/high16 v1, 0x42c80000    # 100.0f

    mul-float/2addr v1, v0

    .line 321
    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    .line 322
    iget-object v2, p0, LSLAgendaPanel;->theme:LSLAgendaTheme;

    iget-boolean v2, v2, LSLAgendaTheme;->isLight:Z

    if-eqz v2, :cond_2

    const/high16 v2, 0x1f000000

    goto :goto_2

    :cond_2
    const v2, 0x2bffffff

    :goto_2
    const v3, -0xe057ab

    if-ne v5, v4, :cond_3

    move v6, v3

    goto :goto_3

    :cond_3
    const v6, -0x1c57c5

    .line 325
    :goto_3
    iget-object v7, p0, LSLAgendaPanel;->progressRingView:LSLAgendaViews$ProgressRingView;

    invoke-virtual {v7, v0, v2, v6}, LSLAgendaViews$ProgressRingView;->configure(FII)V

    .line 326
    iget-object v0, p0, LSLAgendaPanel;->progressLabelView:Landroid/widget/TextView;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-static {v5}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v6

    invoke-direct {v2, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v6, "/"

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v6, " \u2022 "

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "%"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 327
    iget-object v0, p0, LSLAgendaPanel;->progressLabelView:Landroid/widget/TextView;

    if-ne v5, v4, :cond_4

    goto :goto_4

    :cond_4
    iget-object v1, p0, LSLAgendaPanel;->theme:LSLAgendaTheme;

    iget v3, v1, LSLAgendaTheme;->textMuted:I

    :goto_4
    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 328
    iget-object v0, p0, LSLAgendaPanel;->progressLabelView:Landroid/widget/TextView;

    iget-object v1, p0, LSLAgendaPanel;->theme:LSLAgendaTheme;

    iget-object v1, v1, LSLAgendaTheme;->fontSemiBold:Landroid/graphics/Typeface;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    return-void

    .line 313
    :cond_5
    :goto_5
    iget-object v0, p0, LSLAgendaPanel;->progressRingView:LSLAgendaViews$ProgressRingView;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, LSLAgendaViews$ProgressRingView;->setVisibility(I)V

    .line 314
    iget-object v0, p0, LSLAgendaPanel;->progressLabelView:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    return-void

    :cond_6
    add-int/lit8 v4, v4, 0x1

    .line 309
    invoke-interface {v1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, LSLInterviewItem;

    iget-boolean v3, v3, LSLInterviewItem;->completed:Z

    if-eqz v3, :cond_7

    add-int/lit8 v5, v5, 0x1

    :cond_7
    add-int/lit8 v0, v0, 0x1

    goto/16 :goto_1

    .line 301
    :cond_8
    invoke-interface {v0, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, LSLAgendaItem;

    .line 302
    iget v7, v6, LSLAgendaItem;->type:I

    const/4 v8, 0x2

    if-ne v7, v8, :cond_9

    iget-boolean v7, v6, LSLAgendaItem;->isSystemCalendar:Z

    if-nez v7, :cond_9

    add-int/lit8 v4, v4, 0x1

    .line 304
    iget-boolean v6, v6, LSLAgendaItem;->completed:Z

    if-eqz v6, :cond_9

    add-int/lit8 v5, v5, 0x1

    :cond_9
    add-int/lit8 v3, v3, 0x1

    goto/16 :goto_0

    :cond_a
    :goto_6
    return-void
.end method

.method private renderExpensesSection(Landroid/content/Context;)V
    .locals 16

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    .line 1134
    iget-object v2, v0, LSLAgendaPanel;->selectedDate:Ljava/util/Calendar;

    invoke-static {v2}, LSLAgendaStore;->dateKey(Ljava/util/Calendar;)Ljava/lang/String;

    move-result-object v2

    .line 1135
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v3

    const/4 v4, 0x7

    const/4 v5, 0x0

    if-lt v3, v4, :cond_0

    invoke-virtual {v2, v5, v4}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v3

    goto :goto_0

    :cond_0
    move-object v3, v2

    .line 1136
    :goto_0
    iget-object v4, v0, LSLAgendaPanel;->store:LSLAgendaStore;

    invoke-virtual {v4, v2}, LSLAgendaStore;->getExpenseTotalForDate(Ljava/lang/String;)J

    move-result-wide v6

    .line 1137
    iget-object v4, v0, LSLAgendaPanel;->store:LSLAgendaStore;

    invoke-virtual {v4, v3}, LSLAgendaStore;->getExpenseTotalForMonth(Ljava/lang/String;)J

    move-result-wide v3

    .line 1138
    iget-object v8, v0, LSLAgendaPanel;->store:LSLAgendaStore;

    invoke-virtual {v8, v2}, LSLAgendaStore;->getExpensesForDate(Ljava/lang/String;)Ljava/util/List;

    move-result-object v8

    .line 1140
    new-instance v9, Landroid/widget/LinearLayout;

    invoke-direct {v9, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1141
    invoke-virtual {v9, v5}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v10, 0x10

    .line 1142
    invoke-virtual {v9, v10}, Landroid/widget/LinearLayout;->setGravity(I)V

    const/high16 v11, 0x41c00000    # 24.0f

    .line 1144
    invoke-static {v1, v11}, LSLAgendaViews;->dp(Landroid/content/Context;F)I

    move-result v12

    const/high16 v13, 0x41900000    # 18.0f

    invoke-static {v1, v13}, LSLAgendaViews;->dp(Landroid/content/Context;F)I

    move-result v13

    .line 1145
    invoke-static {v1, v11}, LSLAgendaViews;->dp(Landroid/content/Context;F)I

    move-result v14

    const/high16 v15, 0x41200000    # 10.0f

    invoke-static {v1, v15}, LSLAgendaViews;->dp(Landroid/content/Context;F)I

    move-result v11

    .line 1143
    invoke-virtual {v9, v12, v13, v14, v11}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 1147
    new-instance v11, Landroid/widget/TextView;

    invoke-direct {v11, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const-string v12, "Expenses"

    .line 1148
    invoke-virtual {v11, v12}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 v12, 0x41580000    # 13.5f

    const/4 v13, 0x2

    .line 1149
    invoke-virtual {v11, v13, v12}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 1150
    iget-object v12, v0, LSLAgendaPanel;->theme:LSLAgendaTheme;

    iget-object v12, v12, LSLAgendaTheme;->fontBold:Landroid/graphics/Typeface;

    invoke-virtual {v11, v12}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 1151
    iget-object v12, v0, LSLAgendaPanel;->theme:LSLAgendaTheme;

    iget v12, v12, LSLAgendaTheme;->textSecondary:I

    invoke-virtual {v11, v12}, Landroid/widget/TextView;->setTextColor(I)V

    const v12, 0x3cf5c28f    # 0.03f

    .line 1152
    invoke-virtual {v11, v12}, Landroid/widget/TextView;->setLetterSpacing(F)V

    .line 1153
    invoke-virtual {v9, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1155
    new-instance v11, Landroid/widget/TextView;

    invoke-direct {v11, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 1156
    new-instance v12, Ljava/lang/StringBuilder;

    invoke-static {v6, v7}, LSLExpenseItem;->formatPkr(J)Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v6

    invoke-direct {v12, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v6, "  \u2022  Mo "

    invoke-virtual {v12, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v3, v4}, LSLExpenseItem;->formatPkr(J)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v12, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v11, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 v6, 0x41300000    # 11.0f

    .line 1157
    invoke-virtual {v11, v13, v6}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 1158
    iget-object v7, v0, LSLAgendaPanel;->theme:LSLAgendaTheme;

    iget-object v7, v7, LSLAgendaTheme;->fontSemiBold:Landroid/graphics/Typeface;

    invoke-virtual {v11, v7}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 1159
    iget-object v7, v0, LSLAgendaPanel;->theme:LSLAgendaTheme;

    iget-boolean v7, v7, LSLAgendaTheme;->isLight:Z

    if-eqz v7, :cond_1

    const v7, -0x598ff0

    goto :goto_1

    :cond_1
    const v7, -0xa36ac

    :goto_1
    invoke-virtual {v11, v7}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v7, 0x41000000    # 8.0f

    .line 1160
    invoke-static {v1, v7}, LSLAgendaViews;->dp(Landroid/content/Context;F)I

    move-result v12

    const/high16 v14, 0x40400000    # 3.0f

    invoke-static {v1, v14}, LSLAgendaViews;->dp(Landroid/content/Context;F)I

    move-result v6

    .line 1161
    invoke-static {v1, v7}, LSLAgendaViews;->dp(Landroid/content/Context;F)I

    move-result v15

    invoke-static {v1, v14}, LSLAgendaViews;->dp(Landroid/content/Context;F)I

    move-result v10

    .line 1160
    invoke-virtual {v11, v12, v6, v15, v10}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 1163
    iget-object v6, v0, LSLAgendaPanel;->theme:LSLAgendaTheme;

    iget-boolean v6, v6, LSLAgendaTheme;->isLight:Z

    if-eqz v6, :cond_2

    const v6, 0x1ae3a83b

    goto :goto_2

    :cond_2
    const v6, 0x26e3a83b

    :goto_2
    const/4 v10, 0x0

    .line 1162
    invoke-static {v6, v5, v10, v7, v1}, LSLAgendaViews;->roundedRect(IIFFLandroid/content/Context;)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v6

    invoke-virtual {v11, v6}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1164
    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v12, -0x2

    invoke-direct {v6, v12, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 1166
    invoke-static {v1, v7}, LSLAgendaViews;->dp(Landroid/content/Context;F)I

    move-result v7

    invoke-virtual {v6, v7}, Landroid/widget/LinearLayout$LayoutParams;->setMarginStart(I)V

    .line 1167
    invoke-virtual {v9, v11, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1169
    new-instance v6, Landroid/view/View;

    invoke-direct {v6, v1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v11, 0x3f800000    # 1.0f

    const/4 v15, 0x1

    invoke-direct {v7, v5, v15, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v9, v6, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const-wide/16 v6, 0x0

    cmp-long v3, v3, v6

    const/high16 v4, 0x41100000    # 9.0f

    if-lez v3, :cond_3

    .line 1172
    new-instance v3, Landroid/widget/TextView;

    invoke-direct {v3, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const-string v6, "CSV"

    .line 1173
    invoke-virtual {v3, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 v6, 0x41380000    # 11.5f

    .line 1174
    invoke-virtual {v3, v13, v6}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 1175
    iget-object v6, v0, LSLAgendaPanel;->theme:LSLAgendaTheme;

    iget-object v6, v6, LSLAgendaTheme;->fontSemiBold:Landroid/graphics/Typeface;

    invoke-virtual {v3, v6}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 1176
    iget-object v6, v0, LSLAgendaPanel;->theme:LSLAgendaTheme;

    iget v6, v6, LSLAgendaTheme;->textSecondary:I

    invoke-virtual {v3, v6}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1177
    invoke-static {v1, v4}, LSLAgendaViews;->dp(Landroid/content/Context;F)I

    move-result v6

    const/high16 v7, 0x40800000    # 4.0f

    invoke-static {v1, v7}, LSLAgendaViews;->dp(Landroid/content/Context;F)I

    move-result v7

    .line 1178
    invoke-static {v1, v4}, LSLAgendaViews;->dp(Landroid/content/Context;F)I

    move-result v11

    const/high16 v15, 0x40800000    # 4.0f

    invoke-static {v1, v15}, LSLAgendaViews;->dp(Landroid/content/Context;F)I

    move-result v15

    .line 1177
    invoke-virtual {v3, v6, v7, v11, v15}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 1179
    iget-object v6, v0, LSLAgendaPanel;->theme:LSLAgendaTheme;

    iget v6, v6, LSLAgendaTheme;->badgeBg:I

    invoke-static {v6, v5, v10, v4, v1}, LSLAgendaViews;->roundedRect(IIFFLandroid/content/Context;)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v6

    invoke-virtual {v3, v6}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1180
    new-instance v6, LSLAgendaPanel$20;

    invoke-direct {v6, v0}, LSLAgendaPanel$20;-><init>(LSLAgendaPanel;)V

    invoke-virtual {v3, v6}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1187
    invoke-virtual {v9, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1190
    :cond_3
    new-instance v3, Landroid/widget/TextView;

    invoke-direct {v3, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const-string v6, "+"

    .line 1191
    invoke-virtual {v3, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 v6, 0x41680000    # 14.5f

    .line 1192
    invoke-virtual {v3, v13, v6}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 1193
    iget-object v7, v0, LSLAgendaPanel;->theme:LSLAgendaTheme;

    iget-object v7, v7, LSLAgendaTheme;->fontBold:Landroid/graphics/Typeface;

    invoke-virtual {v3, v7}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 1194
    iget-object v7, v0, LSLAgendaPanel;->theme:LSLAgendaTheme;

    iget v7, v7, LSLAgendaTheme;->textSecondary:I

    invoke-virtual {v3, v7}, Landroid/widget/TextView;->setTextColor(I)V

    const/16 v7, 0x11

    .line 1195
    invoke-virtual {v3, v7}, Landroid/widget/TextView;->setGravity(I)V

    .line 1196
    invoke-static {v1, v4}, LSLAgendaViews;->dp(Landroid/content/Context;F)I

    move-result v7

    invoke-static {v1, v14}, LSLAgendaViews;->dp(Landroid/content/Context;F)I

    move-result v11

    .line 1197
    invoke-static {v1, v4}, LSLAgendaViews;->dp(Landroid/content/Context;F)I

    move-result v15

    invoke-static {v1, v14}, LSLAgendaViews;->dp(Landroid/content/Context;F)I

    move-result v14

    .line 1196
    invoke-virtual {v3, v7, v11, v15, v14}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 1198
    iget-object v7, v0, LSLAgendaPanel;->theme:LSLAgendaTheme;

    iget v7, v7, LSLAgendaTheme;->badgeBg:I

    invoke-static {v7, v5, v10, v4, v1}, LSLAgendaViews;->roundedRect(IIFFLandroid/content/Context;)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1199
    new-instance v4, LSLAgendaPanel$21;

    invoke-direct {v4, v0, v2}, LSLAgendaPanel$21;-><init>(LSLAgendaPanel;Ljava/lang/String;)V

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1210
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v4, v12, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v7, 0x40c00000    # 6.0f

    .line 1212
    invoke-static {v1, v7}, LSLAgendaViews;->dp(Landroid/content/Context;F)I

    move-result v7

    invoke-virtual {v4, v7}, Landroid/widget/LinearLayout$LayoutParams;->setMarginStart(I)V

    .line 1213
    invoke-virtual {v9, v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1215
    iget-object v3, v0, LSLAgendaPanel;->listContainer:Landroid/widget/LinearLayout;

    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v7, -0x1

    .line 1216
    invoke-direct {v4, v7, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 1215
    invoke-virtual {v3, v9, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1218
    invoke-interface {v8}, Ljava/util/List;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_4

    .line 1219
    new-instance v3, Landroid/widget/LinearLayout;

    invoke-direct {v3, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1220
    invoke-virtual {v3, v5}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v4, 0x10

    .line 1221
    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->setGravity(I)V

    const/high16 v4, 0x42500000    # 52.0f

    .line 1222
    invoke-static {v1, v4}, LSLAgendaViews;->dp(Landroid/content/Context;F)I

    move-result v4

    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->setMinimumHeight(I)V

    const/high16 v4, 0x41c00000    # 24.0f

    .line 1223
    invoke-static {v1, v4}, LSLAgendaViews;->dp(Landroid/content/Context;F)I

    move-result v5

    const/high16 v7, 0x41200000    # 10.0f

    invoke-static {v1, v7}, LSLAgendaViews;->dp(Landroid/content/Context;F)I

    move-result v7

    .line 1224
    invoke-static {v1, v4}, LSLAgendaViews;->dp(Landroid/content/Context;F)I

    move-result v4

    const/high16 v8, 0x41400000    # 12.0f

    invoke-static {v1, v8}, LSLAgendaViews;->dp(Landroid/content/Context;F)I

    move-result v8

    .line 1223
    invoke-virtual {v3, v5, v7, v4, v8}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 1226
    new-instance v4, Landroid/widget/TextView;

    invoke-direct {v4, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const-string v5, "+ Log daily expense (PKR)..."

    .line 1227
    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1228
    invoke-virtual {v4, v13, v6}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 1229
    iget-object v5, v0, LSLAgendaPanel;->theme:LSLAgendaTheme;

    iget-object v5, v5, LSLAgendaTheme;->fontMedium:Landroid/graphics/Typeface;

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 1230
    iget-object v5, v0, LSLAgendaPanel;->theme:LSLAgendaTheme;

    iget v5, v5, LSLAgendaTheme;->ghostText:I

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1231
    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1232
    new-instance v4, LSLAgendaPanel$22;

    invoke-direct {v4, v0, v2}, LSLAgendaPanel$22;-><init>(LSLAgendaPanel;Ljava/lang/String;)V

    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1243
    iget-object v2, v0, LSLAgendaPanel;->listContainer:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1244
    iget-object v2, v0, LSLAgendaPanel;->listContainer:Landroid/widget/LinearLayout;

    invoke-direct/range {p0 .. p1}, LSLAgendaPanel;->createDivider(Landroid/content/Context;)LSLAgendaViews$DottedDividerView;

    move-result-object v1

    invoke-virtual {v2, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    goto :goto_4

    :cond_4
    move v3, v5

    .line 1246
    :goto_3
    invoke-interface {v8}, Ljava/util/List;->size()I

    move-result v4

    if-lt v3, v4, :cond_5

    :goto_4
    return-void

    .line 1247
    :cond_5
    invoke-interface {v8, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, LSLExpenseItem;

    .line 1248
    new-instance v7, Landroid/widget/LinearLayout;

    invoke-direct {v7, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1249
    invoke-virtual {v7, v5}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v9, 0x10

    .line 1250
    invoke-virtual {v7, v9}, Landroid/widget/LinearLayout;->setGravity(I)V

    const/high16 v10, 0x41c00000    # 24.0f

    .line 1251
    invoke-static {v1, v10}, LSLAgendaViews;->dp(Landroid/content/Context;F)I

    move-result v11

    const/high16 v14, 0x41300000    # 11.0f

    invoke-static {v1, v14}, LSLAgendaViews;->dp(Landroid/content/Context;F)I

    move-result v15

    .line 1252
    invoke-static {v1, v10}, LSLAgendaViews;->dp(Landroid/content/Context;F)I

    move-result v9

    invoke-static {v1, v14}, LSLAgendaViews;->dp(Landroid/content/Context;F)I

    move-result v10

    .line 1251
    invoke-virtual {v7, v11, v15, v9, v10}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 1254
    new-instance v9, Landroid/widget/LinearLayout;

    invoke-direct {v9, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v10, 0x1

    .line 1255
    invoke-virtual {v9, v10}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1257
    new-instance v10, Landroid/widget/TextView;

    invoke-direct {v10, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 1258
    iget-object v11, v4, LSLExpenseItem;->title:Ljava/lang/String;

    invoke-virtual {v10, v11}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 v11, 0x41700000    # 15.0f

    .line 1259
    invoke-virtual {v10, v13, v11}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 1260
    iget-object v11, v0, LSLAgendaPanel;->theme:LSLAgendaTheme;

    iget-object v11, v11, LSLAgendaTheme;->fontSemiBold:Landroid/graphics/Typeface;

    invoke-virtual {v10, v11}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 1261
    iget-object v11, v0, LSLAgendaPanel;->theme:LSLAgendaTheme;

    iget v11, v11, LSLAgendaTheme;->textPrimary:I

    invoke-virtual {v10, v11}, Landroid/widget/TextView;->setTextColor(I)V

    const/4 v11, 0x1

    .line 1262
    invoke-virtual {v10, v11}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 1263
    sget-object v15, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v10, v15}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 1264
    invoke-virtual {v9, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1266
    new-instance v10, Landroid/widget/TextView;

    invoke-direct {v10, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 1267
    new-instance v15, Ljava/lang/StringBuilder;

    iget-object v11, v4, LSLExpenseItem;->category:Ljava/lang/String;

    invoke-static {v11}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v11

    invoke-direct {v15, v11}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v11, v4, LSLExpenseItem;->timeText:Ljava/lang/String;

    invoke-virtual {v11}, Ljava/lang/String;->length()I

    move-result v11

    if-lez v11, :cond_6

    new-instance v11, Ljava/lang/StringBuilder;

    const-string v14, " \u2022 "

    invoke-direct {v11, v14}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v14, v4, LSLExpenseItem;->timeText:Ljava/lang/String;

    invoke-virtual {v11, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    goto :goto_5

    :cond_6
    const-string v11, ""

    :goto_5
    invoke-virtual {v15, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v10, v11}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 v11, 0x41380000    # 11.5f

    .line 1268
    invoke-virtual {v10, v13, v11}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 1269
    iget-object v11, v0, LSLAgendaPanel;->theme:LSLAgendaTheme;

    iget-object v11, v11, LSLAgendaTheme;->fontMedium:Landroid/graphics/Typeface;

    invoke-virtual {v10, v11}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 1270
    iget-object v11, v0, LSLAgendaPanel;->theme:LSLAgendaTheme;

    iget v11, v11, LSLAgendaTheme;->textMuted:I

    invoke-virtual {v10, v11}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1271
    invoke-virtual {v9, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1273
    new-instance v10, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v11, 0x3f800000    # 1.0f

    invoke-direct {v10, v5, v12, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v7, v9, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1275
    new-instance v9, Landroid/widget/TextView;

    invoke-direct {v9, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 1276
    iget-wide v14, v4, LSLExpenseItem;->amount:J

    invoke-static {v14, v15}, LSLExpenseItem;->formatPkr(J)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v9, v10}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1277
    invoke-virtual {v9, v13, v6}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 1278
    iget-object v10, v0, LSLAgendaPanel;->theme:LSLAgendaTheme;

    iget-object v10, v10, LSLAgendaTheme;->fontBold:Landroid/graphics/Typeface;

    invoke-virtual {v9, v10}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 1279
    iget-object v10, v0, LSLAgendaPanel;->theme:LSLAgendaTheme;

    iget v10, v10, LSLAgendaTheme;->textPrimary:I

    invoke-virtual {v9, v10}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1280
    invoke-virtual {v7, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1282
    new-instance v9, LSLAgendaPanel$23;

    invoke-direct {v9, v0, v4, v2}, LSLAgendaPanel$23;-><init>(LSLAgendaPanel;LSLExpenseItem;Ljava/lang/String;)V

    invoke-virtual {v7, v9}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1292
    iget-object v4, v0, LSLAgendaPanel;->listContainer:Landroid/widget/LinearLayout;

    invoke-virtual {v4, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1293
    iget-object v4, v0, LSLAgendaPanel;->listContainer:Landroid/widget/LinearLayout;

    invoke-direct/range {p0 .. p1}, LSLAgendaPanel;->createDivider(Landroid/content/Context;)LSLAgendaViews$DottedDividerView;

    move-result-object v7

    invoke-virtual {v4, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    add-int/lit8 v3, v3, 0x1

    goto/16 :goto_3
.end method

.method private renderHeader()V
    .locals 3

    .line 274
    iget-object v0, p0, LSLAgendaPanel;->fmtDayShort:Ljava/text/SimpleDateFormat;

    iget-object v1, p0, LSLAgendaPanel;->selectedDate:Ljava/util/Calendar;

    invoke-virtual {v1}, Ljava/util/Calendar;->getTime()Ljava/util/Date;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v0

    .line 275
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    const/4 v2, 0x3

    if-le v1, v2, :cond_0

    const/4 v1, 0x0

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    .line 276
    :cond_0
    iget-object v1, p0, LSLAgendaPanel;->dayTitleView:Landroid/widget/TextView;

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 277
    iget-object v0, p0, LSLAgendaPanel;->dayTitleView:Landroid/widget/TextView;

    iget-object v1, p0, LSLAgendaPanel;->theme:LSLAgendaTheme;

    iget v1, v1, LSLAgendaTheme;->textPrimary:I

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 278
    iget-object v0, p0, LSLAgendaPanel;->dayTitleView:Landroid/widget/TextView;

    iget-object v1, p0, LSLAgendaPanel;->theme:LSLAgendaTheme;

    iget-object v1, v1, LSLAgendaTheme;->fontBold:Landroid/graphics/Typeface;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 280
    iget-object v0, p0, LSLAgendaPanel;->redDotView:LSLAgendaViews$RedDotView;

    iget-object v1, p0, LSLAgendaPanel;->theme:LSLAgendaTheme;

    iget v1, v1, LSLAgendaTheme;->accentCoral:I

    invoke-virtual {v0, v1}, LSLAgendaViews$RedDotView;->setDotColor(I)V

    .line 282
    iget-object v0, p0, LSLAgendaPanel;->monthDayView:Landroid/widget/TextView;

    iget-object v1, p0, LSLAgendaPanel;->fmtMonthDay:Ljava/text/SimpleDateFormat;

    iget-object v2, p0, LSLAgendaPanel;->selectedDate:Ljava/util/Calendar;

    invoke-virtual {v2}, Ljava/util/Calendar;->getTime()Ljava/util/Date;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 283
    iget-object v0, p0, LSLAgendaPanel;->monthDayView:Landroid/widget/TextView;

    iget-object v1, p0, LSLAgendaPanel;->theme:LSLAgendaTheme;

    iget v1, v1, LSLAgendaTheme;->textSecondary:I

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 284
    iget-object v0, p0, LSLAgendaPanel;->monthDayView:Landroid/widget/TextView;

    iget-object v1, p0, LSLAgendaPanel;->theme:LSLAgendaTheme;

    iget-object v1, v1, LSLAgendaTheme;->fontSemiBold:Landroid/graphics/Typeface;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 286
    iget-object v0, p0, LSLAgendaPanel;->yearView:Landroid/widget/TextView;

    iget-object v1, p0, LSLAgendaPanel;->fmtYear:Ljava/text/SimpleDateFormat;

    iget-object v2, p0, LSLAgendaPanel;->selectedDate:Ljava/util/Calendar;

    invoke-virtual {v2}, Ljava/util/Calendar;->getTime()Ljava/util/Date;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 287
    iget-object v0, p0, LSLAgendaPanel;->yearView:Landroid/widget/TextView;

    iget-object v1, p0, LSLAgendaPanel;->theme:LSLAgendaTheme;

    iget v1, v1, LSLAgendaTheme;->textMuted:I

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 288
    iget-object v0, p0, LSLAgendaPanel;->yearView:Landroid/widget/TextView;

    iget-object v1, p0, LSLAgendaPanel;->theme:LSLAgendaTheme;

    iget-object v1, v1, LSLAgendaTheme;->fontMedium:Landroid/graphics/Typeface;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 290
    invoke-direct {p0}, LSLAgendaPanel;->renderDailyProgressRing()V

    return-void
.end method

.method private renderInterviewsSection(Landroid/content/Context;)V
    .locals 16

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    .line 730
    iget-object v2, v0, LSLAgendaPanel;->store:LSLAgendaStore;

    invoke-virtual {v2}, LSLAgendaStore;->loadAllInterviews()Ljava/util/List;

    move-result-object v2

    .line 731
    iget-object v3, v0, LSLAgendaPanel;->selectedDate:Ljava/util/Calendar;

    invoke-static {v3}, LSLAgendaStore;->dateKey(Ljava/util/Calendar;)Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x0

    move v5, v4

    move v6, v5

    move v7, v6

    .line 735
    :goto_0
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v8

    if-lt v5, v8, :cond_d

    .line 744
    iget-boolean v5, v0, LSLAgendaPanel;->showAllInterviews:Z

    if-nez v5, :cond_1

    if-nez v6, :cond_0

    goto :goto_1

    .line 746
    :cond_0
    iget-object v5, v0, LSLAgendaPanel;->store:LSLAgendaStore;

    iget-object v8, v0, LSLAgendaPanel;->selectedDate:Ljava/util/Calendar;

    invoke-virtual {v5, v8, v4}, LSLAgendaStore;->getInterviewsForView(Ljava/util/Calendar;Z)Ljava/util/List;

    move-result-object v5

    move-object v8, v5

    goto :goto_2

    :cond_1
    :goto_1
    move-object v8, v2

    :goto_2
    move v5, v4

    move v10, v5

    .line 749
    :goto_3
    invoke-interface {v8}, Ljava/util/List;->size()I

    move-result v11

    if-lt v5, v11, :cond_b

    .line 753
    new-instance v5, Landroid/widget/LinearLayout;

    invoke-direct {v5, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 754
    invoke-virtual {v5, v4}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v11, 0x10

    .line 755
    invoke-virtual {v5, v11}, Landroid/widget/LinearLayout;->setGravity(I)V

    const/high16 v11, 0x41c00000    # 24.0f

    .line 757
    invoke-static {v1, v11}, LSLAgendaViews;->dp(Landroid/content/Context;F)I

    move-result v12

    const/high16 v13, 0x41900000    # 18.0f

    invoke-static {v1, v13}, LSLAgendaViews;->dp(Landroid/content/Context;F)I

    move-result v13

    .line 758
    invoke-static {v1, v11}, LSLAgendaViews;->dp(Landroid/content/Context;F)I

    move-result v11

    const/high16 v14, 0x41200000    # 10.0f

    invoke-static {v1, v14}, LSLAgendaViews;->dp(Landroid/content/Context;F)I

    move-result v15

    .line 756
    invoke-virtual {v5, v12, v13, v11, v15}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 760
    new-instance v11, Landroid/widget/TextView;

    invoke-direct {v11, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const-string v12, "Interviews"

    .line 761
    invoke-virtual {v11, v12}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 v12, 0x41580000    # 13.5f

    const/4 v13, 0x2

    .line 762
    invoke-virtual {v11, v13, v12}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 763
    iget-object v12, v0, LSLAgendaPanel;->theme:LSLAgendaTheme;

    iget-object v12, v12, LSLAgendaTheme;->fontBold:Landroid/graphics/Typeface;

    invoke-virtual {v11, v12}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 764
    iget-object v12, v0, LSLAgendaPanel;->theme:LSLAgendaTheme;

    iget v12, v12, LSLAgendaTheme;->textSecondary:I

    invoke-virtual {v11, v12}, Landroid/widget/TextView;->setTextColor(I)V

    const v12, 0x3cf5c28f    # 0.03f

    .line 765
    invoke-virtual {v11, v12}, Landroid/widget/TextView;->setLetterSpacing(F)V

    .line 766
    invoke-virtual {v5, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 768
    invoke-interface {v8}, Ljava/util/List;->isEmpty()Z

    move-result v11

    const/high16 v12, 0x41000000    # 8.0f

    const/high16 v15, 0x41380000    # 11.5f

    const/4 v14, 0x0

    const/high16 v9, 0x40e00000    # 7.0f

    if-nez v11, :cond_2

    .line 769
    new-instance v11, Landroid/widget/TextView;

    invoke-direct {v11, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 770
    invoke-static {v10}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v11, v10}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 771
    invoke-virtual {v11, v13, v15}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 772
    iget-object v10, v0, LSLAgendaPanel;->theme:LSLAgendaTheme;

    iget-object v10, v10, LSLAgendaTheme;->fontSemiBold:Landroid/graphics/Typeface;

    invoke-virtual {v11, v10}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 773
    iget-object v10, v0, LSLAgendaPanel;->theme:LSLAgendaTheme;

    iget v10, v10, LSLAgendaTheme;->badgeText:I

    invoke-virtual {v11, v10}, Landroid/widget/TextView;->setTextColor(I)V

    .line 774
    invoke-static {v1, v9}, LSLAgendaViews;->dp(Landroid/content/Context;F)I

    move-result v10

    const/high16 v15, 0x40000000    # 2.0f

    invoke-static {v1, v15}, LSLAgendaViews;->dp(Landroid/content/Context;F)I

    move-result v13

    .line 775
    invoke-static {v1, v9}, LSLAgendaViews;->dp(Landroid/content/Context;F)I

    move-result v4

    invoke-static {v1, v15}, LSLAgendaViews;->dp(Landroid/content/Context;F)I

    move-result v15

    .line 774
    invoke-virtual {v11, v10, v13, v4, v15}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 776
    iget-object v4, v0, LSLAgendaPanel;->theme:LSLAgendaTheme;

    iget v4, v4, LSLAgendaTheme;->badgeBg:I

    const/4 v10, 0x0

    invoke-static {v4, v10, v14, v12, v1}, LSLAgendaViews;->roundedRect(IIFFLandroid/content/Context;)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v4

    invoke-virtual {v11, v4}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 777
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v10, -0x2

    invoke-direct {v4, v10, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 779
    invoke-static {v1, v9}, LSLAgendaViews;->dp(Landroid/content/Context;F)I

    move-result v10

    invoke-virtual {v4, v10}, Landroid/widget/LinearLayout$LayoutParams;->setMarginStart(I)V

    .line 780
    invoke-virtual {v5, v11, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    :cond_2
    const/high16 v4, 0x40c00000    # 6.0f

    const/high16 v10, 0x40400000    # 3.0f

    if-eqz v6, :cond_4

    .line 784
    new-instance v6, Landroid/widget/TextView;

    invoke-direct {v6, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 785
    iget-boolean v11, v0, LSLAgendaPanel;->showAllInterviews:Z

    if-eqz v11, :cond_3

    new-instance v7, Ljava/lang/StringBuilder;

    const-string v11, "All ("

    invoke-direct {v7, v11}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    invoke-virtual {v7, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ")"

    invoke-virtual {v7, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    goto :goto_4

    :cond_3
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v11, "Day ("

    invoke-direct {v2, v11}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v7, ")"

    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    :goto_4
    invoke-virtual {v6, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 v2, 0x41300000    # 11.0f

    const/4 v7, 0x2

    .line 786
    invoke-virtual {v6, v7, v2}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 787
    iget-object v2, v0, LSLAgendaPanel;->theme:LSLAgendaTheme;

    iget-object v2, v2, LSLAgendaTheme;->fontMedium:Landroid/graphics/Typeface;

    invoke-virtual {v6, v2}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 788
    iget-object v2, v0, LSLAgendaPanel;->theme:LSLAgendaTheme;

    iget v2, v2, LSLAgendaTheme;->textMuted:I

    invoke-virtual {v6, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 789
    invoke-static {v1, v9}, LSLAgendaViews;->dp(Landroid/content/Context;F)I

    move-result v2

    invoke-static {v1, v10}, LSLAgendaViews;->dp(Landroid/content/Context;F)I

    move-result v7

    .line 790
    invoke-static {v1, v9}, LSLAgendaViews;->dp(Landroid/content/Context;F)I

    move-result v9

    invoke-static {v1, v10}, LSLAgendaViews;->dp(Landroid/content/Context;F)I

    move-result v11

    .line 789
    invoke-virtual {v6, v2, v7, v9, v11}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 791
    iget-object v2, v0, LSLAgendaPanel;->theme:LSLAgendaTheme;

    iget v2, v2, LSLAgendaTheme;->badgeBg:I

    const/4 v7, 0x0

    invoke-static {v2, v7, v14, v12, v1}, LSLAgendaViews;->roundedRect(IIFFLandroid/content/Context;)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v2

    invoke-virtual {v6, v2}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 792
    new-instance v2, LSLAgendaPanel$10;

    invoke-direct {v2, v0}, LSLAgendaPanel$10;-><init>(LSLAgendaPanel;)V

    invoke-virtual {v6, v2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 800
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v7, -0x2

    invoke-direct {v2, v7, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 802
    invoke-static {v1, v4}, LSLAgendaViews;->dp(Landroid/content/Context;F)I

    move-result v7

    invoke-virtual {v2, v7}, Landroid/widget/LinearLayout$LayoutParams;->setMarginStart(I)V

    .line 803
    invoke-virtual {v5, v6, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 806
    :cond_4
    new-instance v2, Landroid/view/View;

    invoke-direct {v2, v1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v7, 0x3f800000    # 1.0f

    const/4 v9, 0x1

    const/4 v11, 0x0

    invoke-direct {v6, v11, v9, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v5, v2, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 809
    new-instance v2, Landroid/widget/TextView;

    invoke-direct {v2, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const-string v6, "Msg"

    .line 810
    invoke-virtual {v2, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 v6, 0x41380000    # 11.5f

    const/4 v7, 0x2

    .line 811
    invoke-virtual {v2, v7, v6}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 812
    iget-object v6, v0, LSLAgendaPanel;->theme:LSLAgendaTheme;

    iget-object v6, v6, LSLAgendaTheme;->fontSemiBold:Landroid/graphics/Typeface;

    invoke-virtual {v2, v6}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 813
    iget-object v6, v0, LSLAgendaPanel;->theme:LSLAgendaTheme;

    iget v6, v6, LSLAgendaTheme;->textSecondary:I

    invoke-virtual {v2, v6}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v6, 0x41100000    # 9.0f

    .line 814
    invoke-static {v1, v6}, LSLAgendaViews;->dp(Landroid/content/Context;F)I

    move-result v7

    const/high16 v9, 0x40a00000    # 5.0f

    invoke-static {v1, v9}, LSLAgendaViews;->dp(Landroid/content/Context;F)I

    move-result v11

    .line 815
    invoke-static {v1, v6}, LSLAgendaViews;->dp(Landroid/content/Context;F)I

    move-result v12

    invoke-static {v1, v9}, LSLAgendaViews;->dp(Landroid/content/Context;F)I

    move-result v13

    .line 814
    invoke-virtual {v2, v7, v11, v12, v13}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 816
    iget-object v7, v0, LSLAgendaPanel;->theme:LSLAgendaTheme;

    iget v7, v7, LSLAgendaTheme;->badgeBg:I

    const/4 v11, 0x0

    invoke-static {v7, v11, v14, v6, v1}, LSLAgendaViews;->roundedRect(IIFFLandroid/content/Context;)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v7

    invoke-virtual {v2, v7}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 817
    new-instance v7, LSLAgendaPanel$11;

    invoke-direct {v7, v0}, LSLAgendaPanel$11;-><init>(LSLAgendaPanel;)V

    invoke-virtual {v2, v7}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 828
    invoke-virtual {v5, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 831
    iget-object v2, v0, LSLAgendaPanel;->theme:LSLAgendaTheme;

    iget-boolean v2, v2, LSLAgendaTheme;->isLight:Z

    if-eqz v2, :cond_5

    const v2, 0x1a1fa855

    goto :goto_5

    :cond_5
    const v2, 0x2b25d366

    .line 832
    :goto_5
    iget-object v7, v0, LSLAgendaPanel;->theme:LSLAgendaTheme;

    iget-boolean v7, v7, LSLAgendaTheme;->isLight:Z

    if-eqz v7, :cond_6

    const v7, -0xeb82c2

    goto :goto_6

    :cond_6
    const v7, -0xb52180

    .line 834
    :goto_6
    new-instance v11, Landroid/widget/TextView;

    invoke-direct {v11, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const-string v12, "CSV"

    .line 835
    invoke-virtual {v11, v12}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 v12, 0x41380000    # 11.5f

    const/4 v13, 0x2

    .line 836
    invoke-virtual {v11, v13, v12}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 837
    iget-object v12, v0, LSLAgendaPanel;->theme:LSLAgendaTheme;

    iget-object v12, v12, LSLAgendaTheme;->fontSemiBold:Landroid/graphics/Typeface;

    invoke-virtual {v11, v12}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 838
    invoke-virtual {v11, v7}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v7, 0x41200000    # 10.0f

    .line 839
    invoke-static {v1, v7}, LSLAgendaViews;->dp(Landroid/content/Context;F)I

    move-result v12

    invoke-static {v1, v9}, LSLAgendaViews;->dp(Landroid/content/Context;F)I

    move-result v13

    .line 840
    invoke-static {v1, v7}, LSLAgendaViews;->dp(Landroid/content/Context;F)I

    move-result v7

    invoke-static {v1, v9}, LSLAgendaViews;->dp(Landroid/content/Context;F)I

    move-result v9

    .line 839
    invoke-virtual {v11, v12, v13, v7, v9}, Landroid/widget/TextView;->setPadding(IIII)V

    const/4 v7, 0x0

    .line 841
    invoke-static {v2, v7, v14, v6, v1}, LSLAgendaViews;->roundedRect(IIFFLandroid/content/Context;)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v2

    invoke-virtual {v11, v2}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 842
    new-instance v2, LSLAgendaPanel$12;

    invoke-direct {v2, v0}, LSLAgendaPanel$12;-><init>(LSLAgendaPanel;)V

    invoke-virtual {v11, v2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 849
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v7, -0x2

    invoke-direct {v2, v7, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 851
    invoke-static {v1, v4}, LSLAgendaViews;->dp(Landroid/content/Context;F)I

    move-result v7

    invoke-virtual {v2, v7}, Landroid/widget/LinearLayout$LayoutParams;->setMarginStart(I)V

    .line 852
    invoke-virtual {v5, v11, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 854
    new-instance v2, Landroid/widget/TextView;

    invoke-direct {v2, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const-string v7, "+"

    .line 855
    invoke-virtual {v2, v7}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 v7, 0x41680000    # 14.5f

    const/4 v9, 0x2

    .line 856
    invoke-virtual {v2, v9, v7}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 857
    iget-object v7, v0, LSLAgendaPanel;->theme:LSLAgendaTheme;

    iget-object v7, v7, LSLAgendaTheme;->fontBold:Landroid/graphics/Typeface;

    invoke-virtual {v2, v7}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 858
    iget-object v7, v0, LSLAgendaPanel;->theme:LSLAgendaTheme;

    iget v7, v7, LSLAgendaTheme;->textSecondary:I

    invoke-virtual {v2, v7}, Landroid/widget/TextView;->setTextColor(I)V

    const/16 v7, 0x11

    .line 859
    invoke-virtual {v2, v7}, Landroid/widget/TextView;->setGravity(I)V

    .line 860
    invoke-static {v1, v6}, LSLAgendaViews;->dp(Landroid/content/Context;F)I

    move-result v7

    invoke-static {v1, v10}, LSLAgendaViews;->dp(Landroid/content/Context;F)I

    move-result v9

    .line 861
    invoke-static {v1, v6}, LSLAgendaViews;->dp(Landroid/content/Context;F)I

    move-result v11

    invoke-static {v1, v10}, LSLAgendaViews;->dp(Landroid/content/Context;F)I

    move-result v10

    .line 860
    invoke-virtual {v2, v7, v9, v11, v10}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 862
    iget-object v7, v0, LSLAgendaPanel;->theme:LSLAgendaTheme;

    iget v7, v7, LSLAgendaTheme;->badgeBg:I

    const/4 v9, 0x0

    invoke-static {v7, v9, v14, v6, v1}, LSLAgendaViews;->roundedRect(IIFFLandroid/content/Context;)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v6

    invoke-virtual {v2, v6}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 863
    new-instance v6, LSLAgendaPanel$13;

    invoke-direct {v6, v0}, LSLAgendaPanel$13;-><init>(LSLAgendaPanel;)V

    invoke-virtual {v2, v6}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 874
    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v7, -0x2

    invoke-direct {v6, v7, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 876
    invoke-static {v1, v4}, LSLAgendaViews;->dp(Landroid/content/Context;F)I

    move-result v4

    invoke-virtual {v6, v4}, Landroid/widget/LinearLayout$LayoutParams;->setMarginStart(I)V

    .line 877
    invoke-virtual {v5, v2, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 879
    iget-object v2, v0, LSLAgendaPanel;->listContainer:Landroid/widget/LinearLayout;

    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v6, -0x1

    .line 880
    invoke-direct {v4, v6, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 879
    invoke-virtual {v2, v5, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 882
    invoke-interface {v8}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_7

    .line 883
    iget-object v2, v0, LSLAgendaPanel;->listContainer:Landroid/widget/LinearLayout;

    invoke-direct/range {p0 .. p1}, LSLAgendaPanel;->buildInterviewEmptyRow(Landroid/content/Context;)Landroid/view/View;

    move-result-object v3

    const/4 v4, 0x1

    invoke-direct {v0, v1, v4}, LSLAgendaPanel;->makeInterviewPillLp(Landroid/content/Context;Z)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v4

    invoke-virtual {v2, v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    goto :goto_8

    :cond_7
    const/4 v4, 0x1

    move v2, v9

    .line 885
    :goto_7
    invoke-interface {v8}, Ljava/util/List;->size()I

    move-result v5

    if-lt v2, v5, :cond_9

    .line 891
    :goto_8
    iget-object v2, v0, LSLAgendaPanel;->store:LSLAgendaStore;

    invoke-virtual {v2}, LSLAgendaStore;->isShowExpenses()Z

    move-result v2

    if-eqz v2, :cond_8

    .line 892
    iget-object v2, v0, LSLAgendaPanel;->listContainer:Landroid/widget/LinearLayout;

    invoke-direct/range {p0 .. p1}, LSLAgendaPanel;->createDivider(Landroid/content/Context;)LSLAgendaViews$DottedDividerView;

    move-result-object v1

    invoke-virtual {v2, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    :cond_8
    return-void

    .line 886
    :cond_9
    iget-object v5, v0, LSLAgendaPanel;->listContainer:Landroid/widget/LinearLayout;

    .line 887
    invoke-interface {v8, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, LSLInterviewItem;

    invoke-direct {v0, v1, v6, v3}, LSLAgendaPanel;->buildInterviewRow(Landroid/content/Context;LSLInterviewItem;Ljava/lang/String;)Landroid/view/View;

    move-result-object v6

    if-nez v2, :cond_a

    move v7, v4

    goto :goto_9

    :cond_a
    move v7, v9

    .line 888
    :goto_9
    invoke-direct {v0, v1, v7}, LSLAgendaPanel;->makeInterviewPillLp(Landroid/content/Context;Z)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v7

    .line 886
    invoke-virtual {v5, v6, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_7

    :cond_b
    move v9, v4

    const/4 v4, 0x1

    .line 750
    invoke-interface {v8, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, LSLInterviewItem;

    iget-boolean v11, v11, LSLInterviewItem;->completed:Z

    if-nez v11, :cond_c

    add-int/lit8 v10, v10, 0x1

    :cond_c
    add-int/lit8 v5, v5, 0x1

    move v4, v9

    goto/16 :goto_3

    :cond_d
    move v9, v4

    const/4 v4, 0x1

    .line 736
    invoke-interface {v2, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, LSLInterviewItem;

    .line 737
    iget-object v10, v8, LSLInterviewItem;->dateKey:Ljava/lang/String;

    invoke-virtual {v10}, Ljava/lang/String;->length()I

    move-result v10

    if-eqz v10, :cond_f

    iget-object v10, v8, LSLInterviewItem;->dateKey:Ljava/lang/String;

    invoke-virtual {v10, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-nez v10, :cond_f

    invoke-virtual {v8}, LSLInterviewItem;->hasFollowUp()Z

    move-result v8

    if-eqz v8, :cond_e

    goto :goto_a

    :cond_e
    move v6, v4

    goto :goto_b

    :cond_f
    :goto_a
    add-int/lit8 v7, v7, 0x1

    :goto_b
    add-int/lit8 v5, v5, 0x1

    move v4, v9

    goto/16 :goto_0
.end method

.method private renderList()V
    .locals 5

    invoke-virtual {p0}, LSLAgendaPanel;->getContext()Landroid/content/Context;
    move-result-object v0

    iget-object v1, p0, LSLAgendaPanel;->listContainer:Landroid/widget/LinearLayout;
    invoke-virtual {v1}, Landroid/widget/LinearLayout;->removeAllViews()V

    iget-object v1, p0, LSLAgendaPanel;->store:LSLAgendaStore;
    invoke-virtual {v1}, LSLAgendaStore;->isShowCountdown()Z
    move-result v1
    if-eqz v1, :countdown_done
    iget-object v1, p0, LSLAgendaPanel;->listContainer:Landroid/widget/LinearLayout;
    invoke-direct {p0, v0}, LSLAgendaPanel;->buildCountdownBlock(Landroid/content/Context;)Landroid/view/View;
    move-result-object v2
    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
    iget-object v1, p0, LSLAgendaPanel;->listContainer:Landroid/widget/LinearLayout;
    invoke-direct {p0, v0}, LSLAgendaPanel;->createDivider(Landroid/content/Context;)LSLAgendaViews$DottedDividerView;
    move-result-object v2
    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    :countdown_done
    iget-object v1, p0, LSLAgendaPanel;->store:LSLAgendaStore;
    invoke-virtual {v1}, LSLAgendaStore;->isShowPrayerBar()Z
    move-result v1
    if-eqz v1, :prayer_done
    iget-object v1, p0, LSLAgendaPanel;->listContainer:Landroid/widget/LinearLayout;
    invoke-direct {p0, v0}, LSLAgendaPanel;->buildPrayerBar(Landroid/content/Context;)Landroid/view/View;
    move-result-object v2
    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
    iget-object v1, p0, LSLAgendaPanel;->listContainer:Landroid/widget/LinearLayout;
    invoke-direct {p0, v0}, LSLAgendaPanel;->createDivider(Landroid/content/Context;)LSLAgendaViews$DottedDividerView;
    move-result-object v2
    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    :prayer_done
    iget-object v2, p0, LSLAgendaPanel;->store:LSLAgendaStore;
    iget-object v3, p0, LSLAgendaPanel;->theme:LSLAgendaTheme;
    iget-object v4, p0, LSLAgendaPanel;->selectedDate:Ljava/util/Calendar;
    invoke-static {v0, p0, v2, v3, v4}, LSLAgendaGrid;->build(Landroid/content/Context;LSLAgendaPanel;LSLAgendaStore;LSLAgendaTheme;Ljava/util/Calendar;)Landroid/view/View;
    move-result-object v2
    iget-object v1, p0, LSLAgendaPanel;->listContainer:Landroid/widget/LinearLayout;
    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    iget-object v1, p0, LSLAgendaPanel;->listContainer:Landroid/widget/LinearLayout;
    invoke-direct {p0, v0}, LSLAgendaPanel;->buildGhostAddRow(Landroid/content/Context;)Landroid/view/View;
    move-result-object v2
    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
    iget-object v1, p0, LSLAgendaPanel;->listContainer:Landroid/widget/LinearLayout;
    invoke-direct {p0, v0}, LSLAgendaPanel;->createDivider(Landroid/content/Context;)LSLAgendaViews$DottedDividerView;
    move-result-object v2
    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    iget-object v1, p0, LSLAgendaPanel;->store:LSLAgendaStore;
    invoke-virtual {v1}, LSLAgendaStore;->isShowInterviews()Z
    move-result v1
    if-eqz v1, :interviews_done
    invoke-direct {p0, v0}, LSLAgendaPanel;->renderInterviewsSection(Landroid/content/Context;)V

    :interviews_done
    iget-object v1, p0, LSLAgendaPanel;->store:LSLAgendaStore;
    invoke-virtual {v1}, LSLAgendaStore;->isShowExpenses()Z
    move-result v1
    if-eqz v1, :expenses_done
    invoke-direct {p0, v0}, LSLAgendaPanel;->renderExpensesSection(Landroid/content/Context;)V

    :expenses_done
    iget-object v1, p0, LSLAgendaPanel;->store:LSLAgendaStore;
    invoke-virtual {v1}, LSLAgendaStore;->hasCalendarPermission()Z
    move-result v1
    if-nez v1, :utility_done
    iget-object v1, p0, LSLAgendaPanel;->listContainer:Landroid/widget/LinearLayout;
    invoke-direct {p0, v0}, LSLAgendaPanel;->buildUtilityFooter(Landroid/content/Context;)Landroid/view/View;
    move-result-object v0
    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    :utility_done
    invoke-direct {p0}, LSLAgendaPanel;->renderDailyProgressRing()V
    return-void
.end method

.method private renderWeekStrip()V
    .locals 2

    iget-object v0, p0, LSLAgendaPanel;->weekStripRow:Landroid/widget/LinearLayout;
    if-eqz v0, :week_strip_done
    invoke-virtual {v0}, Landroid/widget/LinearLayout;->removeAllViews()V
    const/16 v1, 0x8
    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    :week_strip_done
    return-void
.end method

.method private requestCalendarPermission()V
    .locals 3

    .line 1526
    invoke-direct {p0}, LSLAgendaPanel;->findActivity()Landroid/app/Activity;

    move-result-object v0

    if-eqz v0, :cond_0

    :try_start_0
    const-string v1, "android.permission.READ_CALENDAR"

    .line 1529
    filled-new-array {v1}, [Ljava/lang/String;

    move-result-object v1

    const/16 v2, 0x1ce9

    invoke-virtual {v0, v1, v2}, Landroid/app/Activity;->requestPermissions([Ljava/lang/String;I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_0
    return-void
.end method

.method private setupInsetsFallback()V
    .locals 1

    .line 99
    new-instance v0, LSLAgendaPanel$1;

    invoke-direct {v0, p0}, LSLAgendaPanel$1;-><init>(LSLAgendaPanel;)V

    invoke-virtual {p0, v0}, LSLAgendaPanel;->setOnApplyWindowInsetsListener(Landroid/view/View$OnApplyWindowInsetsListener;)V

    return-void
.end method


# virtual methods
.method public b(Lp7b;)V
    .locals 1

    .line 1763
    iput-object p1, p0, LSLAgendaPanel;->lastLauncherTheme:Lp7b;

    .line 1764
    invoke-virtual {p0}, LSLAgendaPanel;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0, p1}, LSLAgendaTheme;->resolve(Landroid/content/Context;Lp7b;)LSLAgendaTheme;

    move-result-object p1

    iput-object p1, p0, LSLAgendaPanel;->theme:LSLAgendaTheme;

    .line 1765
    invoke-direct {p0}, LSLAgendaPanel;->renderAll()V

    return-void
.end method

.method public c()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public d(IILandroid/content/Intent;)Z
    .locals 3

    const/4 v0, 0x1

    const/4 v1, -0x1

    const/16 v2, 0x534c

    if-ne p1, v2, :cond_1

    if-ne p2, v1, :cond_0

    if-eqz p3, :cond_0

    .line 1776
    invoke-virtual {p3}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 1777
    invoke-virtual {p3}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object p1

    invoke-direct {p0, p1}, LSLAgendaPanel;->importCsvFromUri(Landroid/net/Uri;)V

    :cond_0
    return v0

    :cond_1
    const/16 v2, 0x534d

    if-ne p1, v2, :cond_3

    if-ne p2, v1, :cond_2

    if-eqz p3, :cond_2

    .line 1782
    invoke-virtual {p3}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object p1

    if-eqz p1, :cond_2

    .line 1783
    invoke-virtual {p3}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object p1

    invoke-direct {p0, p1}, LSLAgendaPanel;->exportBackupToUri(Landroid/net/Uri;)V

    :cond_2
    return v0

    :cond_3
    const/16 v2, 0x534e

    if-ne p1, v2, :cond_5

    if-ne p2, v1, :cond_4

    if-eqz p3, :cond_4

    .line 1788
    invoke-virtual {p3}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object p1

    if-eqz p1, :cond_4

    .line 1789
    invoke-virtual {p3}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object p1

    invoke-direct {p0, p1}, LSLAgendaPanel;->importBackupFromUri(Landroid/net/Uri;)V

    :cond_4
    return v0

    :cond_5
    const/4 p1, 0x0

    return p1
.end method

.method public e()V
    .locals 2

    .line 1798
    iget-object v0, p0, LSLAgendaPanel;->scrollView:Landroid/widget/ScrollView;

    if-eqz v0, :cond_0

    const/4 v1, 0x0

    .line 1799
    invoke-virtual {v0, v1, v1}, Landroid/widget/ScrollView;->scrollTo(II)V

    :cond_0
    return-void
.end method

.method public h()V
    .locals 4

    .line 1805
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v0

    .line 1806
    invoke-static {v0}, LSLAgendaPanel;->normalizeMidnight(Ljava/util/Calendar;)V

    .line 1807
    iget-object v1, p0, LSLAgendaPanel;->selectedDate:Ljava/util/Calendar;

    invoke-virtual {v0}, Ljava/util/Calendar;->getTimeInMillis()J

    move-result-wide v2

    invoke-virtual {v1, v2, v3}, Ljava/util/Calendar;->setTimeInMillis(J)V

    .line 1808
    invoke-direct {p0}, LSLAgendaPanel;->renderAll()V

    return-void
.end method

.method public i(Landroid/graphics/Rect;)V
    .locals 1

    if-eqz p1, :cond_0

    .line 1756
    iget-object v0, p0, LSLAgendaPanel;->insets:Landroid/graphics/Rect;

    invoke-virtual {v0, p1}, Landroid/graphics/Rect;->set(Landroid/graphics/Rect;)V

    .line 1757
    invoke-direct {p0}, LSLAgendaPanel;->applyInsetsPadding()V

    :cond_0
    return-void
.end method

.method public j()V
    .locals 0

    return-void
.end method

.method public l(F)V
    .locals 0

    .line 1816
    invoke-virtual {p0, p1}, LSLAgendaPanel;->setAlpha(F)V

    return-void
.end method

.method public n()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public p()I
    .locals 1

    const/4 v0, 0x1

    return v0
.end method

.method public q()Lc13;
    .locals 4

    .line 1831
    iget-object v0, p0, LSLAgendaPanel;->scrollView:Landroid/widget/ScrollView;

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eqz v0, :cond_0

    const/4 v3, -0x1

    invoke-virtual {v0, v3}, Landroid/widget/ScrollView;->canScrollVertically(I)Z

    move-result v0

    if-eqz v0, :cond_0

    move v0, v2

    goto :goto_0

    :cond_0
    move v0, v1

    .line 1832
    :goto_0
    iget-object v3, p0, LSLAgendaPanel;->scrollView:Landroid/widget/ScrollView;

    if-eqz v3, :cond_1

    invoke-virtual {v3, v2}, Landroid/widget/ScrollView;->canScrollVertically(I)Z

    move-result v3

    if-eqz v3, :cond_1

    move v1, v2

    .line 1833
    :cond_1
    new-instance v3, Lc13;

    xor-int/2addr v0, v2

    xor-int/2addr v1, v2

    invoke-direct {v3, v2, v0, v2, v1}, Lc13;-><init>(ZZZZ)V

    return-object v3
.end method

.method public r(F)V
    .locals 0

    return-void
.end method

.method public s()Z
    .locals 1

    const/4 v0, 0x1

    return v0
.end method

.method public w()V
    .locals 2

    .line 1846
    invoke-virtual {p0}, LSLAgendaPanel;->getContext()Landroid/content/Context;

    move-result-object v0

    iget-object v1, p0, LSLAgendaPanel;->lastLauncherTheme:Lp7b;

    invoke-static {v0, v1}, LSLAgendaTheme;->resolve(Landroid/content/Context;Lp7b;)LSLAgendaTheme;

    move-result-object v0

    iput-object v0, p0, LSLAgendaPanel;->theme:LSLAgendaTheme;

    .line 1847
    invoke-direct {p0}, LSLAgendaPanel;->renderAll()V

    return-void
.end method

.method public x()V
    .locals 0

    return-void
.end method

.method public y()V
    .locals 0

    return-void
.end method
