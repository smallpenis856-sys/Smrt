.class public final LSLAgendaGrid;
.super Ljava/lang/Object;
.source "SLAgendaGrid.java"

.field private static final COLORS:[I
.field private static final DAYS:[Ljava/lang/String;

.method static constructor <clinit>()V
    .locals 8

    const-string v0, "Mon"
    const-string v1, "Tue"
    const-string v2, "Wed"
    const-string v3, "Thu"
    const-string v4, "Fri"
    filled-new-array/range {v0 .. v4}, [Ljava/lang/String;
    move-result-object v5
    sput-object v5, LSLAgendaGrid;->DAYS:[Ljava/lang/String;

    const v0, 0xff2563eb
    const v1, 0xffb45309
    const v2, 0xff047857
    const v3, 0xff0f766e
    const v4, 0xffbe123c
    const v5, 0xff6d28d9
    filled-new-array/range {v0 .. v5}, [I
    move-result-object v6
    sput-object v6, LSLAgendaGrid;->COLORS:[I
    return-void
.end method

.method private constructor <init>()V
    .locals 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public static startOfWeek(Ljava/util/Calendar;)Ljava/util/Calendar;
    .locals 4

    invoke-virtual {p0}, Ljava/util/Calendar;->clone()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Ljava/util/Calendar;

    const/4 v1, 0x7
    invoke-virtual {v0, v1}, Ljava/util/Calendar;->get(I)I
    move-result v2

    const/4 v3, 0x1
    if-ne v2, v3, :weekday
    const/4 v2, 0x6
    goto :offset_ready

    :weekday
    add-int/lit8 v2, v2, -0x2

    :offset_ready
    neg-int v2, v2
    const/4 v1, 0x6
    invoke-virtual {v0, v1, v2}, Ljava/util/Calendar;->add(II)V
    return-object v0
.end method

.method public static build(Landroid/content/Context;LSLAgendaPanel;LSLAgendaStore;LSLAgendaTheme;Ljava/util/Calendar;)Landroid/view/View;
    .locals 36

    move-object/from16 v0, p0
    move-object/from16 v1, p1
    move-object/from16 v2, p2
    move-object/from16 v3, p3
    move-object/from16 v4, p4

    invoke-static {v4}, LSLAgendaGrid;->startOfWeek(Ljava/util/Calendar;)Ljava/util/Calendar;
    move-result-object v5
    invoke-static {v5}, LSLAgendaStore;->dateKey(Ljava/util/Calendar;)Ljava/lang/String;
    move-result-object v6
    invoke-static {v4}, LSLAgendaStore;->dateKey(Ljava/util/Calendar;)Ljava/lang/String;
    move-result-object v7
    new-instance v10, Ljava/util/ArrayList;
    invoke-direct {v10}, Ljava/util/ArrayList;-><init>()V
    new-instance v11, Ljava/util/ArrayList;
    invoke-direct {v11}, Ljava/util/ArrayList;-><init>()V
    new-instance v12, Ljava/util/HashSet;
    invoke-direct {v12}, Ljava/util/HashSet;-><init>()V

    new-instance v14, Landroid/widget/LinearLayout;
    invoke-direct {v14, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V
    const/4 v15, 0x1
    invoke-virtual {v14, v15}, Landroid/widget/LinearLayout;->setOrientation(I)V
    move-object/from16 v28, v14
    const/4 v13, 0x0

    :collect_days
    const/4 v15, 0x5
    if-ge v13, v15, :days_collected

    invoke-virtual {v5}, Ljava/util/Calendar;->clone()Ljava/lang/Object;
    move-result-object v17
    check-cast v17, Ljava/util/Calendar;
    const/16 v18, 0x6
    move/from16 v19, v13
    invoke-virtual/range {v17 .. v19}, Ljava/util/Calendar;->add(II)V

    move-object/from16 v18, v2
    move-object/from16 v19, v17
    move-object/from16 v20, v6
    move-object/from16 v21, v11
    move-object/from16 v22, v12
    move/from16 v23, v13
    invoke-static/range {v18 .. v23}, LSLAgendaGrid;->collectDay(LSLAgendaStore;Ljava/util/Calendar;Ljava/lang/String;Ljava/util/List;Ljava/util/Set;I)Ljava/util/ArrayList;
    move-result-object v14
    invoke-interface {v10, v14}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v13, v13, 0x1
    goto :collect_days

    :days_collected
    new-instance v15, Landroid/widget/LinearLayout;
    invoke-direct {v15, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V
    const/4 v14, 0x0
    invoke-virtual {v15, v14}, Landroid/widget/LinearLayout;->setOrientation(I)V
    const/4 v13, 0x0

    :build_headers
    const/4 v12, 0x5
    if-ge v13, v12, :headers_built
    invoke-virtual {v5}, Ljava/util/Calendar;->clone()Ljava/lang/Object;
    move-result-object v17
    check-cast v17, Ljava/util/Calendar;
    const/16 v18, 0x6
    move/from16 v19, v13
    invoke-virtual/range {v17 .. v19}, Ljava/util/Calendar;->add(II)V

    move-object/from16 v18, v0
    move-object/from16 v19, v1
    move-object/from16 v20, v3
    move-object/from16 v21, v17
    move-object/from16 v22, v4
    invoke-static/range {v18 .. v22}, LSLAgendaGrid;->makeHeaderCell(Landroid/content/Context;LSLAgendaPanel;LSLAgendaTheme;Ljava/util/Calendar;Ljava/util/Calendar;)Landroid/widget/LinearLayout;
    move-result-object v23

    new-instance v24, Landroid/widget/LinearLayout$LayoutParams;
    const/16 v25, 0x0
    const/16 v26, -0x2
    const/high16 v27, 0x3f800000    # 1.0f
    invoke-direct/range {v24 .. v27}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V
    move-object/from16 v25, v15
    move-object/from16 v26, v23
    move-object/from16 v27, v24
    invoke-virtual/range {v25 .. v27}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const/4 v14, 0x4
    if-ge v13, v14, :no_header_separator
    move-object/from16 v22, v0
    move-object/from16 v23, v15
    invoke-static/range {v22 .. v23}, LSLAgendaGrid;->addVerticalSeparator(Landroid/content/Context;Landroid/widget/LinearLayout;)V
    :no_header_separator
    add-int/lit8 v13, v13, 0x1
    goto :build_headers

    :headers_built
    new-instance v24, Landroid/widget/LinearLayout$LayoutParams;
    const/16 v25, -0x1
    const/16 v26, -0x2
    invoke-direct/range {v24 .. v26}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V
    move-object/from16 v25, v28
    move-object/from16 v26, v15
    move-object/from16 v27, v24
    invoke-virtual/range {v25 .. v27}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    move-object/from16 v22, v0
    move-object/from16 v23, v28
    invoke-static/range {v22 .. v23}, LSLAgendaGrid;->addHorizontalDivider(Landroid/content/Context;Landroid/widget/LinearLayout;)V

    move-object/from16 v18, v28
    move-object/from16 v19, v0
    move-object/from16 v20, v1
    move-object/from16 v21, v2
    move-object/from16 v22, v3
    move-object/from16 v23, v11
    move-object/from16 v24, v5
    invoke-static/range {v18 .. v24}, LSLAgendaGrid;->addSpanRows(Landroid/widget/LinearLayout;Landroid/content/Context;LSLAgendaPanel;LSLAgendaStore;LSLAgendaTheme;Ljava/util/List;Ljava/util/Calendar;)V

    new-instance v15, Landroid/widget/LinearLayout;
    invoke-direct {v15, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V
    const/4 v14, 0x0
    invoke-virtual {v15, v14}, Landroid/widget/LinearLayout;->setOrientation(I)V
    const/16 v18, 0x0

    :build_columns
    move/from16 v11, v18
    const/4 v12, 0x5
    if-ge v11, v12, :columns_built

    invoke-interface {v10, v11}, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object v9
    check-cast v9, Ljava/util/List;
    new-instance v13, Landroid/widget/LinearLayout;
    invoke-direct {v13, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V
    const/4 v14, 0x1
    invoke-virtual {v13, v14}, Landroid/widget/LinearLayout;->setOrientation(I)V
    const/high16 v14, 0x435c0000    # 220.0f
    invoke-static {v0, v14}, LSLAgendaViews;->dp(Landroid/content/Context;F)I
    move-result v14
    invoke-virtual {v13, v14}, Landroid/view/View;->setMinimumHeight(I)V
    const/4 v11, 0x0

    :column_events
    invoke-interface {v9}, Ljava/util/List;->size()I
    move-result v12
    if-ge v11, v12, :column_events_done
    invoke-interface {v9, v11}, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object v12
    check-cast v12, LSLAgendaItem;
    iget-boolean v8, v12, LSLAgendaItem;->isSystemCalendar:Z
    if-eqz v8, :user_agenda_item
    const/4 v8, 0x2
    goto :column_kind_ready
    :user_agenda_item
    const/4 v8, 0x0

    :column_kind_ready
    move-object/from16 v22, v0
    move-object/from16 v23, v1
    move-object/from16 v24, v2
    move-object/from16 v25, v3
    move-object/from16 v26, v12
    move/from16 v27, v8
    invoke-static/range {v22 .. v27}, LSLAgendaGrid;->makeBlock(Landroid/content/Context;LSLAgendaPanel;LSLAgendaStore;LSLAgendaTheme;Ljava/lang/Object;I)Landroid/view/View;
    move-result-object v22
    move-object/from16 v23, v0
    move-object/from16 v24, v13
    move-object/from16 v25, v22
    invoke-static/range {v23 .. v25}, LSLAgendaGrid;->addStackedBlock(Landroid/content/Context;Landroid/widget/LinearLayout;Landroid/view/View;)V
    add-int/lit8 v11, v11, 0x1
    goto :column_events

    :column_events_done
    new-instance v19, Landroid/widget/LinearLayout$LayoutParams;
    const/16 v20, 0x0
    const/16 v21, -0x2
    const/high16 v22, 0x3f800000    # 1.0f
    invoke-direct/range {v19 .. v22}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V
    move-object/from16 v23, v15
    move-object/from16 v24, v13
    move-object/from16 v25, v19
    invoke-virtual/range {v23 .. v25}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    const/4 v14, 0x4
    move/from16 v11, v18
    if-ge v11, v14, :no_body_separator
    move-object/from16 v22, v0
    move-object/from16 v23, v15
    invoke-static/range {v22 .. v23}, LSLAgendaGrid;->addVerticalSeparator(Landroid/content/Context;Landroid/widget/LinearLayout;)V
    :no_body_separator
    add-int/lit8 v18, v18, 0x1
    goto :build_columns

    :columns_built
    new-instance v19, Landroid/widget/LinearLayout$LayoutParams;
    const/16 v20, -0x1
    const/16 v21, -0x2
    invoke-direct/range {v19 .. v21}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V
    move-object/from16 v22, v28
    move-object/from16 v23, v15
    move-object/from16 v24, v19
    invoke-virtual/range {v22 .. v24}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    return-object v28
.end method

.method private static collectDay(LSLAgendaStore;Ljava/util/Calendar;Ljava/lang/String;Ljava/util/List;Ljava/util/Set;I)Ljava/util/ArrayList;
    .locals 14

    move-object/from16 v0, p0
    move-object/from16 v1, p1
    move-object/from16 v2, p2
    move-object/from16 v3, p3
    move-object/from16 v4, p4
    move/from16 v5, p5

    invoke-static {v1}, LSLAgendaStore;->dateKey(Ljava/util/Calendar;)Ljava/lang/String;
    move-result-object v6
    new-instance v7, Ljava/util/ArrayList;
    invoke-direct {v7}, Ljava/util/ArrayList;-><init>()V
    invoke-virtual {v0, v1}, LSLAgendaStore;->getItemsForDate(Ljava/util/Calendar;)Ljava/util/List;
    move-result-object v8
    const/4 v9, 0x0

    :grid_day_item_loop
    invoke-interface {v8}, Ljava/util/List;->size()I
    move-result v10
    if-ge v9, v10, :grid_day_items_done
    invoke-interface {v8, v9}, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object v10
    check-cast v10, LSLAgendaItem;

    iget-object v11, v10, LSLAgendaItem;->spanEndKey:Ljava/lang/String;
    if-eqz v11, :grid_add_day_item
    iget-object v12, v10, LSLAgendaItem;->dateKey:Ljava/lang/String;
    if-eqz v12, :grid_add_day_item
    invoke-virtual {v11, v12}, Ljava/lang/String;->compareTo(Ljava/lang/String;)I
    move-result v13
    if-lez v13, :grid_add_day_item

    invoke-virtual {v12, v2}, Ljava/lang/String;->compareTo(Ljava/lang/String;)I
    move-result v13
    if-ltz v13, :grid_span_started_before_week
    invoke-virtual {v12, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v13
    if-eqz v13, :grid_next_day_item
    goto :grid_include_span

    :grid_span_started_before_week
    if-nez v5, :grid_next_day_item

    :grid_include_span
    iget-object v13, v10, LSLAgendaItem;->id:Ljava/lang/String;
    invoke-interface {v4, v13}, Ljava/util/Set;->add(Ljava/lang/Object;)Z
    move-result v13
    if-eqz v13, :grid_next_day_item
    invoke-interface {v3, v10}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    goto :grid_next_day_item

    :grid_add_day_item
    invoke-interface {v7, v10}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :grid_next_day_item
    add-int/lit8 v9, v9, 0x1
    goto :grid_day_item_loop

    :grid_day_items_done
    return-object v7
.end method

.method private static makeHeaderCell(Landroid/content/Context;LSLAgendaPanel;LSLAgendaTheme;Ljava/util/Calendar;Ljava/util/Calendar;)Landroid/widget/LinearLayout;
    .locals 16

    move-object/from16 v0, p0
    move-object/from16 v1, p1
    move-object/from16 v2, p2
    move-object/from16 v3, p3
    move-object/from16 v4, p4

    new-instance v5, Landroid/widget/LinearLayout;
    invoke-direct {v5, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V
    const/4 v6, 0x1
    invoke-virtual {v5, v6}, Landroid/widget/LinearLayout;->setOrientation(I)V
    const/16 v6, 0x11
    invoke-virtual {v5, v6}, Landroid/widget/LinearLayout;->setGravity(I)V

    const/high16 v7, 0x3f800000    # 1.0f
    invoke-static {v0, v7}, LSLAgendaViews;->dp(Landroid/content/Context;F)I
    move-result v8
    const/high16 v7, 0x40c00000    # 6.0f
    invoke-static {v0, v7}, LSLAgendaViews;->dp(Landroid/content/Context;F)I
    move-result v9
    invoke-virtual {v5, v8, v9, v8, v9}, Landroid/widget/LinearLayout;->setPadding(IIII)V
    const/high16 v7, 0x42800000    # 64.0f
    invoke-static {v0, v7}, LSLAgendaViews;->dp(Landroid/content/Context;F)I
    move-result v7
    invoke-virtual {v5, v7}, Landroid/view/View;->setMinimumHeight(I)V

    invoke-static {v3}, LSLAgendaStore;->dateKey(Ljava/util/Calendar;)Ljava/lang/String;
    move-result-object v10
    invoke-static {v4}, LSLAgendaStore;->dateKey(Ljava/util/Calendar;)Ljava/lang/String;
    move-result-object v11
    invoke-virtual {v10, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v12
    if-eqz v12, :no_selected_bg
    iget v13, v2, LSLAgendaTheme;->selectedDayBg:I
    iget v14, v2, LSLAgendaTheme;->selectedDayBorder:I
    const/high16 v15, 0x3f800000    # 1.0f
    const/high16 v7, 0x40800000    # 4.0f
    invoke-static {v13, v14, v15, v7, v0}, LSLAgendaViews;->roundedRect(IIFFLandroid/content/Context;)Landroid/graphics/drawable/GradientDrawable;
    move-result-object v13
    invoke-virtual {v5, v13}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    :no_selected_bg
    const/4 v6, 0x7
    invoke-virtual {v3, v6}, Ljava/util/Calendar;->get(I)I
    move-result v6
    const/4 v7, 0x1
    if-ne v6, v7, :header_weekday
    const/4 v6, 0x6
    goto :header_index_ready
    :header_weekday
    add-int/lit8 v6, v6, -0x2
    :header_index_ready
    sget-object v7, LSLAgendaGrid;->DAYS:[Ljava/lang/String;
    aget-object v7, v7, v6

    new-instance v8, Landroid/widget/TextView;
    invoke-direct {v8, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V
    invoke-virtual {v8, v7}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    const/4 v9, 0x2
    const/high16 v10, 0x41400000    # 12.0f
    invoke-virtual {v8, v9, v10}, Landroid/widget/TextView;->setTextSize(IF)V
    iget-object v10, v2, LSLAgendaTheme;->fontMedium:Landroid/graphics/Typeface;
    invoke-virtual {v8, v10}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V
    iget v10, v2, LSLAgendaTheme;->textMuted:I
    invoke-virtual {v8, v10}, Landroid/widget/TextView;->setTextColor(I)V
    const/4 v10, 0x0
    invoke-virtual {v8, v10}, Landroid/widget/TextView;->setIncludeFontPadding(Z)V
    const/16 v11, 0x11
    invoke-virtual {v8, v11}, Landroid/widget/TextView;->setGravity(I)V
    invoke-virtual {v5, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance v8, Landroid/widget/TextView;
    invoke-direct {v8, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V
    const/4 v10, 0x5
    invoke-virtual {v3, v10}, Ljava/util/Calendar;->get(I)I
    move-result v10
    invoke-static {v10}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;
    move-result-object v10
    invoke-virtual {v8, v10}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    const/4 v9, 0x2
    const/high16 v10, 0x41700000    # 15.0f
    invoke-virtual {v8, v9, v10}, Landroid/widget/TextView;->setTextSize(IF)V
    const/4 v10, 0x0
    invoke-virtual {v8, v10}, Landroid/widget/TextView;->setIncludeFontPadding(Z)V
    const/16 v10, 0x11
    invoke-virtual {v8, v10}, Landroid/widget/TextView;->setGravity(I)V
    if-eqz v12, :date_not_selected
    iget-object v10, v2, LSLAgendaTheme;->fontBold:Landroid/graphics/Typeface;
    iget v11, v2, LSLAgendaTheme;->textPrimary:I
    goto :date_style_ready
    :date_not_selected
    iget-object v10, v2, LSLAgendaTheme;->fontMedium:Landroid/graphics/Typeface;
    iget v11, v2, LSLAgendaTheme;->textSecondary:I
    :date_style_ready
    invoke-virtual {v8, v10}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V
    invoke-virtual {v8, v11}, Landroid/widget/TextView;->setTextColor(I)V
    invoke-virtual {v5, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance v8, Landroid/view/View;
    invoke-direct {v8, v0}, Landroid/view/View;-><init>(Landroid/content/Context;)V
    const v9, 0x26ffffff
    invoke-virtual {v8, v9}, Landroid/view/View;->setBackgroundColor(I)V
    new-instance v9, Landroid/widget/LinearLayout$LayoutParams;
    const/4 v10, -0x1
    const/4 v11, 0x1
    invoke-direct {v9, v10, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V
    invoke-virtual {v5, v8, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v8, LSLAgendaPanel$4;
    invoke-direct {v8, v1, v3}, LSLAgendaPanel$4;-><init>(LSLAgendaPanel;Ljava/util/Calendar;)V
    invoke-virtual {v5, v8}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V
    return-object v5
.end method

.method private static colorFor(Ljava/lang/String;)I
    .locals 3

    invoke-virtual {p0}, Ljava/lang/String;->hashCode()I
    move-result v0
    rem-int/lit8 v0, v0, 0x6
    if-gez v0, :color_index_ready
    add-int/lit8 v0, v0, 0x6
    :color_index_ready
    sget-object v1, LSLAgendaGrid;->COLORS:[I
    aget v2, v1, v0
    return v2
.end method

.method private static makeBlock(Landroid/content/Context;LSLAgendaPanel;LSLAgendaStore;LSLAgendaTheme;Ljava/lang/Object;I)Landroid/view/View;
    .locals 24

    move-object/from16 v0, p0
    move-object/from16 v1, p1
    move-object/from16 v2, p2
    move-object/from16 v3, p3
    move-object/from16 v4, p4
    move/from16 v5, p5

    check-cast v4, LSLAgendaItem;
    iget-object v6, v4, LSLAgendaItem;->id:Ljava/lang/String;
    iget-object v7, v4, LSLAgendaItem;->title:Ljava/lang/String;
    iget-boolean v9, v4, LSLAgendaItem;->completed:Z
    invoke-static {v0, v4, v5}, LSLAgendaGrid;->formatEventTime(Landroid/content/Context;Ljava/lang/Object;I)Ljava/lang/String;
    move-result-object v8
    invoke-static {v6}, LSLAgendaGrid;->colorFor(Ljava/lang/String;)I
    move-result v10

    new-instance v11, Landroid/widget/LinearLayout;
    invoke-direct {v11, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V
    const/4 v12, 0x1
    invoke-virtual {v11, v12}, Landroid/widget/LinearLayout;->setOrientation(I)V
    const/high16 v12, 0x40a00000    # 5.0f
    invoke-static {v0, v12}, LSLAgendaViews;->dp(Landroid/content/Context;F)I
    move-result v12
    invoke-virtual {v11, v12, v12, v12, v12}, Landroid/widget/LinearLayout;->setPadding(IIII)V
    const/high16 v12, 0x42300000    # 44.0f
    invoke-static {v0, v12}, LSLAgendaViews;->dp(Landroid/content/Context;F)I
    move-result v12
    invoke-virtual {v11, v12}, Landroid/view/View;->setMinimumHeight(I)V
    const/4 v13, 0x0
    const/4 v14, 0x0
    const/high16 v15, 0x40a00000    # 5.0f
    invoke-static {v10, v13, v14, v15, v0}, LSLAgendaViews;->roundedRect(IIFFLandroid/content/Context;)Landroid/graphics/drawable/GradientDrawable;
    move-result-object v15
    invoke-virtual {v11, v15}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    new-instance v12, Landroid/widget/LinearLayout;
    invoke-direct {v12, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V
    const/4 v13, 0x0
    invoke-virtual {v12, v13}, Landroid/widget/LinearLayout;->setOrientation(I)V
    const/16 v13, 0x10
    invoke-virtual {v12, v13}, Landroid/widget/LinearLayout;->setGravity(I)V

    invoke-static {v0, v8}, LSLAgendaGrid;->formatTime(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v13
    invoke-virtual {v13}, Ljava/lang/String;->length()I
    move-result v14
    if-lez v14, :block_any_time
    move-object v14, v13
    goto :block_time_ready
    :block_any_time
    const-string v14, "Any time"
    :block_time_ready

    new-instance v15, Landroid/widget/TextView;
    invoke-direct {v15, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V
    invoke-virtual {v15, v14}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    const/4 v13, 0x2
    const/high16 v14, 0x41400000    # 12.0f
    invoke-virtual {v15, v13, v14}, Landroid/widget/TextView;->setTextSize(IF)V
    iget-object v14, v3, LSLAgendaTheme;->fontMedium:Landroid/graphics/Typeface;
    invoke-virtual {v15, v14}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V
    const v14, -0x1a000001
    invoke-virtual {v15, v14}, Landroid/widget/TextView;->setTextColor(I)V
    const/4 v14, 0x0
    invoke-virtual {v15, v14}, Landroid/widget/TextView;->setIncludeFontPadding(Z)V
    const/4 v14, 0x1
    invoke-virtual {v15, v14}, Landroid/widget/TextView;->setSingleLine(Z)V
    sget-object v14, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;
    invoke-virtual {v15, v14}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V
    new-instance v17, Landroid/widget/LinearLayout$LayoutParams;
    const/16 v18, 0x0
    const/16 v19, -0x2
    const/high16 v20, 0x3f800000    # 1.0f
    invoke-direct/range {v17 .. v20}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V
    move-object/from16 v13, v15
    move-object/from16 v14, v17
    invoke-virtual {v12, v13, v14}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    iget v14, v4, LSLAgendaItem;->type:I
    const/4 v15, 0x2
    if-ne v14, v15, :no_status_mark
    iget-boolean v14, v4, LSLAgendaItem;->isSystemCalendar:Z
    if-nez v14, :no_status_mark

    new-instance v15, Landroid/widget/TextView;
    invoke-direct {v15, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V
    if-eqz v9, :status_mark_open
    const-string v13, "✓"
    goto :status_mark_ready
    :status_mark_open
    const-string v13, "○"
    :status_mark_ready
    invoke-virtual {v15, v13}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    const/4 v13, 0x2
    const/high16 v14, 0x41200000    # 10.0f
    invoke-virtual {v15, v13, v14}, Landroid/widget/TextView;->setTextSize(IF)V
    iget-object v14, v3, LSLAgendaTheme;->fontSemiBold:Landroid/graphics/Typeface;
    invoke-virtual {v15, v14}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V
    const/4 v14, -0x1
    invoke-virtual {v15, v14}, Landroid/widget/TextView;->setTextColor(I)V
    const/4 v14, 0x0
    invoke-virtual {v15, v14}, Landroid/widget/TextView;->setIncludeFontPadding(Z)V
    invoke-virtual {v12, v15}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
    new-instance v14, LSLAgendaPanel$7;
    invoke-direct {v14, v1, v4}, LSLAgendaPanel$7;-><init>(LSLAgendaPanel;LSLAgendaItem;)V
    invoke-virtual {v15, v14}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V
    :no_status_mark
    invoke-virtual {v11, v12}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance v15, Landroid/widget/TextView;
    invoke-direct {v15, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V
    invoke-virtual {v15, v7}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    const/4 v13, 0x2
    const/high16 v14, 0x41500000    # 13.0f
    invoke-virtual {v15, v13, v14}, Landroid/widget/TextView;->setTextSize(IF)V
    iget-object v14, v3, LSLAgendaTheme;->fontSemiBold:Landroid/graphics/Typeface;
    invoke-virtual {v15, v14}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V
    const/4 v14, -0x1
    invoke-virtual {v15, v14}, Landroid/widget/TextView;->setTextColor(I)V
    const/4 v14, 0x0
    invoke-virtual {v15, v14}, Landroid/widget/TextView;->setIncludeFontPadding(Z)V
    const/4 v14, 0x1
    invoke-virtual {v15, v14}, Landroid/widget/TextView;->setSingleLine(Z)V
    sget-object v14, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;
    invoke-virtual {v15, v14}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V
    invoke-virtual {v11, v15}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance v14, LSLAgendaPanel$8;
    invoke-direct {v14, v1, v4}, LSLAgendaPanel$8;-><init>(LSLAgendaPanel;LSLAgendaItem;)V
    invoke-virtual {v11, v14}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V
    return-object v11
.end method

.method private static addVerticalSeparator(Landroid/content/Context;Landroid/widget/LinearLayout;)V
    .locals 6
    move-object/from16 v0, p0
    move-object/from16 v1, p1
    new-instance v2, Landroid/view/View;
    invoke-direct {v2, v0}, Landroid/view/View;-><init>(Landroid/content/Context;)V
    const v3, 0x26ffffff
    invoke-virtual {v2, v3}, Landroid/view/View;->setBackgroundColor(I)V
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;
    const/4 v4, 0x1
    const/4 v5, -0x1
    invoke-direct {v3, v4, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V
    invoke-virtual {v1, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    return-void
.end method

.method private static addHorizontalDivider(Landroid/content/Context;Landroid/widget/LinearLayout;)V
    .locals 6
    move-object/from16 v0, p0
    move-object/from16 v1, p1
    new-instance v2, Landroid/view/View;
    invoke-direct {v2, v0}, Landroid/view/View;-><init>(Landroid/content/Context;)V
    const v3, 0x26ffffff
    invoke-virtual {v2, v3}, Landroid/view/View;->setBackgroundColor(I)V
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;
    const/4 v4, -0x1
    const/4 v5, 0x1
    invoke-direct {v3, v4, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V
    invoke-virtual {v1, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    return-void
.end method

.method private static addStackedBlock(Landroid/content/Context;Landroid/widget/LinearLayout;Landroid/view/View;)V
    .locals 8
    move-object/from16 v0, p0
    move-object/from16 v1, p1
    move-object/from16 v2, p2
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;
    const/4 v4, -0x1
    const/4 v5, -0x2
    invoke-direct {v3, v4, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V
    const/high16 v4, 0x40200000    # 2.5f
    invoke-static {v0, v4}, LSLAgendaViews;->dp(Landroid/content/Context;F)I
    move-result v4
    invoke-virtual {v3, v4, v4, v4, v4}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V
    invoke-virtual {v1, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    return-void
.end method

.method private static addSpanRows(Landroid/widget/LinearLayout;Landroid/content/Context;LSLAgendaPanel;LSLAgendaStore;LSLAgendaTheme;Ljava/util/List;Ljava/util/Calendar;)V
    .locals 27

    move-object/from16 v0, p0
    move-object/from16 v1, p1
    move-object/from16 v2, p2
    move-object/from16 v3, p3
    move-object/from16 v4, p4
    move-object/from16 v5, p5
    move-object/from16 v6, p6

    invoke-static {v6}, LSLAgendaStore;->dateKey(Ljava/util/Calendar;)Ljava/lang/String;
    move-result-object v7
    const/4 v8, 0x0

    :span_row_loop
    invoke-interface {v5}, Ljava/util/List;->size()I
    move-result v9
    if-ge v8, v9, :span_rows_done
    invoke-interface {v5, v8}, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object v9
    check-cast v9, LSLAgendaItem;

    iget-object v10, v9, LSLAgendaItem;->dateKey:Ljava/lang/String;
    iget-object v11, v9, LSLAgendaItem;->spanEndKey:Ljava/lang/String;
    if-eqz v10, :next_span_row
    if-eqz v11, :next_span_row

    invoke-static {v7, v10}, LSLAgendaStore;->daysBetween(Ljava/lang/String;Ljava/lang/String;)I
    move-result v12
    if-gez v12, :span_start_ready
    const/4 v12, 0x0
    :span_start_ready
    invoke-static {v7, v11}, LSLAgendaStore;->daysBetween(Ljava/lang/String;Ljava/lang/String;)I
    move-result v13
    const/4 v14, 0x4
    if-le v13, v14, :span_end_ready
    move v13, v14
    :span_end_ready
    if-lt v13, v12, :next_span_row

    new-instance v14, Landroid/widget/LinearLayout;
    invoke-direct {v14, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V
    const/4 v15, 0x0
    invoke-virtual {v14, v15}, Landroid/widget/LinearLayout;->setOrientation(I)V

    if-lez v12, :span_no_leading_space
    new-instance v15, Landroid/view/View;
    invoke-direct {v15, v1}, Landroid/view/View;-><init>(Landroid/content/Context;)V
    new-instance v16, Landroid/widget/LinearLayout$LayoutParams;
    const/16 v17, 0x0
    const/16 v18, -0x2
    int-to-float v10, v12
    move/from16 v19, v10
    invoke-direct/range {v16 .. v19}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V
    move-object/from16 v10, v16
    invoke-virtual {v14, v15, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    :span_no_leading_space

    const/16 v20, 0x2
    move-object/from16 v21, v1
    move-object/from16 v22, v2
    move-object/from16 v23, v3
    move-object/from16 v24, v4
    move-object/from16 v25, v9
    move/from16 v26, v20
    invoke-static/range {v21 .. v26}, LSLAgendaGrid;->makeBlock(Landroid/content/Context;LSLAgendaPanel;LSLAgendaStore;LSLAgendaTheme;Ljava/lang/Object;I)Landroid/view/View;
    move-result-object v15

    sub-int v16, v13, v12
    add-int/lit8 v16, v16, 0x1
    move/from16 v11, v16
    int-to-float v10, v11
    move/from16 v19, v10
    new-instance v16, Landroid/widget/LinearLayout$LayoutParams;
    const/16 v17, 0x0
    const/16 v18, -0x2
    invoke-direct/range {v16 .. v19}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V
    const/high16 v10, 0x3f800000    # 1.0f
    invoke-static {v1, v10}, LSLAgendaViews;->dp(Landroid/content/Context;F)I
    move-result v11
    move-object/from16 v10, v16
    invoke-virtual {v10, v11, v11, v11, v11}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V
    invoke-virtual {v14, v15, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const/16 v17, 0x4
    sub-int v17, v17, v13
    if-lez v17, :span_no_trailing_space
    new-instance v15, Landroid/view/View;
    invoke-direct {v15, v1}, Landroid/view/View;-><init>(Landroid/content/Context;)V
    move/from16 v11, v17
    int-to-float v10, v11
    move/from16 v19, v10
    new-instance v16, Landroid/widget/LinearLayout$LayoutParams;
    const/16 v17, 0x0
    const/16 v18, -0x2
    invoke-direct/range {v16 .. v19}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V
    move-object/from16 v10, v16
    invoke-virtual {v14, v15, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    :span_no_trailing_space

    new-instance v16, Landroid/widget/LinearLayout$LayoutParams;
    const/16 v17, -0x1
    const/16 v18, -0x2
    invoke-direct/range {v16 .. v18}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V
    move-object/from16 v10, v16
    invoke-virtual {v0, v14, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    :next_span_row
    add-int/lit8 v8, v8, 0x1
    goto :span_row_loop

    :span_rows_done
    return-void
.end method

.method public static formatTime(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;
    .locals 8

    if-eqz p1, :format_empty
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;
    move-result-object v0
    invoke-virtual {v0}, Ljava/lang/String;->length()I
    move-result v1
    if-lez v1, :format_empty

    const-string v1, "All day"
    invoke-virtual {v0, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z
    move-result v1
    if-eqz v1, :format_check_12h
    return-object v0

    :format_check_12h
    sget-object v1, Ljava/util/Locale;->US:Ljava/util/Locale;
    invoke-virtual {v0, v1}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;
    move-result-object v2
    const-string v3, "AM"
    invoke-virtual {v2, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z
    move-result v3
    if-nez v3, :format_has_period
    const-string v3, "PM"
    invoke-virtual {v2, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z
    move-result v3
    if-eqz v3, :format_parse_24h

    :format_has_period
    return-object v2

    :format_parse_24h
    :try_start_0
    new-instance v3, Ljava/text/SimpleDateFormat;
    const-string v4, "HH:mm"
    invoke-direct {v3, v4, v1}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V
    invoke-virtual {v3, v0}, Ljava/text/SimpleDateFormat;->parse(Ljava/lang/String;)Ljava/util/Date;
    move-result-object v4
    new-instance v5, Ljava/text/SimpleDateFormat;
    const-string v6, "h:mm a"
    invoke-direct {v5, v6, v1}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V
    invoke-virtual {v5, v4}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;
    move-result-object v0
    :try_end_0
    return-object v0

    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :format_parse_failed
    :format_parse_failed
    return-object v0

    :format_empty
    const-string v0, ""
    return-object v0
.end method

.method private static formatEventTime(Landroid/content/Context;Ljava/lang/Object;I)Ljava/lang/String;
    .locals 5

    move-object/from16 v0, p0
    move-object/from16 v1, p1
    move/from16 v2, p2
    check-cast v1, LSLAgendaItem;
    iget-object v3, v1, LSLAgendaItem;->timeText:Ljava/lang/String;
    invoke-static {v0, v3}, LSLAgendaGrid;->formatTime(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v3

    const/4 v4, 0x2
    if-ne v2, v4, :event_time_done
    iget-object v4, v1, LSLAgendaItem;->endTimeText:Ljava/lang/String;
    if-eqz v4, :event_time_done
    invoke-static {v0, v4}, LSLAgendaGrid;->formatTime(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v4
    invoke-static {v3, v4}, LSLAgendaGrid;->compactTimeRange(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v3

    :event_time_done
    return-object v3
.end method

.method private static compactTimeRange(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 8

    if-eqz p0, :compact_return_end
    if-eqz p1, :compact_return_start

    invoke-virtual {p0}, Ljava/lang/String;->length()I
    move-result v0
    if-lez v0, :compact_return_end
    invoke-virtual {p1}, Ljava/lang/String;->length()I
    move-result v0
    if-lez v0, :compact_return_start

    const-string v0, "All day"
    invoke-virtual {p0, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z
    move-result v1
    if-eqz v1, :compact_check_end_all_day
    return-object p0

    :compact_check_end_all_day
    invoke-virtual {p1, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z
    move-result v1
    if-eqz v1, :compact_strip_minutes
    return-object p0

    :compact_strip_minutes
    const-string v0, ":00"
    const-string v1, ""
    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;
    move-result-object v2
    invoke-virtual {p1, v0, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;
    move-result-object v3
    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v4
    if-eqz v4, :compact_check_am
    return-object v2

    :compact_check_am
    const-string v0, " AM"
    invoke-virtual {v2, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z
    move-result v4
    if-eqz v4, :compact_check_pm
    invoke-virtual {v3, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z
    move-result v4
    if-eqz v4, :compact_separate_periods
    goto :compact_same_period

    :compact_check_pm
    const-string v0, " PM"
    invoke-virtual {v2, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z
    move-result v4
    if-eqz v4, :compact_separate_periods
    invoke-virtual {v3, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z
    move-result v4
    if-eqz v4, :compact_separate_periods

    :compact_same_period
    invoke-virtual {v2}, Ljava/lang/String;->length()I
    move-result v4
    add-int/lit8 v4, v4, -0x3
    const/4 v5, 0x0
    invoke-virtual {v2, v5, v4}, Ljava/lang/String;->substring(II)Ljava/lang/String;
    move-result-object v6
    invoke-virtual {v3}, Ljava/lang/String;->length()I
    move-result v4
    add-int/lit8 v4, v4, -0x3
    invoke-virtual {v3, v5, v4}, Ljava/lang/String;->substring(II)Ljava/lang/String;
    move-result-object v7
    new-instance v5, Ljava/lang/StringBuilder;
    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    const-string v1, "–"
    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/CharSequence;)Ljava/lang/StringBuilder;
    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/CharSequence;)Ljava/lang/StringBuilder;
    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/CharSequence;)Ljava/lang/StringBuilder;
    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v2
    return-object v2

    :compact_separate_periods
    new-instance v5, Ljava/lang/StringBuilder;
    invoke-direct {v5, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    const-string v1, "–"
    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/CharSequence;)Ljava/lang/StringBuilder;
    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/CharSequence;)Ljava/lang/StringBuilder;
    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v2
    return-object v2

    :compact_return_end
    return-object p1

    :compact_return_start
    return-object p0
.end method
