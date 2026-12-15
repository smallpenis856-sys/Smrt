.class public final LSLAgendaStore;
.super Ljava/lang/Object;
.source "SLAgendaStore.java"


# static fields
.field private static final KEY_ALERTS_ENABLED:Ljava/lang/String; = "interview_alerts_enabled_v1"

.field private static final KEY_ANIM_SPEED_SCALE:Ljava/lang/String; = "anim_speed_scale_v1"

.field private static final KEY_BACKUP_REMINDER_DAYS:Ljava/lang/String; = "backup_reminder_days_v1"

.field private static final KEY_BACKUP_SNOOZE_UNTIL_MS:Ljava/lang/String; = "backup_snooze_until_v1"

.field private static final KEY_CD_CUSTOM:Ljava/lang/String; = "countdown_custom_enabled"

.field private static final KEY_CD_START:Ljava/lang/String; = "countdown_start_key"

.field private static final KEY_CD_TARGET:Ljava/lang/String; = "countdown_target_key"

.field private static final KEY_CD_TITLE:Ljava/lang/String; = "countdown_title"

.field private static final KEY_EXPENSES:Ljava/lang/String; = "expenses_json_v1"

.field private static final KEY_FIRST_SEEN_MS:Ljava/lang/String; = "mod_first_seen_ms_v1"

.field private static final KEY_INTERVIEWS:Ljava/lang/String; = "interviews_json_v1"

.field private static final KEY_ITEMS:Ljava/lang/String; = "items_json"

.field private static final KEY_LAST_BACKUP_MS:Ljava/lang/String; = "last_backup_ms_v1"

.field private static final KEY_PRAYER_CITY:Ljava/lang/String; = "prayer_city_v1"

.field private static final KEY_PRAYER_HANAFI:Ljava/lang/String; = "prayer_hanafi_v1"

.field private static final KEY_PRAYER_LAT:Ljava/lang/String; = "prayer_lat_v1"

.field private static final KEY_PRAYER_LNG:Ljava/lang/String; = "prayer_lng_v1"

.field private static final KEY_PRAYER_METHOD:Ljava/lang/String; = "prayer_method_v1"

.field private static final KEY_SEARCH_WA_ENABLED:Ljava/lang/String; = "search_wa_dialer_v1"

.field private static final KEY_SEEDED:Ljava/lang/String; = "seeded_v1"

.field private static final KEY_SHOW_COUNTDOWN:Ljava/lang/String; = "show_countdown_v1"

.field private static final KEY_SHOW_EXPENSES:Ljava/lang/String; = "show_expenses_v1"

.field private static final KEY_SHOW_INTERVIEWS:Ljava/lang/String; = "show_interviews_v1"

.field private static final KEY_SHOW_PRAYER:Ljava/lang/String; = "show_prayer_v1"

.field private static final KEY_SHOW_PROGRESS:Ljava/lang/String; = "show_progress_v1"

.field private static final KEY_WA_ACTIVE_TPL:Ljava/lang/String; = "wa_active_tpl_id_v1"

.field private static final KEY_WA_CC:Ljava/lang/String; = "wa_default_cc_v1"

.field private static final KEY_WA_TEMPLATES:Ljava/lang/String; = "wa_templates_json_v1"

.field private static final PREFS_NAME:Ljava/lang/String; = "sl_agenda_panel_v1"


# instance fields
.field private final ctx:Landroid/content/Context;

.field private final prefs:Landroid/content/SharedPreferences;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 5

    .line 69
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 70
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    iput-object p1, p0, LSLAgendaStore;->ctx:Landroid/content/Context;

    .line 71
    iget-object p1, p0, LSLAgendaStore;->ctx:Landroid/content/Context;

    const-string v0, "sl_agenda_panel_v1"

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p1

    iput-object p1, p0, LSLAgendaStore;->prefs:Landroid/content/SharedPreferences;

    .line 72
    iget-object p1, p0, LSLAgendaStore;->prefs:Landroid/content/SharedPreferences;

    const-wide/16 v0, 0x0

    const-string v2, "mod_first_seen_ms_v1"

    invoke-interface {p1, v2, v0, v1}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide v3

    cmp-long p1, v3, v0

    if-nez p1, :cond_0

    .line 73
    iget-object p1, p0, LSLAgendaStore;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    invoke-interface {p1, v2, v0, v1}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 75
    :cond_0
    invoke-direct {p0}, LSLAgendaStore;->seedIfFirstLaunch()V

    .line 76
    invoke-direct {p0}, LSLAgendaStore;->seedTemplatesIfEmpty()V

    return-void
.end method

.method private static csvEsc(Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    if-nez p0, :cond_0

    const-string p0, ""

    return-object p0

    :cond_0
    const-string v0, ","

    .line 819
    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    const-string v1, "\""

    if-nez v0, :cond_2

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_2

    const-string v0, "\n"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_1

    goto :goto_0

    :cond_1
    return-object p0

    .line 820
    :cond_2
    :goto_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v2, "\"\""

    invoke-virtual {p0, v1, v2}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static dateKey(Ljava/util/Calendar;)Ljava/lang/String;
    .locals 5

    .line 80
    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    const/4 v1, 0x3

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x1

    .line 81
    invoke-virtual {p0, v2}, Ljava/util/Calendar;->get(I)I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const/4 v4, 0x0

    aput-object v3, v1, v4

    const/4 v3, 0x2

    invoke-virtual {p0, v3}, Ljava/util/Calendar;->get(I)I

    move-result v4

    add-int/2addr v4, v2

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    aput-object v4, v1, v2

    const/4 v2, 0x5

    invoke-virtual {p0, v2}, Ljava/util/Calendar;->get(I)I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    aput-object p0, v1, v3

    const-string p0, "%04d-%02d-%02d"

    .line 80
    invoke-static {v0, p0, v1}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static daysBetween(Ljava/lang/String;Ljava/lang/String;)I
    .locals 2

    .line 102
    invoke-static {p0}, LSLAgendaStore;->parseDateKey(Ljava/lang/String;)Ljava/util/Calendar;

    move-result-object p0

    .line 103
    invoke-static {p1}, LSLAgendaStore;->parseDateKey(Ljava/lang/String;)Ljava/util/Calendar;

    move-result-object p1

    .line 104
    invoke-virtual {p1}, Ljava/util/Calendar;->getTimeInMillis()J

    move-result-wide v0

    invoke-virtual {p0}, Ljava/util/Calendar;->getTimeInMillis()J

    move-result-wide p0

    sub-long/2addr v0, p0

    long-to-double p0, v0

    const-wide v0, 0x4194997000000000L    # 8.64E7

    div-double/2addr p0, v0

    .line 105
    invoke-static {p0, p1}, Ljava/lang/Math;->round(D)J

    move-result-wide p0

    long-to-int p0, p0

    return p0
.end method

.method private static dedupKey(LSLInterviewItem;)Ljava/lang/String;
    .locals 4

    .line 541
    new-instance v0, Ljava/lang/StringBuilder;

    iget-object v1, p0, LSLInterviewItem;->phoneWa:Ljava/lang/String;

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v1, "|"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, LSLInterviewItem;->timeText:Ljava/lang/String;

    sget-object v3, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v2, v3}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p0, LSLInterviewItem;->dateKey:Ljava/lang/String;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static parseDateKey(Ljava/lang/String;)Ljava/util/Calendar;
    .locals 4

    .line 85
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v0

    const/4 v1, 0x0

    const/16 v2, 0xb

    .line 86
    invoke-virtual {v0, v2, v1}, Ljava/util/Calendar;->set(II)V

    const/16 v2, 0xc

    .line 87
    invoke-virtual {v0, v2, v1}, Ljava/util/Calendar;->set(II)V

    const/16 v2, 0xd

    .line 88
    invoke-virtual {v0, v2, v1}, Ljava/util/Calendar;->set(II)V

    const/16 v2, 0xe

    .line 89
    invoke-virtual {v0, v2, v1}, Ljava/util/Calendar;->set(II)V

    :try_start_0
    const-string v2, "-"

    .line 91
    invoke-virtual {p0, v2}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    .line 92
    array-length v2, p0

    const/4 v3, 0x3

    if-ne v2, v3, :cond_0

    .line 93
    aget-object v1, p0, v1

    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1

    const/4 v2, 0x1

    invoke-virtual {v0, v2, v1}, Ljava/util/Calendar;->set(II)V

    .line 94
    aget-object v1, p0, v2

    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1

    sub-int/2addr v1, v2

    const/4 v2, 0x2

    invoke-virtual {v0, v2, v1}, Ljava/util/Calendar;->set(II)V

    const/4 v1, 0x5

    .line 95
    aget-object p0, p0, v2

    invoke-static {p0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p0

    invoke-virtual {v0, v1, p0}, Ljava/util/Calendar;->set(II)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_0
    return-object v0
.end method

.method private queryCalendarEvents(Ljava/util/Calendar;Ljava/lang/String;)Ljava/util/List;
    .locals 23
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Calendar;",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "LSLAgendaItem;",
            ">;"
        }
    .end annotation

    .line 289
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 292
    :try_start_0
    invoke-virtual/range {p1 .. p1}, Ljava/util/Calendar;->clone()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Calendar;

    const/16 v2, 0xb

    const/4 v3, 0x0

    .line 293
    invoke-virtual {v1, v2, v3}, Ljava/util/Calendar;->set(II)V

    const/16 v2, 0xc

    .line 294
    invoke-virtual {v1, v2, v3}, Ljava/util/Calendar;->set(II)V

    const/16 v2, 0xd

    .line 295
    invoke-virtual {v1, v2, v3}, Ljava/util/Calendar;->set(II)V

    const/16 v2, 0xe

    .line 296
    invoke-virtual {v1, v2, v3}, Ljava/util/Calendar;->set(II)V

    .line 297
    invoke-virtual {v1}, Ljava/util/Calendar;->getTimeInMillis()J

    move-result-wide v1

    const-wide/32 v4, 0x5265c00

    add-long/2addr v4, v1

    const-wide/16 v6, 0x1

    sub-long/2addr v4, v6

    .line 300
    sget-object v6, Landroid/provider/CalendarContract$Instances;->CONTENT_URI:Landroid/net/Uri;

    invoke-virtual {v6}, Landroid/net/Uri;->buildUpon()Landroid/net/Uri$Builder;

    move-result-object v6

    .line 301
    invoke-static {v6, v1, v2}, Landroid/content/ContentUris;->appendId(Landroid/net/Uri$Builder;J)Landroid/net/Uri$Builder;

    .line 302
    invoke-static {v6, v4, v5}, Landroid/content/ContentUris;->appendId(Landroid/net/Uri$Builder;J)Landroid/net/Uri$Builder;

    const-string v1, "event_id"

    const-string v2, "title"

    const-string v4, "begin"

    const-string v5, "allDay"

    const-string v13, "end"

    .line 308
    filled-new-array {v1, v2, v4, v5, v13}, [Ljava/lang/String;

    move-result-object v9
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    move-object/from16 v1, p0

    .line 311
    :try_start_1
    iget-object v2, v1, LSLAgendaStore;->ctx:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v7

    .line 312
    invoke-virtual {v6}, Landroid/net/Uri$Builder;->build()Landroid/net/Uri;

    move-result-object v8

    const-string v10, "visible = 1"

    const/4 v11, 0x0

    const-string v12, "begin ASC"

    .line 311
    invoke-virtual/range {v7 .. v12}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 319
    :try_start_2
    new-instance v4, Ljava/text/SimpleDateFormat;

    const-string v5, "HH:mm"

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v6

    invoke-direct {v4, v5, v6}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    if-eqz v2, :cond_5

    .line 321
    :cond_0
    :goto_0
    invoke-interface {v2}, Landroid/database/Cursor;->moveToNext()Z

    move-result v5

    if-nez v5, :cond_1

    goto :goto_4

    .line 322
    :cond_1
    invoke-interface {v2, v3}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v5

    const/4 v7, 0x1

    .line 323
    invoke-interface {v2, v7}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v8

    const/4 v9, 0x2

    .line 324
    invoke-interface {v2, v9}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v9

    const/4 v11, 0x3

    .line 325
    invoke-interface {v2, v11}, Landroid/database/Cursor;->getInt(I)I

    move-result v11

    const/4 v12, 0x4

    invoke-interface {v2, v12}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v19

    if-eqz v11, :cond_2

    move v11, v7

    goto :goto_1

    :cond_2
    move v11, v3

    :goto_1
    move/from16 v18, v11

    if-eqz v8, :cond_0

    .line 326
    invoke-virtual {v8}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v12}, Ljava/lang/String;->length()I

    move-result v12

    if-nez v12, :cond_3

    goto :goto_0

    :cond_3
    if-eqz v11, :cond_4

    const-string v11, "All day"

    :goto_2
    move-object/from16 v16, v11

    goto :goto_3

    .line 328
    :cond_4
    new-instance v11, Ljava/util/Date;

    invoke-direct {v11, v9, v10}, Ljava/util/Date;-><init>(J)V

    invoke-virtual {v4, v11}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v11

    goto :goto_2

    .line 329
    :goto_3
    new-instance v12, Ljava/util/Calendar;

    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v12

    move-wide/from16 v13, v9

    invoke-virtual {v12, v13, v14}, Ljava/util/Calendar;->setTimeInMillis(J)V

    invoke-static {v12}, LSLAgendaStore;->dateKey(Ljava/util/Calendar;)Ljava/lang/String;

    move-result-object v15

    cmp-long v12, v19, v9

    if-lez v12, :calendar_end_invalid

    const-wide/16 v21, 0x1

    sub-long v21, v19, v21

    new-instance v12, Ljava/util/Calendar;

    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v12

    move-wide/from16 v13, v21

    invoke-virtual {v12, v13, v14}, Ljava/util/Calendar;->setTimeInMillis(J)V

    invoke-static {v12}, LSLAgendaStore;->dateKey(Ljava/util/Calendar;)Ljava/lang/String;

    move-result-object v21

    if-eqz v18, :calendar_end_time

    const-string v22, "All day"

    goto :calendar_end_ready

    :calendar_end_time
    new-instance v12, Ljava/util/Date;

    move-wide/from16 v13, v19

    invoke-direct {v12, v13, v14}, Ljava/util/Date;-><init>(J)V

    invoke-virtual {v4, v12}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v22

    goto :calendar_end_ready

    :calendar_end_invalid
    move-object/from16 v21, v15

    move-object/from16 v22, v16

    :calendar_end_ready
    new-instance v11, LSLAgendaItem;

    .line 330
    new-instance v12, Ljava/lang/StringBuilder;

    const-string v13, "cal_"

    invoke-direct {v12, v13}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v12, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v13, "_"

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v9, v10}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v13

    .line 331
    invoke-virtual {v8}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v14

    const/16 v17, 0x1

    const/16 v18, 0x0

    move-object v12, v11

    .line 329
    invoke-direct/range {v12 .. v18}, LSLAgendaItem;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IZ)V

    move-object/from16 v12, v15

    move-object/from16 v13, v21

    invoke-virtual {v12, v13}, Ljava/lang/String;->compareTo(Ljava/lang/String;)I

    move-result v12

    if-gez v12, :calendar_not_spanning

    move-object/from16 v12, v21

    iput-object v12, v11, LSLAgendaItem;->spanEndKey:Ljava/lang/String;

    :calendar_not_spanning
    move-object/from16 v12, v22

    iput-object v12, v11, LSLAgendaItem;->endTimeText:Ljava/lang/String;

    .line 337
    iput-wide v5, v11, LSLAgendaItem;->calendarEventId:J

    .line 338
    iput-boolean v7, v11, LSLAgendaItem;->isSystemCalendar:Z

    .line 339
    invoke-interface {v0, v11}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    goto :goto_0

    :cond_5
    :goto_4
    if-eqz v2, :cond_6

    .line 345
    :goto_5
    :try_start_3
    invoke-interface {v2}, Landroid/database/Cursor;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_3

    goto :goto_6

    :catchall_0
    move-object/from16 v1, p0

    :catchall_1
    const/4 v2, 0x0

    :catchall_2
    if-eqz v2, :cond_6

    goto :goto_5

    :catchall_3
    :cond_6
    :goto_6
    return-object v0
.end method

.method private seedIfFirstLaunch()V
    .locals 18

    move-object/from16 v0, p0

    .line 109
    iget-object v1, v0, LSLAgendaStore;->prefs:Landroid/content/SharedPreferences;

    const-string v2, "seeded_v1"

    const/4 v3, 0x0

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    if-eqz v1, :cond_0

    return-void

    .line 110
    :cond_0
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v1

    .line 111
    invoke-static {v1}, LSLAgendaStore;->dateKey(Ljava/util/Calendar;)Ljava/lang/String;

    move-result-object v6

    .line 113
    invoke-virtual {v1}, Ljava/util/Calendar;->clone()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/Calendar;

    const/4 v4, -0x1

    const/4 v5, 0x6

    .line 114
    invoke-virtual {v3, v5, v4}, Ljava/util/Calendar;->add(II)V

    .line 115
    invoke-static {v3}, LSLAgendaStore;->dateKey(Ljava/util/Calendar;)Ljava/lang/String;

    move-result-object v10

    .line 117
    invoke-virtual {v1}, Ljava/util/Calendar;->clone()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Calendar;

    const/4 v3, -0x7

    .line 118
    invoke-virtual {v1, v5, v3}, Ljava/util/Calendar;->add(II)V

    .line 119
    invoke-static {v1}, LSLAgendaStore;->dateKey(Ljava/util/Calendar;)Ljava/lang/String;

    move-result-object v14

    .line 121
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 122
    new-instance v11, LSLAgendaItem;

    const/4 v8, 0x0

    const/4 v9, 0x0

    const-string v4, "seed_1"

    const-string v5, "Wake up"

    const-string v7, "09:00"

    move-object v3, v11

    invoke-direct/range {v3 .. v9}, LSLAgendaItem;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IZ)V

    invoke-interface {v1, v11}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 123
    new-instance v3, LSLAgendaItem;

    const/4 v12, 0x2

    const/4 v13, 0x0

    const-string v8, "seed_2"

    const-string v9, "Finish assignment"

    const-string v11, ""

    move-object v7, v3

    invoke-direct/range {v7 .. v13}, LSLAgendaItem;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IZ)V

    invoke-interface {v1, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 124
    new-instance v3, LSLAgendaItem;

    const/16 v16, 0x2

    const/16 v17, 0x0

    const-string v12, "seed_3"

    const-string v13, "Make pasta"

    const-string v15, ""

    move-object v11, v3

    invoke-direct/range {v11 .. v17}, LSLAgendaItem;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IZ)V

    invoke-interface {v1, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 126
    invoke-virtual {v0, v1}, LSLAgendaStore;->saveUserItems(Ljava/util/List;)V

    .line 127
    iget-object v1, v0, LSLAgendaStore;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const/4 v3, 0x1

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method

.method private seedTemplatesIfEmpty()V
    .locals 6

    .line 131
    iget-object v0, p0, LSLAgendaStore;->prefs:Landroid/content/SharedPreferences;

    const-string v1, "wa_templates_json_v1"

    invoke-interface {v0, v1}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 132
    :cond_0
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 133
    new-instance v1, LSLWaTemplate;

    const-string v2, "tpl_reminder"

    const-string v3, "Interview Reminder"

    const-string v4, "Assalam-o-Alaikum {name}, this is a reminder for your interview scheduled at {time}. Please confirm your availability."

    .line 134
    invoke-direct {v1, v2, v3, v4}, LSLWaTemplate;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 133
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 135
    new-instance v1, LSLWaTemplate;

    const-string v3, "tpl_reschedule"

    const-string v4, "Reschedule"

    const-string v5, "Assalam-o-Alaikum {name}, we would like to reschedule your interview. Please let us know a suitable time."

    .line 136
    invoke-direct {v1, v3, v4, v5}, LSLWaTemplate;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 135
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 137
    new-instance v1, LSLWaTemplate;

    const-string v3, "tpl_shortlist"

    const-string v4, "Shortlisted"

    const-string v5, "Assalam-o-Alaikum {name}, congratulations! You have been shortlisted for the next round. We will share further details shortly."

    .line 138
    invoke-direct {v1, v3, v4, v5}, LSLWaTemplate;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 137
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 139
    new-instance v1, LSLWaTemplate;

    const-string v3, "tpl_empty"

    const-string v4, "Direct Chat (No Message)"

    const-string v5, ""

    invoke-direct {v1, v3, v4, v5}, LSLWaTemplate;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 140
    invoke-virtual {p0, v0}, LSLAgendaStore;->saveWaTemplates(Ljava/util/List;)V

    .line 141
    iget-object v0, p0, LSLAgendaStore;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "wa_active_tpl_id_v1"

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method

.method private static sortInterviews(Ljava/util/List;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "LSLInterviewItem;",
            ">;)V"
        }
    .end annotation

    .line 472
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    .line 473
    new-instance v2, LSLAgendaStore$2;

    invoke-direct {v2, v0, v1}, LSLAgendaStore$2;-><init>(J)V

    invoke-static {p0, v2}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    return-void
.end method


# virtual methods
.method public clearInterviews(Z)V
    .locals 2

    if-nez p1, :cond_0

    .line 605
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {p0, p1}, LSLAgendaStore;->saveAllInterviews(Ljava/util/List;)V

    return-void

    .line 608
    :cond_0
    invoke-virtual {p0}, LSLAgendaStore;->loadAllInterviews()Ljava/util/List;

    move-result-object p1

    .line 609
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    :goto_0
    if-gez v0, :cond_1

    .line 614
    invoke-virtual {p0, p1}, LSLAgendaStore;->saveAllInterviews(Ljava/util/List;)V

    return-void

    .line 610
    :cond_1
    invoke-interface {p1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, LSLInterviewItem;

    iget-boolean v1, v1, LSLInterviewItem;->completed:Z

    if-eqz v1, :cond_2

    .line 611
    invoke-interface {p1, v0}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    :cond_2
    add-int/lit8 v0, v0, -0x1

    goto :goto_0
.end method

.method public deleteExpense(Ljava/lang/String;)V
    .locals 3

    .line 795
    invoke-virtual {p0}, LSLAgendaStore;->loadAllExpenses()Ljava/util/List;

    move-result-object v0

    .line 796
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    :goto_0
    if-gez v1, :cond_0

    .line 799
    invoke-virtual {p0, v0}, LSLAgendaStore;->saveAllExpenses(Ljava/util/List;)V

    return-void

    .line 797
    :cond_0
    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, LSLExpenseItem;

    iget-object v2, v2, LSLExpenseItem;->id:Ljava/lang/String;

    invoke-virtual {v2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v0, v1}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    :cond_1
    add-int/lit8 v1, v1, -0x1

    goto :goto_0
.end method

.method public deleteInterview(Ljava/lang/String;)V
    .locals 3

    .line 594
    invoke-virtual {p0}, LSLAgendaStore;->loadAllInterviews()Ljava/util/List;

    move-result-object v0

    .line 595
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    :goto_0
    if-gez v1, :cond_0

    .line 600
    invoke-virtual {p0, v0}, LSLAgendaStore;->saveAllInterviews(Ljava/util/List;)V

    return-void

    .line 596
    :cond_0
    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, LSLInterviewItem;

    iget-object v2, v2, LSLInterviewItem;->id:Ljava/lang/String;

    invoke-virtual {v2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 597
    invoke-interface {v0, v1}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    :cond_1
    add-int/lit8 v1, v1, -0x1

    goto :goto_0
.end method

.method public deleteItem(Ljava/lang/String;)V
    .locals 3

    .line 210
    invoke-virtual {p0}, LSLAgendaStore;->loadUserItems()Ljava/util/List;

    move-result-object v0

    .line 211
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    :goto_0
    if-gez v1, :cond_0

    .line 216
    invoke-virtual {p0, v0}, LSLAgendaStore;->saveUserItems(Ljava/util/List;)V

    return-void

    .line 212
    :cond_0
    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, LSLAgendaItem;

    iget-object v2, v2, LSLAgendaItem;->id:Ljava/lang/String;

    invoke-virtual {v2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 213
    invoke-interface {v0, v1}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    :cond_1
    add-int/lit8 v1, v1, -0x1

    goto :goto_0
.end method

.method public deleteWaTemplate(Ljava/lang/String;)V
    .locals 3

    .line 693
    invoke-virtual {p0}, LSLAgendaStore;->loadWaTemplates()Ljava/util/List;

    move-result-object v0

    .line 694
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    :goto_0
    if-gez v1, :cond_1

    .line 697
    invoke-virtual {p0, v0}, LSLAgendaStore;->saveWaTemplates(Ljava/util/List;)V

    .line 698
    invoke-virtual {p0}, LSLAgendaStore;->getActiveWaTemplateId()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_0

    const/4 p1, 0x0

    .line 699
    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, LSLWaTemplate;

    iget-object p1, p1, LSLWaTemplate;->id:Ljava/lang/String;

    invoke-virtual {p0, p1}, LSLAgendaStore;->setActiveWaTemplateId(Ljava/lang/String;)V

    :cond_0
    return-void

    .line 695
    :cond_1
    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, LSLWaTemplate;

    iget-object v2, v2, LSLWaTemplate;->id:Ljava/lang/String;

    invoke-virtual {v2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-interface {v0, v1}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    :cond_2
    add-int/lit8 v1, v1, -0x1

    goto :goto_0
.end method

.method public exportExpensesCsv()Ljava/lang/String;
    .locals 6

    .line 803
    invoke-virtual {p0}, LSLAgendaStore;->loadAllExpenses()Ljava/util/List;

    move-result-object v0

    .line 804
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Date,Time,Category,Description,Amount (PKR)\n"

    .line 805
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v2, 0x0

    .line 806
    :goto_0
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v3

    if-lt v2, v3, :cond_0

    .line 814
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 807
    :cond_0
    invoke-interface {v0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, LSLExpenseItem;

    .line 808
    iget-object v4, v3, LSLExpenseItem;->dateKey:Ljava/lang/String;

    invoke-static {v4}, LSLAgendaStore;->csvEsc(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v4, 0x2c

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 809
    iget-object v5, v3, LSLExpenseItem;->timeText:Ljava/lang/String;

    invoke-static {v5}, LSLAgendaStore;->csvEsc(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 810
    iget-object v5, v3, LSLExpenseItem;->category:Ljava/lang/String;

    invoke-static {v5}, LSLAgendaStore;->csvEsc(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 811
    iget-object v5, v3, LSLExpenseItem;->title:Ljava/lang/String;

    invoke-static {v5}, LSLAgendaStore;->csvEsc(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 812
    iget-wide v3, v3, LSLExpenseItem;->amount:J

    invoke-virtual {v1, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const/16 v3, 0xa

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    add-int/lit8 v2, v2, 0x1

    goto :goto_0
.end method

.method public exportFullBackupJson()Ljava/lang/String;
    .locals 6

    const-string v0, "[]"

    .line 879
    :try_start_0
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    const-string v2, "schema"

    const-string v3, "smart_launcher_today_mod_v1"

    .line 880
    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v2, "exportedAt"

    .line 881
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    invoke-virtual {v1, v2, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    const-string v2, "items"

    .line 882
    new-instance v3, Lorg/json/JSONArray;

    iget-object v4, p0, LSLAgendaStore;->prefs:Landroid/content/SharedPreferences;

    const-string v5, "items_json"

    invoke-interface {v4, v5, v0}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, v4}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v2, "interviews"

    .line 883
    new-instance v3, Lorg/json/JSONArray;

    iget-object v4, p0, LSLAgendaStore;->prefs:Landroid/content/SharedPreferences;

    const-string v5, "interviews_json_v1"

    invoke-interface {v4, v5, v0}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, v4}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v2, "waTemplates"

    .line 884
    new-instance v3, Lorg/json/JSONArray;

    iget-object v4, p0, LSLAgendaStore;->prefs:Landroid/content/SharedPreferences;

    const-string v5, "wa_templates_json_v1"

    invoke-interface {v4, v5, v0}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, v4}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v2, "waActiveTemplateId"

    .line 885
    invoke-virtual {p0}, LSLAgendaStore;->getActiveWaTemplateId()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v2, "defaultCountryCode"

    .line 886
    invoke-virtual {p0}, LSLAgendaStore;->getDefaultCountryCode()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v2, "alertsEnabled"

    .line 887
    invoke-virtual {p0}, LSLAgendaStore;->isInterviewAlertsEnabled()Z

    move-result v3

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    const-string v2, "expenses"

    .line 888
    new-instance v3, Lorg/json/JSONArray;

    iget-object v4, p0, LSLAgendaStore;->prefs:Landroid/content/SharedPreferences;

    const-string v5, "expenses_json_v1"

    invoke-interface {v4, v5, v0}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {v3, v0}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 890
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    const-string v2, "custom"

    .line 891
    invoke-virtual {p0}, LSLAgendaStore;->isCustomCountdownEnabled()Z

    move-result v3

    invoke-virtual {v0, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    const-string v2, "title"

    .line 892
    invoke-virtual {p0}, LSLAgendaStore;->getCustomCountdownTitle()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v2, "target"

    .line 893
    invoke-virtual {p0}, LSLAgendaStore;->getCustomCountdownTargetKey()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v2, "start"

    .line 894
    invoke-virtual {p0}, LSLAgendaStore;->getCustomCountdownStartKey()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v2, "countdown"

    .line 895
    invoke-virtual {v1, v2, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 897
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    const-string v2, "city"

    .line 898
    invoke-virtual {p0}, LSLAgendaStore;->getPrayerCity()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v2, "lat"

    .line 899
    invoke-virtual {p0}, LSLAgendaStore;->getPrayerLat()D

    move-result-wide v3

    invoke-virtual {v0, v2, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    const-string v2, "lng"

    .line 900
    invoke-virtual {p0}, LSLAgendaStore;->getPrayerLng()D

    move-result-wide v3

    invoke-virtual {v0, v2, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    const-string v2, "hanafi"

    .line 901
    invoke-virtual {p0}, LSLAgendaStore;->isPrayerHanafi()Z

    move-result v3

    invoke-virtual {v0, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    const-string v2, "method"

    .line 902
    invoke-virtual {p0}, LSLAgendaStore;->getPrayerMethod()I

    move-result v3

    invoke-virtual {v0, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string v2, "prayer"

    .line 903
    invoke-virtual {v1, v2, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 905
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    const-string v2, "searchWaDialer"

    .line 906
    invoke-virtual {p0}, LSLAgendaStore;->isSearchWaDialerEnabled()Z

    move-result v3

    invoke-virtual {v0, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    const-string v2, "animSpeedScale"

    .line 907
    invoke-virtual {p0}, LSLAgendaStore;->getAnimSpeedScale()F

    move-result v3

    float-to-double v3, v3

    invoke-virtual {v0, v2, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    const-string v2, "showCountdown"

    .line 908
    invoke-virtual {p0}, LSLAgendaStore;->isShowCountdown()Z

    move-result v3

    invoke-virtual {v0, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    const-string v2, "showPrayer"

    .line 909
    invoke-virtual {p0}, LSLAgendaStore;->isShowPrayerBar()Z

    move-result v3

    invoke-virtual {v0, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    const-string v2, "showProgress"

    .line 910
    invoke-virtual {p0}, LSLAgendaStore;->isShowProgressRing()Z

    move-result v3

    invoke-virtual {v0, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    const-string v2, "showInterviews"

    .line 911
    invoke-virtual {p0}, LSLAgendaStore;->isShowInterviews()Z

    move-result v3

    invoke-virtual {v0, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    const-string v2, "showExpenses"

    .line 912
    invoke-virtual {p0}, LSLAgendaStore;->isShowExpenses()Z

    move-result v3

    invoke-virtual {v0, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    const-string v2, "backupReminderDays"

    .line 913
    invoke-virtual {p0}, LSLAgendaStore;->getBackupReminderDays()I

    move-result v3

    invoke-virtual {v0, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string v2, "modSettings"

    .line 914
    invoke-virtual {v1, v2, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const/4 v0, 0x2

    .line 916
    invoke-virtual {v1, v0}, Lorg/json/JSONObject;->toString(I)Ljava/lang/String;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object v0

    :catchall_0
    const-string v0, "{}"

    return-object v0
.end method

.method public findInterviewById(Ljava/lang/String;)LSLInterviewItem;
    .locals 4

    const/4 v0, 0x0

    if-eqz p1, :cond_3

    .line 449
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_0

    goto :goto_1

    .line 450
    :cond_0
    invoke-virtual {p0}, LSLAgendaStore;->loadAllInterviews()Ljava/util/List;

    move-result-object v1

    const/4 v2, 0x0

    .line 451
    :goto_0
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v3

    if-lt v2, v3, :cond_1

    return-object v0

    .line 452
    :cond_1
    invoke-interface {v1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, LSLInterviewItem;

    iget-object v3, v3, LSLInterviewItem;->id:Ljava/lang/String;

    invoke-virtual {p1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_2

    invoke-interface {v1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, LSLInterviewItem;

    return-object p1

    :cond_2
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_3
    :goto_1
    return-object v0
.end method

.method public formatLastBackupAge()Ljava/lang/String;
    .locals 6

    .line 1111
    invoke-virtual {p0}, LSLAgendaStore;->getLastBackupMs()J

    move-result-wide v0

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-gtz v4, :cond_0

    const-string v0, "Never"

    return-object v0

    .line 1113
    :cond_0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    sub-long/2addr v4, v0

    const-wide/32 v0, 0x5265c00

    div-long/2addr v4, v0

    cmp-long v0, v4, v2

    if-gtz v0, :cond_1

    const-string v0, "Today"

    return-object v0

    :cond_1
    const-wide/16 v0, 0x1

    cmp-long v0, v4, v0

    if-nez v0, :cond_2

    const-string v0, "Yesterday"

    return-object v0

    .line 1116
    :cond_2
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-static {v4, v5}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v1, "d ago"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getActiveWaTemplate()LSLWaTemplate;
    .locals 5

    .line 665
    invoke-virtual {p0}, LSLAgendaStore;->getActiveWaTemplateId()Ljava/lang/String;

    move-result-object v0

    .line 666
    invoke-virtual {p0}, LSLAgendaStore;->loadWaTemplates()Ljava/util/List;

    move-result-object v1

    const/4 v2, 0x0

    move v3, v2

    .line 667
    :goto_0
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v4

    if-lt v3, v4, :cond_1

    .line 670
    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    goto :goto_1

    :cond_0
    invoke-interface {v1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, LSLWaTemplate;

    :goto_1
    return-object v0

    .line 668
    :cond_1
    invoke-interface {v1, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, LSLWaTemplate;

    iget-object v4, v4, LSLWaTemplate;->id:Ljava/lang/String;

    invoke-virtual {v4, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_2

    invoke-interface {v1, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, LSLWaTemplate;

    return-object v0

    :cond_2
    add-int/lit8 v3, v3, 0x1

    goto :goto_0
.end method

.method public getActiveWaTemplateId()Ljava/lang/String;
    .locals 3

    .line 657
    iget-object v0, p0, LSLAgendaStore;->prefs:Landroid/content/SharedPreferences;

    const-string v1, "wa_active_tpl_id_v1"

    const-string v2, "tpl_reminder"

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getAnimSpeedScale()F
    .locals 3

    .line 1014
    iget-object v0, p0, LSLAgendaStore;->prefs:Landroid/content/SharedPreferences;

    const-string v1, "anim_speed_scale_v1"

    const/high16 v2, 0x3f000000    # 0.5f

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getFloat(Ljava/lang/String;F)F

    move-result v0

    return v0
.end method

.method public getBackupReminderDays()I
    .locals 3

    .line 1064
    iget-object v0, p0, LSLAgendaStore;->prefs:Landroid/content/SharedPreferences;

    const-string v1, "backup_reminder_days_v1"

    const/4 v2, 0x7

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    return v0
.end method

.method public getCustomCountdownStartKey()Ljava/lang/String;
    .locals 3

    .line 368
    iget-object v0, p0, LSLAgendaStore;->prefs:Landroid/content/SharedPreferences;

    const-string v1, "countdown_start_key"

    const-string v2, ""

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getCustomCountdownTargetKey()Ljava/lang/String;
    .locals 3

    .line 364
    iget-object v0, p0, LSLAgendaStore;->prefs:Landroid/content/SharedPreferences;

    const-string v1, "countdown_target_key"

    const-string v2, ""

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getCustomCountdownTitle()Ljava/lang/String;
    .locals 3

    .line 360
    iget-object v0, p0, LSLAgendaStore;->prefs:Landroid/content/SharedPreferences;

    const-string v1, "countdown_title"

    const-string v2, ""

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getDefaultCountryCode()Ljava/lang/String;
    .locals 3

    .line 395
    iget-object v0, p0, LSLAgendaStore;->prefs:Landroid/content/SharedPreferences;

    const-string v1, "wa_default_cc_v1"

    const-string v2, ""

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 396
    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_0

    .line 397
    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_0
    const-string v0, "92"

    return-object v0
.end method

.method public getExpenseTotalForDate(Ljava/lang/String;)J
    .locals 6

    .line 759
    invoke-virtual {p0}, LSLAgendaStore;->loadAllExpenses()Ljava/util/List;

    move-result-object v0

    const-wide/16 v1, 0x0

    const/4 v3, 0x0

    .line 760
    :goto_0
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v4

    if-lt v3, v4, :cond_0

    return-wide v1

    .line 761
    :cond_0
    invoke-interface {v0, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, LSLExpenseItem;

    iget-object v4, v4, LSLExpenseItem;->dateKey:Ljava/lang/String;

    invoke-virtual {p1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_1

    invoke-interface {v0, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, LSLExpenseItem;

    iget-wide v4, v4, LSLExpenseItem;->amount:J

    add-long/2addr v1, v4

    :cond_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0
.end method

.method public getExpenseTotalForMonth(Ljava/lang/String;)J
    .locals 6

    .line 768
    invoke-virtual {p0}, LSLAgendaStore;->loadAllExpenses()Ljava/util/List;

    move-result-object v0

    const-wide/16 v1, 0x0

    const/4 v3, 0x0

    .line 769
    :goto_0
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v4

    if-lt v3, v4, :cond_0

    return-wide v1

    .line 770
    :cond_0
    invoke-interface {v0, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, LSLExpenseItem;

    iget-object v4, v4, LSLExpenseItem;->dateKey:Ljava/lang/String;

    invoke-virtual {v4, p1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_1

    invoke-interface {v0, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, LSLExpenseItem;

    iget-wide v4, v4, LSLExpenseItem;->amount:J

    add-long/2addr v1, v4

    :cond_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0
.end method

.method public getExpensesForDate(Ljava/lang/String;)Ljava/util/List;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "LSLExpenseItem;",
            ">;"
        }
    .end annotation

    .line 749
    invoke-virtual {p0}, LSLAgendaStore;->loadAllExpenses()Ljava/util/List;

    move-result-object v0

    .line 750
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 751
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v2

    add-int/lit8 v2, v2, -0x1

    :goto_0
    if-gez v2, :cond_0

    return-object v1

    .line 752
    :cond_0
    invoke-interface {v0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, LSLExpenseItem;

    iget-object v3, v3, LSLExpenseItem;->dateKey:Ljava/lang/String;

    invoke-virtual {p1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1

    invoke-interface {v0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, LSLExpenseItem;

    invoke-interface {v1, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_1
    add-int/lit8 v2, v2, -0x1

    goto :goto_0
.end method

.method public getInterviewsForView(Ljava/util/Calendar;Z)Ljava/util/List;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Calendar;",
            "Z)",
            "Ljava/util/List<",
            "LSLInterviewItem;",
            ">;"
        }
    .end annotation

    .line 458
    invoke-virtual {p0}, LSLAgendaStore;->loadAllInterviews()Ljava/util/List;

    move-result-object v0

    if-eqz p2, :cond_0

    return-object v0

    .line 460
    :cond_0
    invoke-static {p1}, LSLAgendaStore;->dateKey(Ljava/util/Calendar;)Ljava/lang/String;

    move-result-object p1

    .line 461
    new-instance p2, Ljava/util/ArrayList;

    invoke-direct {p2}, Ljava/util/ArrayList;-><init>()V

    const/4 v1, 0x0

    .line 462
    :goto_0
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v2

    if-lt v1, v2, :cond_1

    return-object p2

    .line 463
    :cond_1
    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, LSLInterviewItem;

    .line 464
    iget-object v3, v2, LSLInterviewItem;->dateKey:Ljava/lang/String;

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v3

    if-eqz v3, :cond_2

    iget-object v3, v2, LSLInterviewItem;->dateKey:Ljava/lang/String;

    invoke-virtual {v3, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_2

    invoke-virtual {v2}, LSLInterviewItem;->hasFollowUp()Z

    move-result v3

    if-eqz v3, :cond_3

    .line 465
    :cond_2
    invoke-interface {p2, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_3
    add-int/lit8 v1, v1, 0x1

    goto :goto_0
.end method

.method public getItemsForDate(Ljava/util/Calendar;)Ljava/util/List;
    .locals 18
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Calendar;",
            ")",
            "Ljava/util/List<",
            "LSLAgendaItem;",
            ">;"
        }
    .end annotation

    move-object/from16 v0, p0

    .line 240
    invoke-static/range {p1 .. p1}, LSLAgendaStore;->dateKey(Ljava/util/Calendar;)Ljava/lang/String;

    move-result-object v1

    .line 241
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v2

    invoke-static {v2}, LSLAgendaStore;->dateKey(Ljava/util/Calendar;)Ljava/lang/String;

    move-result-object v2

    .line 242
    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    .line 244
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    .line 246
    invoke-virtual/range {p0 .. p0}, LSLAgendaStore;->hasCalendarPermission()Z

    move-result v5

    if-eqz v5, :cond_0

    move-object/from16 v5, p1

    .line 247
    invoke-direct {v0, v5, v1}, LSLAgendaStore;->queryCalendarEvents(Ljava/util/Calendar;Ljava/lang/String;)Ljava/util/List;

    move-result-object v5

    invoke-interface {v4, v5}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 250
    :cond_0
    invoke-virtual/range {p0 .. p0}, LSLAgendaStore;->loadUserItems()Ljava/util/List;

    move-result-object v5

    const/4 v6, 0x0

    .line 251
    :goto_0
    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v7

    if-lt v6, v7, :cond_1

    .line 271
    new-instance v1, LSLAgendaStore$1;

    invoke-direct {v1, v0}, LSLAgendaStore$1;-><init>(LSLAgendaStore;)V

    invoke-static {v4, v1}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    return-object v4

    .line 252
    :cond_1
    invoke-interface {v5, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, LSLAgendaItem;

    .line 253
    iget v8, v7, LSLAgendaItem;->type:I

    if-nez v8, :cond_3

    .line 254
    iget-object v8, v7, LSLAgendaItem;->dateKey:Ljava/lang/String;

    invoke-virtual {v8, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_2

    iget-object v8, v7, LSLAgendaItem;->id:Ljava/lang/String;

    const-string v9, "seed_1"

    invoke-virtual {v8, v9}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v8

    if-nez v8, :cond_2

    iget-object v8, v7, LSLAgendaItem;->dateKey:Ljava/lang/String;

    invoke-virtual {v8, v1}, Ljava/lang/String;->compareTo(Ljava/lang/String;)I

    move-result v8

    if-gtz v8, :cond_6

    .line 255
    :cond_2
    new-instance v8, LSLAgendaItem;

    iget-object v10, v7, LSLAgendaItem;->id:Ljava/lang/String;

    iget-object v11, v7, LSLAgendaItem;->title:Ljava/lang/String;

    iget-object v12, v7, LSLAgendaItem;->dateKey:Ljava/lang/String;

    iget-object v13, v7, LSLAgendaItem;->timeText:Ljava/lang/String;

    iget v14, v7, LSLAgendaItem;->type:I

    iget-boolean v15, v7, LSLAgendaItem;->completed:Z

    move-object v9, v8

    invoke-direct/range {v9 .. v15}, LSLAgendaItem;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IZ)V

    .line 256
    invoke-interface {v4, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto/16 :goto_2

    .line 258
    :cond_3
    iget-object v8, v7, LSLAgendaItem;->dateKey:Ljava/lang/String;

    invoke-virtual {v8, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_4

    .line 259
    new-instance v8, LSLAgendaItem;

    iget-object v10, v7, LSLAgendaItem;->id:Ljava/lang/String;

    iget-object v11, v7, LSLAgendaItem;->title:Ljava/lang/String;

    iget-object v12, v7, LSLAgendaItem;->dateKey:Ljava/lang/String;

    iget-object v13, v7, LSLAgendaItem;->timeText:Ljava/lang/String;

    iget v14, v7, LSLAgendaItem;->type:I

    iget-boolean v15, v7, LSLAgendaItem;->completed:Z

    move-object v9, v8

    invoke-direct/range {v9 .. v15}, LSLAgendaItem;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IZ)V

    .line 260
    invoke-interface {v4, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_2

    :cond_4
    if-eqz v3, :cond_6

    .line 261
    iget v8, v7, LSLAgendaItem;->type:I

    const/4 v9, 0x2

    if-ne v8, v9, :cond_6

    iget-boolean v8, v7, LSLAgendaItem;->completed:Z

    if-nez v8, :cond_6

    .line 262
    iget-object v8, v7, LSLAgendaItem;->dateKey:Ljava/lang/String;

    invoke-static {v8, v2}, LSLAgendaStore;->daysBetween(Ljava/lang/String;Ljava/lang/String;)I

    move-result v8

    const/4 v9, 0x1

    if-lt v8, v9, :cond_6

    .line 264
    new-instance v15, LSLAgendaItem;

    iget-object v11, v7, LSLAgendaItem;->id:Ljava/lang/String;

    iget-object v12, v7, LSLAgendaItem;->title:Ljava/lang/String;

    iget-object v13, v7, LSLAgendaItem;->dateKey:Ljava/lang/String;

    iget-object v14, v7, LSLAgendaItem;->timeText:Ljava/lang/String;

    iget v10, v7, LSLAgendaItem;->type:I

    iget-boolean v7, v7, LSLAgendaItem;->completed:Z

    move/from16 v16, v10

    move-object v10, v15

    move-object/from16 v17, v15

    move/from16 v15, v16

    move/from16 v16, v7

    invoke-direct/range {v10 .. v16}, LSLAgendaItem;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IZ)V

    if-ne v8, v9, :cond_5

    const-string v7, "Yesterday"

    goto :goto_1

    .line 265
    :cond_5
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-static {v8}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v8

    invoke-direct {v7, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v8, " days ago"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    :goto_1
    move-object v8, v7

    move-object/from16 v7, v17

    iput-object v8, v7, LSLAgendaItem;->overdueLabel:Ljava/lang/String;

    .line 266
    invoke-interface {v4, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_6
    :goto_2
    add-int/lit8 v6, v6, 0x1

    goto/16 :goto_0
.end method

.method public getLastBackupMs()J
    .locals 4

    .line 1072
    iget-object v0, p0, LSLAgendaStore;->prefs:Landroid/content/SharedPreferences;

    const-string v1, "last_backup_ms_v1"

    const-wide/16 v2, 0x0

    invoke-interface {v0, v1, v2, v3}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide v0

    return-wide v0
.end method



.method public getPrayerCity()Ljava/lang/String;
    .locals 3

    .line 830
    iget-object v0, p0, LSLAgendaStore;->prefs:Landroid/content/SharedPreferences;

    const-string v1, "prayer_city_v1"

    const-string v2, "Lahore"

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getPrayerLat()D
    .locals 3

    .line 835
    :try_start_0
    iget-object v0, p0, LSLAgendaStore;->prefs:Landroid/content/SharedPreferences;

    const-string v1, "prayer_lat_v1"

    const-string v2, "31.5204"

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Double;->parseDouble(Ljava/lang/String;)D

    move-result-wide v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-wide v0

    :catchall_0
    const-wide v0, 0x403f8538ef34d6a1L    # 31.5204

    return-wide v0
.end method

.method public getPrayerLng()D
    .locals 3

    .line 843
    :try_start_0
    iget-object v0, p0, LSLAgendaStore;->prefs:Landroid/content/SharedPreferences;

    const-string v1, "prayer_lng_v1"

    const-string v2, "74.3587"

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Double;->parseDouble(Ljava/lang/String;)D

    move-result-wide v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-wide v0

    :catchall_0
    const-wide v0, 0x405296f4f0d844d0L    # 74.3587

    return-wide v0
.end method

.method public getPrayerMethod()I
    .locals 3

    .line 854
    iget-object v0, p0, LSLAgendaStore;->prefs:Landroid/content/SharedPreferences;

    const-string v1, "prayer_method_v1"

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    return v0
.end method

.method public hasCalendarPermission()Z
    .locals 3

    const/4 v0, 0x0

    .line 233
    :try_start_0
    iget-object v1, p0, LSLAgendaStore;->ctx:Landroid/content/Context;

    const-string v2, "android.permission.READ_CALENDAR"

    invoke-virtual {v1, v2}, Landroid/content/Context;->checkSelfPermission(Ljava/lang/String;)I

    move-result v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez v1, :cond_0

    const/4 v0, 0x1

    :catchall_0
    :cond_0
    return v0
.end method

.method public hasSubstantialUserData()Z
    .locals 2

    .line 1088
    invoke-virtual {p0}, LSLAgendaStore;->loadAllInterviews()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1089
    invoke-virtual {p0}, LSLAgendaStore;->loadAllExpenses()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1090
    invoke-virtual {p0}, LSLAgendaStore;->loadUserItems()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    const/4 v1, 0x3

    if-gt v0, v1, :cond_0

    const/4 v0, 0x0

    return v0

    :cond_0
    const/4 v0, 0x1

    return v0
.end method

.method public importFullBackupJson(Ljava/lang/String;)Ljava/lang/String;
    .locals 16

    const-string v0, "modSettings"

    const-string v1, "prayer"

    const-string v2, "countdown"

    const-string v3, "alertsEnabled"

    const-string v4, "defaultCountryCode"

    const-string v5, "waActiveTemplateId"

    const-string v6, "waTemplates"

    const-string v7, ""

    const-string v8, "items"

    const/4 v9, 0x0

    if-eqz p1, :cond_d

    .line 923
    invoke-virtual/range {p1 .. p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/String;->length()I

    move-result v10

    if-nez v10, :cond_0

    goto/16 :goto_4

    .line 925
    :cond_0
    :try_start_0
    new-instance v10, Lorg/json/JSONObject;

    invoke-virtual/range {p1 .. p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v11

    invoke-direct {v10, v11}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 926
    invoke-virtual {v10, v8}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v11
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    const-string v12, "expenses"

    const-string v13, "interviews"

    if-nez v11, :cond_1

    :try_start_1
    invoke-virtual {v10, v13}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v11

    if-nez v11, :cond_1

    invoke-virtual {v10, v12}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v11
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    if-nez v11, :cond_1

    return-object v9

    :cond_1
    move-object/from16 v11, p0

    .line 929
    :try_start_2
    iget-object v14, v11, LSLAgendaStore;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v14}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v14

    .line 932
    invoke-virtual {v10, v8}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v15
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    if-eqz v15, :cond_2

    .line 933
    :try_start_3
    invoke-virtual {v10, v8}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v8

    .line 934
    invoke-virtual {v8}, Lorg/json/JSONArray;->length()I

    move-result v15

    const-string v9, "items_json"

    .line 935
    invoke-virtual {v8}, Lorg/json/JSONArray;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-interface {v14, v9, v8}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    const-string v8, "seeded_v1"

    const/4 v9, 0x1

    .line 936
    invoke-interface {v14, v8, v9}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    goto :goto_0

    :cond_2
    const/4 v15, 0x0

    .line 938
    :goto_0
    invoke-virtual {v10, v13}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_3

    .line 939
    invoke-virtual {v10, v13}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v8

    .line 940
    invoke-virtual {v8}, Lorg/json/JSONArray;->length()I

    move-result v9

    const-string v13, "interviews_json_v1"

    .line 941
    invoke-virtual {v8}, Lorg/json/JSONArray;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-interface {v14, v13, v8}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    goto :goto_1

    :cond_3
    const/4 v9, 0x0

    .line 943
    :goto_1
    invoke-virtual {v10, v6}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_4

    .line 944
    invoke-virtual {v10, v6}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v6

    .line 945
    invoke-virtual {v6}, Lorg/json/JSONArray;->length()I

    move-result v8

    if-lez v8, :cond_4

    const-string v8, "wa_templates_json_v1"

    invoke-virtual {v6}, Lorg/json/JSONArray;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-interface {v14, v8, v6}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 947
    :cond_4
    invoke-virtual {v10, v5}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_5

    const-string v6, "wa_active_tpl_id_v1"

    const-string v8, "tpl_reminder"

    .line 948
    invoke-virtual {v10, v5, v8}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-interface {v14, v6, v5}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 950
    :cond_5
    invoke-virtual {v10, v4}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_6

    const-string v5, "wa_default_cc_v1"

    const-string v6, "92"

    .line 951
    invoke-virtual {v10, v4, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-interface {v14, v5, v4}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 953
    :cond_6
    invoke-virtual {v10, v3}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_7

    const-string v4, "interview_alerts_enabled_v1"

    const/4 v5, 0x1

    .line 954
    invoke-virtual {v10, v3, v5}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v3

    invoke-interface {v14, v4, v3}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    .line 956
    :cond_7
    invoke-virtual {v10, v12}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_8

    .line 957
    invoke-virtual {v10, v12}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v3

    .line 958
    invoke-virtual {v3}, Lorg/json/JSONArray;->length()I

    move-result v4

    const-string v5, "expenses_json_v1"

    .line 959
    invoke-virtual {v3}, Lorg/json/JSONArray;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v14, v5, v3}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    goto :goto_2

    :cond_8
    const/4 v4, 0x0

    .line 961
    :goto_2
    invoke-virtual {v10, v2}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_9

    .line 962
    invoke-virtual {v10, v2}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v2

    if-eqz v2, :cond_9

    const-string v3, "countdown_custom_enabled"

    const-string v5, "custom"

    const/4 v6, 0x0

    .line 964
    invoke-virtual {v2, v5, v6}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v5

    invoke-interface {v14, v3, v5}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    const-string v3, "countdown_title"

    const-string v5, "title"

    .line 965
    invoke-virtual {v2, v5, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-interface {v14, v3, v5}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    const-string v3, "countdown_target_key"

    const-string v5, "target"

    .line 966
    invoke-virtual {v2, v5, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-interface {v14, v3, v5}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    const-string v3, "countdown_start_key"

    const-string v5, "start"

    .line 967
    invoke-virtual {v2, v5, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-interface {v14, v3, v2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 970
    :cond_9
    invoke-virtual {v10, v1}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_a

    .line 971
    invoke-virtual {v10, v1}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v1

    if-eqz v1, :cond_a

    const-string v2, "prayer_city_v1"

    const-string v3, "city"

    const-string v5, "Lahore"

    .line 973
    invoke-virtual {v1, v3, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-interface {v14, v2, v3}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    const-string v2, "prayer_lat_v1"

    const-string v3, "lat"

    const-wide v5, 0x403f8538ef34d6a1L    # 31.5204

    .line 974
    invoke-virtual {v1, v3, v5, v6}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v5

    invoke-static {v5, v6}, Ljava/lang/String;->valueOf(D)Ljava/lang/String;

    move-result-object v3

    invoke-interface {v14, v2, v3}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    const-string v2, "prayer_lng_v1"

    const-string v3, "lng"

    const-wide v5, 0x405296f4f0d844d0L    # 74.3587

    .line 975
    invoke-virtual {v1, v3, v5, v6}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v5

    invoke-static {v5, v6}, Ljava/lang/String;->valueOf(D)Ljava/lang/String;

    move-result-object v3

    invoke-interface {v14, v2, v3}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    const-string v2, "prayer_hanafi_v1"

    const-string v3, "hanafi"

    const/4 v5, 0x1

    .line 976
    invoke-virtual {v1, v3, v5}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v3

    invoke-interface {v14, v2, v3}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    const-string v2, "prayer_method_v1"

    const-string v3, "method"

    const/4 v5, 0x0

    .line 977
    invoke-virtual {v1, v3, v5}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v1

    invoke-interface {v14, v2, v1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    .line 980
    :cond_a
    invoke-virtual {v10, v0}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_c

    .line 981
    invoke-virtual {v10, v0}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    if-eqz v0, :cond_c

    const-string v1, "search_wa_dialer_v1"

    const-string v2, "searchWaDialer"

    const/4 v3, 0x1

    .line 983
    invoke-virtual {v0, v2, v3}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v2

    invoke-interface {v14, v1, v2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    const-string v1, "animSpeedScale"

    const-wide/high16 v2, 0x3fe0000000000000L    # 0.5

    .line 984
    invoke-virtual {v0, v1, v2, v3}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v1

    double-to-float v1, v1

    const v2, 0x3e4ccccd    # 0.2f

    cmpl-float v2, v1, v2

    if-ltz v2, :cond_b

    const v2, 0x3f866666    # 1.05f

    cmpg-float v2, v1, v2

    if-gtz v2, :cond_b

    const-string v2, "anim_speed_scale_v1"

    .line 985
    invoke-interface {v14, v2, v1}, Landroid/content/SharedPreferences$Editor;->putFloat(Ljava/lang/String;F)Landroid/content/SharedPreferences$Editor;

    :cond_b
    const-string v1, "show_countdown_v1"

    const-string v2, "showCountdown"

    const/4 v3, 0x1

    .line 986
    invoke-virtual {v0, v2, v3}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v2

    invoke-interface {v14, v1, v2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    const-string v1, "show_prayer_v1"

    const-string v2, "showPrayer"

    .line 987
    invoke-virtual {v0, v2, v3}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v2

    invoke-interface {v14, v1, v2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    const-string v1, "show_progress_v1"

    const-string v2, "showProgress"

    .line 988
    invoke-virtual {v0, v2, v3}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v2

    invoke-interface {v14, v1, v2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    const-string v1, "show_interviews_v1"

    const-string v2, "showInterviews"

    .line 989
    invoke-virtual {v0, v2, v3}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v2

    invoke-interface {v14, v1, v2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    const-string v1, "show_expenses_v1"

    const-string v2, "showExpenses"

    .line 990
    invoke-virtual {v0, v2, v3}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v2

    invoke-interface {v14, v1, v2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    const-string v1, "backup_reminder_days_v1"

    const-string v2, "backupReminderDays"

    const/4 v3, 0x7

    .line 991
    invoke-virtual {v0, v2, v3}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v0

    invoke-interface {v14, v1, v0}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    .line 994
    :cond_c
    invoke-interface {v14}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 995
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Restored "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v15}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " tasks, "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " interviews, "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " expenses"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    return-object v0

    :catchall_0
    const/4 v0, 0x0

    goto :goto_3

    :catchall_1
    move-object/from16 v11, p0

    :catchall_2
    move-object v0, v9

    :goto_3
    return-object v0

    :cond_d
    :goto_4
    move-object/from16 v11, p0

    move-object v0, v9

    return-object v0
.end method

.method public importInterviews(Ljava/util/List;Z)I
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "LSLInterviewItem;",
            ">;Z)I"
        }
    .end annotation

    const/4 v0, 0x0

    if-eqz p1, :cond_5

    .line 519
    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_3

    :cond_0
    if-eqz p2, :cond_1

    .line 520
    new-instance p2, Ljava/util/ArrayList;

    invoke-direct {p2}, Ljava/util/ArrayList;-><init>()V

    goto :goto_0

    :cond_1
    invoke-virtual {p0}, LSLAgendaStore;->loadAllInterviews()Ljava/util/List;

    move-result-object p2

    .line 521
    :goto_0
    new-instance v1, Ljava/util/HashSet;

    invoke-direct {v1}, Ljava/util/HashSet;-><init>()V

    move v2, v0

    .line 522
    :goto_1
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v3

    if-lt v2, v3, :cond_4

    move v2, v0

    .line 527
    :goto_2
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v3

    if-lt v0, v3, :cond_2

    .line 536
    invoke-virtual {p0, p2}, LSLAgendaStore;->saveAllInterviews(Ljava/util/List;)V

    return v2

    .line 528
    :cond_2
    invoke-interface {p1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, LSLInterviewItem;

    .line 529
    invoke-static {v3}, LSLAgendaStore;->dedupKey(LSLInterviewItem;)Ljava/lang/String;

    move-result-object v4

    .line 530
    invoke-interface {v1, v4}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_3

    .line 531
    invoke-interface {v1, v4}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 532
    invoke-interface {p2, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v2, v2, 0x1

    :cond_3
    add-int/lit8 v0, v0, 0x1

    goto :goto_2

    .line 523
    :cond_4
    invoke-interface {p2, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, LSLInterviewItem;

    invoke-static {v3}, LSLAgendaStore;->dedupKey(LSLInterviewItem;)Ljava/lang/String;

    move-result-object v3

    invoke-interface {v1, v3}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    :cond_5
    :goto_3
    return v0
.end method

.method public isBackupReminderDue()Z
    .locals 13

    .line 1094
    invoke-virtual {p0}, LSLAgendaStore;->getBackupReminderDays()I

    move-result v0

    const/4 v1, 0x0

    if-gtz v0, :cond_0

    return v1

    .line 1096
    :cond_0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    .line 1097
    iget-object v4, p0, LSLAgendaStore;->prefs:Landroid/content/SharedPreferences;

    const-wide/16 v5, 0x0

    const-string v7, "backup_snooze_until_v1"

    invoke-interface {v4, v7, v5, v6}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide v7

    cmp-long v4, v7, v2

    if-lez v4, :cond_1

    return v1

    .line 1100
    :cond_1
    invoke-virtual {p0}, LSLAgendaStore;->getLastBackupMs()J

    move-result-wide v7

    int-to-long v9, v0

    const-wide/32 v11, 0x5265c00

    mul-long/2addr v9, v11

    cmp-long v0, v7, v5

    const/4 v4, 0x1

    if-lez v0, :cond_3

    sub-long/2addr v2, v7

    cmp-long v0, v2, v9

    if-ltz v0, :cond_2

    return v4

    :cond_2
    return v1

    .line 1105
    :cond_3
    iget-object v0, p0, LSLAgendaStore;->prefs:Landroid/content/SharedPreferences;

    const-string v5, "mod_first_seen_ms_v1"

    invoke-interface {v0, v5, v2, v3}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide v5

    .line 1106
    invoke-virtual {p0}, LSLAgendaStore;->hasSubstantialUserData()Z

    move-result v0

    if-eqz v0, :cond_4

    const-wide/32 v7, 0xa4cb800

    invoke-static {v9, v10, v7, v8}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v9

    :cond_4
    sub-long/2addr v2, v5

    cmp-long v0, v2, v9

    if-ltz v0, :cond_5

    return v4

    :cond_5
    return v1
.end method

.method public isCustomCountdownEnabled()Z
    .locals 3

    .line 356
    iget-object v0, p0, LSLAgendaStore;->prefs:Landroid/content/SharedPreferences;

    const-string v1, "countdown_custom_enabled"

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    return v0
.end method

.method public isInterviewAlertsEnabled()Z
    .locals 3

    .line 409
    iget-object v0, p0, LSLAgendaStore;->prefs:Landroid/content/SharedPreferences;

    const-string v1, "interview_alerts_enabled_v1"

    const/4 v2, 0x1

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    return v0
.end method

.method public isPrayerHanafi()Z
    .locals 3

    .line 850
    iget-object v0, p0, LSLAgendaStore;->prefs:Landroid/content/SharedPreferences;

    const-string v1, "prayer_hanafi_v1"

    const/4 v2, 0x1

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    return v0
.end method

.method public isSearchWaDialerEnabled()Z
    .locals 3

    .line 1006
    iget-object v0, p0, LSLAgendaStore;->prefs:Landroid/content/SharedPreferences;

    const-string v1, "search_wa_dialer_v1"

    const/4 v2, 0x1

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    return v0
.end method

.method public isShowCountdown()Z
    .locals 3

    .line 1024
    iget-object v0, p0, LSLAgendaStore;->prefs:Landroid/content/SharedPreferences;

    const-string v1, "show_countdown_v1"

    const/4 v2, 0x1

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    return v0
.end method

.method public isShowExpenses()Z
    .locals 3

    .line 1056
    iget-object v0, p0, LSLAgendaStore;->prefs:Landroid/content/SharedPreferences;

    const-string v1, "show_expenses_v1"

    const/4 v2, 0x1

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    return v0
.end method

.method public isShowInterviews()Z
    .locals 3

    .line 1048
    iget-object v0, p0, LSLAgendaStore;->prefs:Landroid/content/SharedPreferences;

    const-string v1, "show_interviews_v1"

    const/4 v2, 0x1

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    return v0
.end method

.method public isShowPrayerBar()Z
    .locals 3

    .line 1032
    iget-object v0, p0, LSLAgendaStore;->prefs:Landroid/content/SharedPreferences;

    const-string v1, "show_prayer_v1"

    const/4 v2, 0x1

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    return v0
.end method

.method public isShowProgressRing()Z
    .locals 3

    .line 1040
    iget-object v0, p0, LSLAgendaStore;->prefs:Landroid/content/SharedPreferences;

    const-string v1, "show_progress_v1"

    const/4 v2, 0x1

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    return v0
.end method

.method public loadAllExpenses()Ljava/util/List;
    .locals 17
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "LSLExpenseItem;",
            ">;"
        }
    .end annotation

    const-string v0, ""

    .line 708
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    move-object/from16 v2, p0

    .line 709
    iget-object v3, v2, LSLAgendaStore;->prefs:Landroid/content/SharedPreferences;

    const-string v4, "expenses_json_v1"

    const-string v5, "[]"

    invoke-interface {v3, v4, v5}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 711
    :try_start_0
    new-instance v4, Lorg/json/JSONArray;

    invoke-direct {v4, v3}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V

    const/4 v3, 0x0

    .line 712
    :goto_0
    invoke-virtual {v4}, Lorg/json/JSONArray;->length()I

    move-result v5

    if-lt v3, v5, :cond_0

    goto :goto_2

    .line 713
    :cond_0
    invoke-virtual {v4, v3}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v5

    if-nez v5, :cond_1

    goto :goto_1

    :cond_1
    const-string v6, "amount"

    const-wide/16 v7, 0x0

    .line 715
    invoke-virtual {v5, v6, v7, v8}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v12

    cmp-long v6, v12, v7

    if-gtz v6, :cond_2

    goto :goto_1

    .line 717
    :cond_2
    new-instance v6, LSLExpenseItem;

    const-string v7, "id"

    .line 718
    invoke-static {}, Ljava/util/UUID;->randomUUID()Ljava/util/UUID;

    move-result-object v8

    invoke-virtual {v8}, Ljava/util/UUID;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v5, v7, v8}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    const-string v7, "title"

    .line 719
    invoke-virtual {v5, v7, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    const-string v7, "category"

    const-string v8, "Other"

    .line 721
    invoke-virtual {v5, v7, v8}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    const-string v7, "dateKey"

    .line 722
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v8

    invoke-static {v8}, LSLAgendaStore;->dateKey(Ljava/util/Calendar;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v5, v7, v8}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v15

    const-string v7, "timeText"

    .line 723
    invoke-virtual {v5, v7, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v16

    move-object v9, v6

    invoke-direct/range {v9 .. v16}, LSLExpenseItem;-><init>(Ljava/lang/String;Ljava/lang/String;JLjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 717
    invoke-interface {v1, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :goto_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :catchall_0
    :goto_2
    return-object v1
.end method

.method public loadAllInterviews()Ljava/util/List;
    .locals 22
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "LSLInterviewItem;",
            ">;"
        }
    .end annotation

    const-string v0, "timeSortMin"

    const-string v1, ""

    .line 417
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    move-object/from16 v3, p0

    .line 418
    iget-object v4, v3, LSLAgendaStore;->prefs:Landroid/content/SharedPreferences;

    const-string v5, "interviews_json_v1"

    const-string v6, "[]"

    invoke-interface {v4, v5, v6}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 420
    :try_start_0
    new-instance v5, Lorg/json/JSONArray;

    invoke-direct {v5, v4}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V

    const/4 v4, 0x0

    move v6, v4

    .line 421
    :goto_0
    invoke-virtual {v5}, Lorg/json/JSONArray;->length()I

    move-result v7

    if-lt v6, v7, :cond_0

    goto/16 :goto_4

    .line 422
    :cond_0
    invoke-virtual {v5, v6}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v7

    if-nez v7, :cond_1

    :goto_1
    move-object/from16 v21, v5

    goto :goto_3

    :cond_1
    const-string v8, "phoneWa"

    .line 424
    invoke-virtual {v7, v8, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    .line 425
    invoke-virtual {v13}, Ljava/lang/String;->length()I

    move-result v8

    if-nez v8, :cond_2

    goto :goto_1

    :cond_2
    const-string v8, "timeText"

    .line 426
    invoke-virtual {v7, v8, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    .line 427
    invoke-virtual {v7, v0}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_3

    const/16 v8, 0x270f

    .line 428
    invoke-virtual {v7, v0, v8}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v8

    goto :goto_2

    .line 429
    :cond_3
    invoke-static {v14}, LSLInterviewCsv;->parseSortMinutes(Ljava/lang/String;)I

    move-result v8

    :goto_2
    move v15, v8

    .line 430
    new-instance v8, LSLInterviewItem;

    const-string v9, "id"

    .line 431
    invoke-static {}, Ljava/util/UUID;->randomUUID()Ljava/util/UUID;

    move-result-object v10

    invoke-virtual {v10}, Ljava/util/UUID;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v7, v9, v10}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    const-string v9, "name"

    .line 432
    invoke-virtual {v7, v9, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    const-string v9, "phoneRaw"

    .line 433
    invoke-virtual {v7, v9, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    const-string v9, "dateKey"

    .line 437
    invoke-virtual {v7, v9, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v16

    const-string v9, "note"

    .line 438
    invoke-virtual {v7, v9, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v17

    const-string v9, "completed"

    .line 439
    invoke-virtual {v7, v9, v4}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v18

    const-string v9, "followUpAtMs"

    move-object/from16 v21, v5

    const-wide/16 v4, 0x0

    .line 440
    invoke-virtual {v7, v9, v4, v5}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v19

    move-object v9, v8

    invoke-direct/range {v9 .. v20}, LSLInterviewItem;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;ZJ)V

    .line 430
    invoke-interface {v2, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :goto_3
    add-int/lit8 v6, v6, 0x1

    move-object/from16 v5, v21

    const/4 v4, 0x0

    goto :goto_0

    .line 444
    :catchall_0
    :goto_4
    invoke-static {v2}, LSLAgendaStore;->sortInterviews(Ljava/util/List;)V

    return-object v2
.end method

.method public loadUserItems()Ljava/util/List;
    .locals 14
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "LSLAgendaItem;",
            ">;"
        }
    .end annotation

    const-string v0, ""

    .line 149
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 150
    iget-object v2, p0, LSLAgendaStore;->prefs:Landroid/content/SharedPreferences;

    const-string v3, "items_json"

    const-string v4, "[]"

    invoke-interface {v2, v3, v4}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 152
    :try_start_0
    new-instance v3, Lorg/json/JSONArray;

    invoke-direct {v3, v2}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V

    const/4 v2, 0x0

    move v4, v2

    .line 153
    :goto_0
    invoke-virtual {v3}, Lorg/json/JSONArray;->length()I

    move-result v5

    if-lt v4, v5, :cond_0

    goto :goto_2

    .line 154
    :cond_0
    invoke-virtual {v3, v4}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v5

    if-nez v5, :cond_1

    goto :goto_1

    .line 156
    :cond_1
    new-instance v13, LSLAgendaItem;

    const-string v6, "id"

    .line 157
    invoke-static {}, Ljava/util/UUID;->randomUUID()Ljava/util/UUID;

    move-result-object v7

    invoke-virtual {v7}, Ljava/util/UUID;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v5, v6, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    const-string v6, "title"

    .line 158
    invoke-virtual {v5, v6, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    const-string v6, "dateKey"

    .line 159
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v9

    invoke-static {v9}, LSLAgendaStore;->dateKey(Ljava/util/Calendar;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v5, v6, v9}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    const-string v6, "timeText"

    .line 160
    invoke-virtual {v5, v6, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    const-string v6, "type"

    const/4 v11, 0x2

    .line 161
    invoke-virtual {v5, v6, v11}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v11

    const-string v6, "completed"

    .line 162
    invoke-virtual {v5, v6, v2}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v12

    move-object v6, v13

    .line 156
    invoke-direct/range {v6 .. v12}, LSLAgendaItem;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IZ)V

    .line 164
    iget-object v5, v13, LSLAgendaItem;->title:Ljava/lang/String;

    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v5

    if-lez v5, :cond_2

    .line 165
    invoke-interface {v1, v13}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_2
    :goto_1
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    :catchall_0
    :goto_2
    return-object v1
.end method

.method public loadWaTemplates()Ljava/util/List;
    .locals 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "LSLWaTemplate;",
            ">;"
        }
    .end annotation

    const-string v0, ""

    .line 622
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 623
    iget-object v2, p0, LSLAgendaStore;->prefs:Landroid/content/SharedPreferences;

    const-string v3, "wa_templates_json_v1"

    const-string v4, "[]"

    invoke-interface {v2, v3, v4}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 625
    :try_start_0
    new-instance v3, Lorg/json/JSONArray;

    invoke-direct {v3, v2}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V

    const/4 v2, 0x0

    .line 626
    :goto_0
    invoke-virtual {v3}, Lorg/json/JSONArray;->length()I

    move-result v4

    if-lt v2, v4, :cond_0

    goto :goto_2

    .line 627
    :cond_0
    invoke-virtual {v3, v2}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v4

    if-nez v4, :cond_1

    goto :goto_1

    :cond_1
    const-string v5, "title"

    .line 629
    invoke-virtual {v4, v5, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 630
    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v6

    if-nez v6, :cond_2

    goto :goto_1

    .line 631
    :cond_2
    new-instance v6, LSLWaTemplate;

    const-string v7, "id"

    .line 632
    invoke-static {}, Ljava/util/UUID;->randomUUID()Ljava/util/UUID;

    move-result-object v8

    invoke-virtual {v8}, Ljava/util/UUID;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v4, v7, v8}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    const-string v8, "body"

    .line 634
    invoke-virtual {v4, v8, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-direct {v6, v7, v5, v4}, LSLWaTemplate;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 631
    invoke-interface {v1, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :goto_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :catchall_0
    :goto_2
    return-object v1
.end method

.method public markBackupDoneNow()V
    .locals 4

    .line 1076
    iget-object v0, p0, LSLAgendaStore;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 1077
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    const-string v3, "last_backup_ms_v1"

    invoke-interface {v0, v3, v1, v2}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "backup_snooze_until_v1"

    const-wide/16 v2, 0x0

    .line 1078
    invoke-interface {v0, v1, v2, v3}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 1079
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method

.method public resetCountdownToNewYear()V
    .locals 3

    .line 382
    iget-object v0, p0, LSLAgendaStore;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "countdown_custom_enabled"

    const/4 v2, 0x0

    .line 383
    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "countdown_title"

    .line 384
    invoke-interface {v0, v1}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "countdown_target_key"

    .line 385
    invoke-interface {v0, v1}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "countdown_start_key"

    .line 386
    invoke-interface {v0, v1}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 387
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method

.method public saveAllExpenses(Ljava/util/List;)V
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "LSLExpenseItem;",
            ">;)V"
        }
    .end annotation

    .line 731
    new-instance v0, Lorg/json/JSONArray;

    invoke-direct {v0}, Lorg/json/JSONArray;-><init>()V

    const/4 v1, 0x0

    .line 732
    :goto_0
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v2

    if-lt v1, v2, :cond_0

    .line 745
    iget-object p1, p0, LSLAgendaStore;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-virtual {v0}, Lorg/json/JSONArray;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "expenses_json_v1"

    invoke-interface {p1, v1, v0}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void

    .line 733
    :cond_0
    invoke-interface {p1, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, LSLExpenseItem;

    .line 735
    :try_start_0
    new-instance v3, Lorg/json/JSONObject;

    invoke-direct {v3}, Lorg/json/JSONObject;-><init>()V

    const-string v4, "id"

    .line 736
    iget-object v5, v2, LSLExpenseItem;->id:Ljava/lang/String;

    invoke-virtual {v3, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v4, "title"

    .line 737
    iget-object v5, v2, LSLExpenseItem;->title:Ljava/lang/String;

    invoke-virtual {v3, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v4, "amount"

    .line 738
    iget-wide v5, v2, LSLExpenseItem;->amount:J

    invoke-virtual {v3, v4, v5, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    const-string v4, "category"

    .line 739
    iget-object v5, v2, LSLExpenseItem;->category:Ljava/lang/String;

    invoke-virtual {v3, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v4, "dateKey"

    .line 740
    iget-object v5, v2, LSLExpenseItem;->dateKey:Ljava/lang/String;

    invoke-virtual {v3, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v4, "timeText"

    .line 741
    iget-object v2, v2, LSLExpenseItem;->timeText:Ljava/lang/String;

    invoke-virtual {v3, v4, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 742
    invoke-virtual {v0, v3}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0
.end method

.method public saveAllInterviews(Ljava/util/List;)V
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "LSLInterviewItem;",
            ">;)V"
        }
    .end annotation

    .line 497
    new-instance v0, Lorg/json/JSONArray;

    invoke-direct {v0}, Lorg/json/JSONArray;-><init>()V

    const/4 v1, 0x0

    .line 498
    :goto_0
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v2

    if-lt v1, v2, :cond_0

    .line 515
    iget-object p1, p0, LSLAgendaStore;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-virtual {v0}, Lorg/json/JSONArray;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "interviews_json_v1"

    invoke-interface {p1, v1, v0}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void

    .line 499
    :cond_0
    invoke-interface {p1, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, LSLInterviewItem;

    .line 501
    :try_start_0
    new-instance v3, Lorg/json/JSONObject;

    invoke-direct {v3}, Lorg/json/JSONObject;-><init>()V

    const-string v4, "id"

    .line 502
    iget-object v5, v2, LSLInterviewItem;->id:Ljava/lang/String;

    invoke-virtual {v3, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v4, "name"

    .line 503
    iget-object v5, v2, LSLInterviewItem;->name:Ljava/lang/String;

    invoke-virtual {v3, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v4, "phoneRaw"

    .line 504
    iget-object v5, v2, LSLInterviewItem;->phoneRaw:Ljava/lang/String;

    invoke-virtual {v3, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v4, "phoneWa"

    .line 505
    iget-object v5, v2, LSLInterviewItem;->phoneWa:Ljava/lang/String;

    invoke-virtual {v3, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v4, "timeText"

    .line 506
    iget-object v5, v2, LSLInterviewItem;->timeText:Ljava/lang/String;

    invoke-virtual {v3, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v4, "timeSortMin"

    .line 507
    iget v5, v2, LSLInterviewItem;->timeSortMin:I

    invoke-virtual {v3, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string v4, "dateKey"

    .line 508
    iget-object v5, v2, LSLInterviewItem;->dateKey:Ljava/lang/String;

    invoke-virtual {v3, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v4, "note"

    .line 509
    iget-object v5, v2, LSLInterviewItem;->note:Ljava/lang/String;

    invoke-virtual {v3, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v4, "completed"

    .line 510
    iget-boolean v5, v2, LSLInterviewItem;->completed:Z

    invoke-virtual {v3, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    const-string v4, "followUpAtMs"

    .line 511
    iget-wide v5, v2, LSLInterviewItem;->followUpAtMs:J

    invoke-virtual {v3, v4, v5, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 512
    invoke-virtual {v0, v3}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0
.end method

.method public saveCustomCountdown(Ljava/lang/String;Ljava/lang/String;)V
    .locals 4

    .line 372
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v0

    invoke-static {v0}, LSLAgendaStore;->dateKey(Ljava/util/Calendar;)Ljava/lang/String;

    move-result-object v0

    .line 373
    iget-object v1, p0, LSLAgendaStore;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v2, "countdown_custom_enabled"

    const/4 v3, 0x1

    .line 374
    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    if-nez p1, :cond_0

    const-string p1, ""

    goto :goto_0

    .line 375
    :cond_0
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    :goto_0
    const-string v2, "countdown_title"

    invoke-interface {v1, v2, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    const-string v1, "countdown_target_key"

    .line 376
    invoke-interface {p1, v1, p2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    const-string p2, "countdown_start_key"

    .line 377
    invoke-interface {p1, p2, v0}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    .line 378
    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method

.method public savePrayerLocation(Ljava/lang/String;DD)V
    .locals 3

    .line 858
    iget-object v0, p0, LSLAgendaStore;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    if-nez p1, :cond_0

    const-string p1, "Custom"

    goto :goto_0

    .line 859
    :cond_0
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    :goto_0
    const-string v1, "prayer_city_v1"

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    .line 860
    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    const/4 v1, 0x1

    new-array v2, v1, [Ljava/lang/Object;

    invoke-static {p2, p3}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p2

    const/4 p3, 0x0

    aput-object p2, v2, p3

    const-string p2, "%.4f"

    invoke-static {v0, p2, v2}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    const-string v2, "prayer_lat_v1"

    invoke-interface {p1, v2, v0}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    .line 861
    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    new-array v1, v1, [Ljava/lang/Object;

    invoke-static {p4, p5}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p4

    aput-object p4, v1, p3

    invoke-static {v0, p2, v1}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    const-string p3, "prayer_lng_v1"

    invoke-interface {p1, p3, p2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    .line 862
    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method

.method public saveUserItems(Ljava/util/List;)V
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "LSLAgendaItem;",
            ">;)V"
        }
    .end annotation

    .line 173
    new-instance v0, Lorg/json/JSONArray;

    invoke-direct {v0}, Lorg/json/JSONArray;-><init>()V

    const/4 v1, 0x0

    .line 174
    :goto_0
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v2

    if-lt v1, v2, :cond_0

    .line 187
    iget-object p1, p0, LSLAgendaStore;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-virtual {v0}, Lorg/json/JSONArray;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "items_json"

    invoke-interface {p1, v1, v0}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void

    .line 175
    :cond_0
    invoke-interface {p1, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, LSLAgendaItem;

    .line 177
    :try_start_0
    new-instance v3, Lorg/json/JSONObject;

    invoke-direct {v3}, Lorg/json/JSONObject;-><init>()V

    const-string v4, "id"

    .line 178
    iget-object v5, v2, LSLAgendaItem;->id:Ljava/lang/String;

    invoke-virtual {v3, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v4, "title"

    .line 179
    iget-object v5, v2, LSLAgendaItem;->title:Ljava/lang/String;

    invoke-virtual {v3, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v4, "dateKey"

    .line 180
    iget-object v5, v2, LSLAgendaItem;->dateKey:Ljava/lang/String;

    invoke-virtual {v3, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v4, "timeText"

    .line 181
    iget-object v5, v2, LSLAgendaItem;->timeText:Ljava/lang/String;

    if-nez v5, :cond_1

    const-string v5, ""

    goto :goto_1

    :cond_1
    iget-object v5, v2, LSLAgendaItem;->timeText:Ljava/lang/String;

    :goto_1
    invoke-virtual {v3, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v4, "type"

    .line 182
    iget v5, v2, LSLAgendaItem;->type:I

    invoke-virtual {v3, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string v4, "completed"

    .line 183
    iget-boolean v2, v2, LSLAgendaItem;->completed:Z

    invoke-virtual {v3, v4, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 184
    invoke-virtual {v0, v3}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0
.end method

.method public saveWaTemplates(Ljava/util/List;)V
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "LSLWaTemplate;",
            ">;)V"
        }
    .end annotation

    .line 642
    new-instance v0, Lorg/json/JSONArray;

    invoke-direct {v0}, Lorg/json/JSONArray;-><init>()V

    const/4 v1, 0x0

    .line 643
    :goto_0
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v2

    if-lt v1, v2, :cond_0

    .line 653
    iget-object p1, p0, LSLAgendaStore;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-virtual {v0}, Lorg/json/JSONArray;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "wa_templates_json_v1"

    invoke-interface {p1, v1, v0}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void

    .line 644
    :cond_0
    invoke-interface {p1, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, LSLWaTemplate;

    .line 646
    :try_start_0
    new-instance v3, Lorg/json/JSONObject;

    invoke-direct {v3}, Lorg/json/JSONObject;-><init>()V

    const-string v4, "id"

    .line 647
    iget-object v5, v2, LSLWaTemplate;->id:Ljava/lang/String;

    invoke-virtual {v3, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v4, "title"

    .line 648
    iget-object v5, v2, LSLWaTemplate;->title:Ljava/lang/String;

    invoke-virtual {v3, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v4, "body"

    .line 649
    iget-object v2, v2, LSLWaTemplate;->body:Ljava/lang/String;

    invoke-virtual {v3, v4, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 650
    invoke-virtual {v0, v3}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0
.end method

.method public setActiveWaTemplateId(Ljava/lang/String;)V
    .locals 2

    .line 661
    iget-object v0, p0, LSLAgendaStore;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    if-nez p1, :cond_0

    const-string p1, ""

    :cond_0
    const-string v1, "wa_active_tpl_id_v1"

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method

.method public setAnimSpeedScale(F)V
    .locals 2

    const v0, 0x3e4ccccd    # 0.2f

    cmpg-float v0, p1, v0

    if-gez v0, :cond_0

    const/high16 p1, 0x3e800000    # 0.25f

    :cond_0
    const/high16 v0, 0x3f800000    # 1.0f

    cmpl-float v1, p1, v0

    if-lez v1, :cond_1

    move p1, v0

    .line 1020
    :cond_1
    iget-object v0, p0, LSLAgendaStore;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "anim_speed_scale_v1"

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putFloat(Ljava/lang/String;F)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method

.method public setBackupReminderDays(I)V
    .locals 2

    .line 1068
    iget-object v0, p0, LSLAgendaStore;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "backup_reminder_days_v1"

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method

.method public setDefaultCountryCode(Ljava/lang/String;)V
    .locals 2

    .line 403
    invoke-static {p1}, LSLInterviewCsv;->sanitizeDigits(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 404
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_0

    const-string p1, "92"

    .line 405
    :cond_0
    iget-object v0, p0, LSLAgendaStore;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "wa_default_cc_v1"

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method

.method public setInterviewAlertsEnabled(Z)V
    .locals 2

    .line 413
    iget-object v0, p0, LSLAgendaStore;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "interview_alerts_enabled_v1"

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method

.method public setInterviewFollowUp(Ljava/lang/String;J)V
    .locals 8

    .line 579
    invoke-virtual {p0}, LSLAgendaStore;->loadAllInterviews()Ljava/util/List;

    move-result-object v0

    const/4 v1, 0x0

    move v2, v1

    .line 580
    :goto_0
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v3

    if-lt v2, v3, :cond_0

    goto :goto_1

    .line 581
    :cond_0
    invoke-interface {v0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, LSLInterviewItem;

    .line 582
    iget-object v4, v3, LSLInterviewItem;->id:Ljava/lang/String;

    invoke-virtual {v4, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_2

    const-wide/16 v4, 0x0

    .line 583
    invoke-static {v4, v5, p2, p3}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v6

    iput-wide v6, v3, LSLInterviewItem;->followUpAtMs:J

    cmp-long p1, p2, v4

    if-lez p1, :cond_1

    .line 585
    iput-boolean v1, v3, LSLInterviewItem;->completed:Z

    .line 590
    :cond_1
    :goto_1
    invoke-virtual {p0, v0}, LSLAgendaStore;->saveAllInterviews(Ljava/util/List;)V

    return-void

    :cond_2
    add-int/lit8 v2, v2, 0x1

    goto :goto_0
.end method

.method public setPrayerHanafi(Z)V
    .locals 2

    .line 866
    iget-object v0, p0, LSLAgendaStore;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "prayer_hanafi_v1"

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method

.method public setPrayerMethod(I)V
    .locals 2

    .line 870
    iget-object v0, p0, LSLAgendaStore;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "prayer_method_v1"

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method

.method public setSearchWaDialerEnabled(Z)V
    .locals 2

    .line 1010
    iget-object v0, p0, LSLAgendaStore;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "search_wa_dialer_v1"

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method

.method public setShowCountdown(Z)V
    .locals 2

    .line 1028
    iget-object v0, p0, LSLAgendaStore;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "show_countdown_v1"

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method

.method public setShowExpenses(Z)V
    .locals 2

    .line 1060
    iget-object v0, p0, LSLAgendaStore;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "show_expenses_v1"

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method

.method public setShowInterviews(Z)V
    .locals 2

    .line 1052
    iget-object v0, p0, LSLAgendaStore;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "show_interviews_v1"

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method

.method public setShowPrayerBar(Z)V
    .locals 2

    .line 1036
    iget-object v0, p0, LSLAgendaStore;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "show_prayer_v1"

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method

.method public setShowProgressRing(Z)V
    .locals 2

    .line 1044
    iget-object v0, p0, LSLAgendaStore;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "show_progress_v1"

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method

.method public snoozeBackupReminderDays(I)V
    .locals 6

    .line 1083
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    int-to-long v2, p1

    const-wide/32 v4, 0x5265c00

    mul-long/2addr v2, v4

    add-long/2addr v0, v2

    .line 1084
    iget-object p1, p0, LSLAgendaStore;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    const-string v2, "backup_snooze_until_v1"

    invoke-interface {p1, v2, v0, v1}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method

.method public toggleCompleted(Ljava/lang/String;)V
    .locals 4

    .line 220
    invoke-virtual {p0}, LSLAgendaStore;->loadUserItems()Ljava/util/List;

    move-result-object v0

    const/4 v1, 0x0

    .line 221
    :goto_0
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v2

    if-lt v1, v2, :cond_0

    goto :goto_1

    .line 222
    :cond_0
    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, LSLAgendaItem;

    .line 223
    iget-object v3, v2, LSLAgendaItem;->id:Ljava/lang/String;

    invoke-virtual {v3, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1

    .line 224
    iget-boolean p1, v2, LSLAgendaItem;->completed:Z

    xor-int/lit8 p1, p1, 0x1

    iput-boolean p1, v2, LSLAgendaItem;->completed:Z

    .line 228
    :goto_1
    invoke-virtual {p0, v0}, LSLAgendaStore;->saveUserItems(Ljava/util/List;)V

    return-void

    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0
.end method

.method public toggleInterviewCompleted(Ljava/lang/String;)V
    .locals 5

    .line 564
    invoke-virtual {p0}, LSLAgendaStore;->loadAllInterviews()Ljava/util/List;

    move-result-object v0

    const/4 v1, 0x0

    .line 565
    :goto_0
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v2

    if-lt v1, v2, :cond_0

    goto :goto_1

    .line 566
    :cond_0
    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, LSLInterviewItem;

    .line 567
    iget-object v3, v2, LSLInterviewItem;->id:Ljava/lang/String;

    invoke-virtual {v3, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_2

    .line 568
    iget-boolean p1, v2, LSLInterviewItem;->completed:Z

    xor-int/lit8 p1, p1, 0x1

    iput-boolean p1, v2, LSLInterviewItem;->completed:Z

    .line 569
    iget-boolean p1, v2, LSLInterviewItem;->completed:Z

    if-eqz p1, :cond_1

    const-wide/16 v3, 0x0

    .line 570
    iput-wide v3, v2, LSLInterviewItem;->followUpAtMs:J

    .line 575
    :cond_1
    :goto_1
    invoke-virtual {p0, v0}, LSLAgendaStore;->saveAllInterviews(Ljava/util/List;)V

    return-void

    :cond_2
    add-int/lit8 v1, v1, 0x1

    goto :goto_0
.end method

.method public upsertExpense(LSLExpenseItem;)V
    .locals 5

    .line 776
    invoke-virtual {p0}, LSLAgendaStore;->loadAllExpenses()Ljava/util/List;

    move-result-object v0

    const/4 v1, 0x0

    move v2, v1

    .line 778
    :goto_0
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v3

    if-lt v2, v3, :cond_0

    goto :goto_1

    .line 779
    :cond_0
    invoke-interface {v0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, LSLExpenseItem;

    iget-object v3, v3, LSLExpenseItem;->id:Ljava/lang/String;

    iget-object v4, p1, LSLExpenseItem;->id:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_4

    .line 780
    invoke-interface {v0, v2, p1}, Ljava/util/List;->set(ILjava/lang/Object;)Ljava/lang/Object;

    const/4 v1, 0x1

    :goto_1
    if-nez v1, :cond_3

    .line 786
    iget-object v1, p1, LSLExpenseItem;->id:Ljava/lang/String;

    if-eqz v1, :cond_1

    iget-object v1, p1, LSLExpenseItem;->id:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_2

    .line 787
    :cond_1
    invoke-static {}, Ljava/util/UUID;->randomUUID()Ljava/util/UUID;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/UUID;->toString()Ljava/lang/String;

    move-result-object v1

    iput-object v1, p1, LSLExpenseItem;->id:Ljava/lang/String;

    .line 789
    :cond_2
    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 791
    :cond_3
    invoke-virtual {p0, v0}, LSLAgendaStore;->saveAllExpenses(Ljava/util/List;)V

    return-void

    :cond_4
    add-int/lit8 v2, v2, 0x1

    goto :goto_0
.end method

.method public upsertInterview(LSLInterviewItem;)V
    .locals 5

    .line 545
    invoke-virtual {p0}, LSLAgendaStore;->loadAllInterviews()Ljava/util/List;

    move-result-object v0

    const/4 v1, 0x0

    move v2, v1

    .line 547
    :goto_0
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v3

    if-lt v2, v3, :cond_0

    goto :goto_1

    .line 548
    :cond_0
    invoke-interface {v0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, LSLInterviewItem;

    iget-object v3, v3, LSLInterviewItem;->id:Ljava/lang/String;

    iget-object v4, p1, LSLInterviewItem;->id:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_4

    .line 549
    invoke-interface {v0, v2, p1}, Ljava/util/List;->set(ILjava/lang/Object;)Ljava/lang/Object;

    const/4 v1, 0x1

    :goto_1
    if-nez v1, :cond_3

    .line 555
    iget-object v1, p1, LSLInterviewItem;->id:Ljava/lang/String;

    if-eqz v1, :cond_1

    iget-object v1, p1, LSLInterviewItem;->id:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_2

    .line 556
    :cond_1
    invoke-static {}, Ljava/util/UUID;->randomUUID()Ljava/util/UUID;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/UUID;->toString()Ljava/lang/String;

    move-result-object v1

    iput-object v1, p1, LSLInterviewItem;->id:Ljava/lang/String;

    .line 558
    :cond_2
    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 560
    :cond_3
    invoke-virtual {p0, v0}, LSLAgendaStore;->saveAllInterviews(Ljava/util/List;)V

    return-void

    :cond_4
    add-int/lit8 v2, v2, 0x1

    goto :goto_0
.end method

.method public upsertItem(LSLAgendaItem;)V
    .locals 5

    .line 191
    invoke-virtual {p0}, LSLAgendaStore;->loadUserItems()Ljava/util/List;

    move-result-object v0

    const/4 v1, 0x0

    move v2, v1

    .line 193
    :goto_0
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v3

    if-lt v2, v3, :cond_0

    goto :goto_1

    .line 194
    :cond_0
    invoke-interface {v0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, LSLAgendaItem;

    iget-object v3, v3, LSLAgendaItem;->id:Ljava/lang/String;

    iget-object v4, p1, LSLAgendaItem;->id:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_4

    .line 195
    invoke-interface {v0, v2, p1}, Ljava/util/List;->set(ILjava/lang/Object;)Ljava/lang/Object;

    const/4 v1, 0x1

    :goto_1
    if-nez v1, :cond_3

    .line 201
    iget-object v1, p1, LSLAgendaItem;->id:Ljava/lang/String;

    if-eqz v1, :cond_1

    iget-object v1, p1, LSLAgendaItem;->id:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_2

    .line 202
    :cond_1
    invoke-static {}, Ljava/util/UUID;->randomUUID()Ljava/util/UUID;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/UUID;->toString()Ljava/lang/String;

    move-result-object v1

    iput-object v1, p1, LSLAgendaItem;->id:Ljava/lang/String;

    .line 204
    :cond_2
    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 206
    :cond_3
    invoke-virtual {p0, v0}, LSLAgendaStore;->saveUserItems(Ljava/util/List;)V

    return-void

    :cond_4
    add-int/lit8 v2, v2, 0x1

    goto :goto_0
.end method

.method public upsertWaTemplate(LSLWaTemplate;)V
    .locals 5

    .line 674
    invoke-virtual {p0}, LSLAgendaStore;->loadWaTemplates()Ljava/util/List;

    move-result-object v0

    const/4 v1, 0x0

    move v2, v1

    .line 676
    :goto_0
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v3

    if-lt v2, v3, :cond_0

    move v2, v1

    goto :goto_1

    .line 677
    :cond_0
    invoke-interface {v0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, LSLWaTemplate;

    iget-object v3, v3, LSLWaTemplate;->id:Ljava/lang/String;

    iget-object v4, p1, LSLWaTemplate;->id:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_4

    .line 678
    invoke-interface {v0, v2, p1}, Ljava/util/List;->set(ILjava/lang/Object;)Ljava/lang/Object;

    const/4 v2, 0x1

    :goto_1
    if-nez v2, :cond_3

    .line 684
    iget-object v2, p1, LSLWaTemplate;->id:Ljava/lang/String;

    if-eqz v2, :cond_1

    iget-object v2, p1, LSLWaTemplate;->id:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    if-nez v2, :cond_2

    .line 685
    :cond_1
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "tpl_"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {}, Ljava/util/UUID;->randomUUID()Ljava/util/UUID;

    move-result-object v3

    invoke-virtual {v3}, Ljava/util/UUID;->toString()Ljava/lang/String;

    move-result-object v3

    const/16 v4, 0x8

    invoke-virtual {v3, v1, v4}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    iput-object v1, p1, LSLWaTemplate;->id:Ljava/lang/String;

    .line 687
    :cond_2
    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 689
    :cond_3
    invoke-virtual {p0, v0}, LSLAgendaStore;->saveWaTemplates(Ljava/util/List;)V

    return-void

    :cond_4
    add-int/lit8 v2, v2, 0x1

    goto :goto_0
.end method
