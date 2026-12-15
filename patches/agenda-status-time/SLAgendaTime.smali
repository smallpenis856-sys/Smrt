.class public final LSLAgendaTime;
.super Ljava/lang/Object;

.method private constructor <init>()V
    .locals 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method private static parse(Ljava/lang/String;)Ljava/util/Date;
    .locals 5
    if-eqz p0, :invalid
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;
    move-result-object v0
    invoke-virtual {v0}, Ljava/lang/String;->length()I
    move-result v1
    if-lez v1, :invalid
    sget-object v1, Ljava/util/Locale;->US:Ljava/util/Locale;
    invoke-virtual {v0, v1}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;
    move-result-object v2
    const-string v3, "AM"
    invoke-virtual {v2, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z
    move-result v3
    const-string v4, "PM"
    invoke-virtual {v2, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z
    move-result v2
    or-int/2addr v2, v3
    const-string v3, "h:mm a"
    if-nez v2, :try_parse
    const-string v3, "HH:mm"
  :try_parse
    :try_start_parse
    new-instance v2, Ljava/text/SimpleDateFormat;
    invoke-direct {v2, v3, v1}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V
    invoke-virtual {v2, v0}, Ljava/text/SimpleDateFormat;->parse(Ljava/lang/String;)Ljava/util/Date;
    move-result-object v0
    :try_end_parse
    return-object v0
  :catch_parse
    move-exception v0
    const/4 v0, 0x0
    return-object v0
  :invalid
    const/4 v0, 0x0
    return-object v0
    .catch Ljava/lang/Exception; {:try_start_parse .. :try_end_parse} :catch_parse
.end method

.method public static format(Ljava/lang/String;)Ljava/lang/String;
    .locals 8
    if-eqz p0, :return_original
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;
    move-result-object v0
    invoke-virtual {v0}, Ljava/lang/String;->length()I
    move-result v1
    if-lez v1, :return_original
    const-string v1, " • "
    invoke-virtual {v0, v1}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I
    move-result v2
    const/4 v3, -0x1
    if-ne v2, v3, :split_suffix
    move-object v3, v0
    const-string v4, ""
    goto :parse_value
  :split_suffix
    const/4 v3, 0x0
    invoke-virtual {v0, v3, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;
    move-result-object v3
    invoke-virtual {v0, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;
    move-result-object v4
  :parse_value
    invoke-static {v3}, LSLAgendaTime;->parse(Ljava/lang/String;)Ljava/util/Date;
    move-result-object v5
    if-eqz v5, :return_original
    new-instance v6, Ljava/text/SimpleDateFormat;
    const-string v7, "h:mm a"
    sget-object v1, Ljava/util/Locale;->US:Ljava/util/Locale;
    invoke-direct {v6, v7, v1}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V
    invoke-virtual {v6, v5}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;
    move-result-object v5
    invoke-virtual {v4}, Ljava/lang/String;->length()I
    move-result v6
    if-nez v6, :append_suffix
    return-object v5
  :append_suffix
    new-instance v6, Ljava/lang/StringBuilder;
    invoke-direct {v6, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v5
    return-object v5
  :return_original
    return-object p0
.end method

.method public static hour(Ljava/lang/String;)I
    .locals 3
    invoke-static {p0}, LSLAgendaTime;->parse(Ljava/lang/String;)Ljava/util/Date;
    move-result-object v0
    if-eqz v0, :default_hour
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;
    move-result-object v1
    invoke-virtual {v1, v0}, Ljava/util/Calendar;->setTime(Ljava/util/Date;)V
    const/16 v2, 0xb
    invoke-virtual {v1, v2}, Ljava/util/Calendar;->get(I)I
    move-result v0
    return v0
  :default_hour
    const/16 v0, 0x9
    return v0
.end method

.method public static minute(Ljava/lang/String;)I
    .locals 3
    invoke-static {p0}, LSLAgendaTime;->parse(Ljava/lang/String;)Ljava/util/Date;
    move-result-object v0
    if-eqz v0, :default_minute
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;
    move-result-object v1
    invoke-virtual {v1, v0}, Ljava/util/Calendar;->setTime(Ljava/util/Date;)V
    const/16 v2, 0xc
    invoke-virtual {v1, v2}, Ljava/util/Calendar;->get(I)I
    move-result v0
    return v0
  :default_minute
    const/4 v0, 0x0
    return v0
.end method
