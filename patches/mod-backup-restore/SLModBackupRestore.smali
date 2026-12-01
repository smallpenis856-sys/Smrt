.class public final LSLModBackupRestore;
.super Ljava/lang/Object;

.method public static restore(Landroid/content/Context;Ljava/io/File;)V
    .locals 3
    const-string v0, "sl_mod_settings"
    invoke-static {p0, p1, v0}, LSLModBackupRestore;->restoreOne(Landroid/content/Context;Ljava/io/File;Ljava/lang/String;)V
    const-string v0, "sl_pill_settings"
    invoke-static {p0, p1, v0}, LSLModBackupRestore;->restoreOne(Landroid/content/Context;Ljava/io/File;Ljava/lang/String;)V
    const-string v0, "sl_agenda_panel_v1"
    invoke-static {p0, p1, v0}, LSLModBackupRestore;->restoreOne(Landroid/content/Context;Ljava/io/File;Ljava/lang/String;)V
    const-string v0, "sl_agenda_prefs_v1"
    invoke-static {p0, p1, v0}, LSLModBackupRestore;->restoreOne(Landroid/content/Context;Ljava/io/File;Ljava/lang/String;)V
    invoke-static {p0}, LSLGlassClockView;->reloadPrefs(Landroid/content/Context;)V
    return-void
.end method

.method private static restoreOne(Landroid/content/Context;Ljava/io/File;Ljava/lang/String;)V
    .locals 9
    new-instance v0, Ljava/io/File;
    const-string v1, "shared_prefs"
    invoke-direct {v0, p1, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    const-string v2, ".xml"
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
    new-instance v2, Ljava/io/File;
    invoke-direct {v2, v0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V
    invoke-virtual {v2}, Ljava/io/File;->isFile()Z
    move-result v0
    if-eqz v0, :done
    const-string v0, "sl_restore_temp"
    invoke-virtual {p0, v0}, Landroid/content/Context;->deleteSharedPreferences(Ljava/lang/String;)Z
    invoke-virtual {p0}, Landroid/content/Context;->getDataDir()Ljava/io/File;
    move-result-object v1
    new-instance v3, Ljava/io/File;
    const-string v4, "shared_prefs/sl_restore_temp.xml"
    invoke-direct {v3, v1, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V
    invoke-static {v2, v3}, Lmw5;->z(Ljava/io/File;Ljava/io/File;)V
    const/4 v1, 0x0
    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;
    move-result-object v2
    invoke-interface {v2}, Landroid/content/SharedPreferences;->getAll()Ljava/util/Map;
    move-result-object v2
    invoke-virtual {p0, p2, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;
    move-result-object v1
    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;
    move-result-object v1
    invoke-interface {v2}, Ljava/util/Map;->entrySet()Ljava/util/Set;
    move-result-object v2
    invoke-interface {v2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;
    move-result-object v2
    :loop
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z
    move-result v3
    if-eqz v3, :commit
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v3
    check-cast v3, Ljava/util/Map$Entry;
    invoke-interface {v3}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;
    move-result-object v4
    check-cast v4, Ljava/lang/String;
    invoke-interface {v3}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;
    move-result-object v3
    instance-of v5, v3, Ljava/lang/String;
    if-eqz v5, :not_string
    check-cast v3, Ljava/lang/String;
    invoke-interface {v1, v4, v3}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;
    goto :loop
    :not_string
    instance-of v5, v3, Ljava/lang/Boolean;
    if-eqz v5, :not_bool
    check-cast v3, Ljava/lang/Boolean;
    invoke-virtual {v3}, Ljava/lang/Boolean;->booleanValue()Z
    move-result v3
    invoke-interface {v1, v4, v3}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;
    goto :loop
    :not_bool
    instance-of v5, v3, Ljava/lang/Integer;
    if-eqz v5, :not_int
    check-cast v3, Ljava/lang/Integer;
    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I
    move-result v3
    invoke-interface {v1, v4, v3}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;
    goto :loop
    :not_int
    instance-of v5, v3, Ljava/lang/Long;
    if-eqz v5, :not_long
    check-cast v3, Ljava/lang/Long;
    invoke-virtual {v3}, Ljava/lang/Long;->longValue()J
    move-result-wide v5
    invoke-interface {v1, v4, v5, v6}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;
    goto :loop
    :not_long
    instance-of v5, v3, Ljava/lang/Float;
    if-eqz v5, :not_float
    check-cast v3, Ljava/lang/Float;
    invoke-virtual {v3}, Ljava/lang/Float;->floatValue()F
    move-result v3
    invoke-interface {v1, v4, v3}, Landroid/content/SharedPreferences$Editor;->putFloat(Ljava/lang/String;F)Landroid/content/SharedPreferences$Editor;
    goto :loop
    :not_float
    instance-of v5, v3, Ljava/util/Set;
    if-eqz v5, :loop
    check-cast v3, Ljava/util/Set;
    invoke-interface {v1, v4, v3}, Landroid/content/SharedPreferences$Editor;->putStringSet(Ljava/lang/String;Ljava/util/Set;)Landroid/content/SharedPreferences$Editor;
    goto :loop
    :commit
    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->commit()Z
    move-result v1
    if-nez v1, :cleanup
    new-instance v1, Ljava/io/IOException;
    const-string v2, "Unable to restore mod preferences"
    invoke-direct {v1, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V
    throw v1
    :cleanup
    invoke-virtual {p0, v0}, Landroid/content/Context;->deleteSharedPreferences(Ljava/lang/String;)Z
    :done
    return-void
.end method
