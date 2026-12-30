.class public Lcom/hltz/classreminder/WeatherScheduler;
.super Ljava/lang/Object;
.source "WeatherScheduler.java"


# static fields
.field private static final HOURS:[I

.field private static final LEAD_MINUTES:I = 0x3c

.field private static final MINS:[I


# direct methods
.method static constructor <clinit>()V
    .locals 5

    .line 21
    const/16 v0, 0xf

    const/16 v1, 0x13

    const/16 v2, 0x8

    const/16 v3, 0xa

    const/16 v4, 0xe

    filled-new-array {v2, v3, v4, v0, v1}, [I

    move-result-object v0

    sput-object v0, Lcom/hltz/classreminder/WeatherScheduler;->HOURS:[I

    .line 22
    const/4 v0, 0x0

    const/16 v1, 0x32

    const/16 v2, 0x1e

    const/16 v3, 0x14

    filled-new-array {v2, v3, v0, v1, v0}, [I

    move-result-object v0

    sput-object v0, Lcom/hltz/classreminder/WeatherScheduler;->MINS:[I

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 19
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static parseStart(Ljava/lang/String;)Ljava/util/Calendar;
    .locals 9

    .line 101
    :try_start_0
    const-string v0, "-"

    invoke-virtual {p0, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    .line 102
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v7

    .line 103
    const/4 v8, 0x0

    aget-object v0, p0, v8

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1

    const/4 v0, 0x1

    aget-object v2, p0, v0

    invoke-static {v2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v2

    sub-int/2addr v2, v0

    const/4 v0, 0x2

    aget-object p0, p0, v0

    invoke-static {p0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v3

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v4, 0x0

    move-object v0, v7

    invoke-virtual/range {v0 .. v6}, Ljava/util/Calendar;->set(IIIIII)V

    .line 104
    const/16 p0, 0xe

    invoke-virtual {v7, p0, v8}, Ljava/util/Calendar;->set(II)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 105
    return-object v7

    .line 106
    :catch_0
    move-exception p0

    .line 107
    const/4 p0, 0x0

    return-object p0
.end method

.method public static scheduleAll(Landroid/content/Context;Ljava/util/Map;)I
    .locals 25
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Integer;",
            ">;)I"
        }
    .end annotation

    .line 26
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    new-instance v2, Lcom/hltz/classreminder/Store;

    invoke-direct {v2, v0}, Lcom/hltz/classreminder/Store;-><init>(Landroid/content/Context;)V

    .line 27
    invoke-virtual {v2}, Lcom/hltz/classreminder/Store;->weatherEnabled()Z

    move-result v3

    const/4 v4, 0x0

    if-eqz v3, :cond_10

    if-eqz v1, :cond_10

    invoke-interface/range {p1 .. p1}, Ljava/util/Map;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_0

    move v0, v4

    goto/16 :goto_8

    .line 29
    :cond_0
    invoke-virtual {v2}, Lcom/hltz/classreminder/Store;->loadCourses()Ljava/util/List;

    move-result-object v3

    .line 30
    invoke-virtual {v2}, Lcom/hltz/classreminder/Store;->semesterStart()Ljava/lang/String;

    move-result-object v2

    .line 31
    invoke-interface {v3}, Ljava/util/List;->isEmpty()Z

    move-result v5

    if-nez v5, :cond_f

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-eqz v5, :cond_1

    goto/16 :goto_7

    .line 33
    :cond_1
    const-string v5, "alarm"

    invoke-virtual {v0, v5}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/app/AlarmManager;

    .line 34
    if-nez v5, :cond_2

    return v4

    .line 36
    :cond_2
    invoke-static {v2}, Lcom/hltz/classreminder/WeatherScheduler;->parseStart(Ljava/lang/String;)Ljava/util/Calendar;

    move-result-object v2

    .line 37
    if-nez v2, :cond_3

    return v4

    .line 39
    :cond_3
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v6

    .line 40
    new-instance v7, Ljava/text/SimpleDateFormat;

    const-string v8, "yyyy-MM-dd"

    sget-object v9, Ljava/util/Locale;->CHINA:Ljava/util/Locale;

    invoke-direct {v7, v8, v9}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    .line 41
    nop

    .line 43
    move v8, v4

    move v9, v8

    :goto_0
    const/4 v10, 0x2

    if-ge v8, v10, :cond_e

    .line 44
    invoke-virtual {v6}, Ljava/util/Calendar;->clone()Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ljava/util/Calendar;

    .line 45
    const/4 v12, 0x5

    invoke-virtual {v11, v12, v8}, Ljava/util/Calendar;->add(II)V

    .line 46
    const/4 v12, 0x7

    invoke-virtual {v11, v12}, Ljava/util/Calendar;->get(I)I

    move-result v13

    .line 47
    const/4 v14, 0x1

    if-ne v13, v14, :cond_4

    goto :goto_1

    :cond_4
    add-int/lit8 v12, v13, -0x1

    .line 48
    :goto_1
    invoke-virtual {v11}, Ljava/util/Calendar;->getTime()Ljava/util/Date;

    move-result-object v13

    invoke-virtual {v7, v13}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v13

    .line 49
    invoke-static {v2, v11}, Lcom/hltz/classreminder/ReminderScheduler;->weekOf(Ljava/util/Calendar;Ljava/util/Calendar;)I

    move-result v15

    .line 51
    nop

    :goto_2
    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v10

    if-ge v4, v10, :cond_d

    .line 52
    invoke-interface {v3, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Lcom/hltz/classreminder/Course;

    .line 53
    iget v14, v10, Lcom/hltz/classreminder/Course;->dayOfWeek:I

    if-eq v14, v12, :cond_5

    move-object/from16 v18, v2

    move-object/from16 v19, v3

    move-object/from16 v20, v7

    move/from16 v21, v12

    move-object/from16 v22, v13

    move/from16 v23, v15

    const/16 v16, 0x2

    const/16 v17, 0x1

    goto/16 :goto_6

    .line 54
    :cond_5
    iget-object v14, v10, Lcom/hltz/classreminder/Course;->weeks:Ljava/lang/String;

    invoke-static {v14, v15}, Lcom/hltz/classreminder/ScheduleParser;->weekIncluded(Ljava/lang/String;I)Z

    move-result v14

    if-nez v14, :cond_6

    move-object/from16 v18, v2

    move-object/from16 v19, v3

    move-object/from16 v20, v7

    move/from16 v21, v12

    move-object/from16 v22, v13

    move/from16 v23, v15

    const/16 v16, 0x2

    const/16 v17, 0x1

    goto/16 :goto_6

    .line 56
    :cond_6
    sget-object v14, Lcom/hltz/classreminder/WeatherScheduler;->HOURS:[I

    array-length v14, v14

    const/16 v17, 0x1

    add-int/lit8 v14, v14, -0x1

    move-object/from16 v18, v2

    iget v2, v10, Lcom/hltz/classreminder/Course;->startSection:I

    add-int/lit8 v2, v2, -0x1

    const/16 v16, 0x2

    div-int/lit8 v2, v2, 0x2

    move-object/from16 v19, v3

    const/4 v3, 0x0

    invoke-static {v3, v2}, Ljava/lang/Math;->max(II)I

    move-result v2

    invoke-static {v14, v2}, Ljava/lang/Math;->min(II)I

    move-result v2

    .line 57
    sget-object v3, Lcom/hltz/classreminder/WeatherScheduler;->HOURS:[I

    aget v3, v3, v2

    .line 58
    sget-object v14, Lcom/hltz/classreminder/WeatherScheduler;->MINS:[I

    aget v2, v14, v2

    .line 60
    nop

    .line 61
    mul-int/lit8 v14, v3, 0x3c

    add-int/2addr v14, v2

    .line 62
    move-object/from16 v20, v7

    move v7, v14

    :goto_3
    move/from16 v21, v12

    add-int/lit8 v12, v14, 0x5a

    if-ge v7, v12, :cond_8

    .line 63
    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    move-object/from16 v22, v13

    const-string v13, " "

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    sget-object v13, Ljava/util/Locale;->CHINA:Ljava/util/Locale;

    div-int/lit8 v23, v7, 0x3c

    invoke-static/range {v23 .. v23}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v23

    move/from16 v24, v14

    filled-new-array/range {v23 .. v23}, [Ljava/lang/Object;

    move-result-object v14

    move/from16 v23, v15

    const-string v15, "%02d"

    invoke-static {v13, v15, v14}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    .line 64
    invoke-interface {v1, v12}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ljava/lang/Integer;

    .line 65
    if-eqz v12, :cond_7

    invoke-virtual {v12}, Ljava/lang/Integer;->intValue()I

    move-result v12

    const/16 v13, 0x32

    if-lt v12, v13, :cond_7

    move/from16 v7, v17

    goto :goto_4

    .line 62
    :cond_7
    add-int/lit8 v7, v7, 0x3c

    move/from16 v12, v21

    move-object/from16 v13, v22

    move/from16 v15, v23

    move/from16 v14, v24

    goto :goto_3

    :cond_8
    move-object/from16 v22, v13

    move/from16 v23, v15

    const/4 v7, 0x0

    .line 67
    :goto_4
    if-nez v7, :cond_9

    goto/16 :goto_6

    .line 69
    :cond_9
    invoke-virtual {v11}, Ljava/util/Calendar;->clone()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/util/Calendar;

    .line 70
    const/16 v12, 0xb

    invoke-virtual {v7, v12, v3}, Ljava/util/Calendar;->set(II)V

    .line 71
    const/16 v12, 0xc

    invoke-virtual {v7, v12, v2}, Ljava/util/Calendar;->set(II)V

    .line 72
    const/16 v13, 0xd

    const/4 v14, 0x0

    invoke-virtual {v7, v13, v14}, Ljava/util/Calendar;->set(II)V

    .line 73
    const/16 v13, 0xe

    invoke-virtual {v7, v13, v14}, Ljava/util/Calendar;->set(II)V

    .line 74
    const/16 v13, -0x3c

    invoke-virtual {v7, v12, v13}, Ljava/util/Calendar;->add(II)V

    .line 76
    invoke-virtual {v7, v6}, Ljava/util/Calendar;->before(Ljava/lang/Object;)Z

    move-result v12

    if-eqz v12, :cond_a

    goto :goto_6

    .line 77
    :cond_a
    invoke-virtual {v7}, Ljava/util/Calendar;->getTimeInMillis()J

    move-result-wide v12

    invoke-virtual {v6}, Ljava/util/Calendar;->getTimeInMillis()J

    move-result-wide v14

    sub-long/2addr v12, v14

    const-wide/32 v14, 0x493e0

    cmp-long v12, v12, v14

    if-gez v12, :cond_b

    goto :goto_6

    .line 79
    :cond_b
    new-instance v12, Landroid/content/Intent;

    const-class v13, Lcom/hltz/classreminder/WeatherReceiver;

    invoke-direct {v12, v0, v13}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 80
    const-string v13, "name"

    iget-object v14, v10, Lcom/hltz/classreminder/Course;->name:Ljava/lang/String;

    invoke-virtual {v12, v13, v14}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 81
    const-string v13, "room"

    iget-object v10, v10, Lcom/hltz/classreminder/Course;->room:Ljava/lang/String;

    invoke-virtual {v12, v13, v10}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 82
    sget-object v10, Ljava/util/Locale;->CHINA:Ljava/util/Locale;

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    filled-new-array {v3, v2}, [Ljava/lang/Object;

    move-result-object v2

    const-string v3, "%02d:%02d"

    invoke-static {v10, v3, v2}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "time"

    invoke-virtual {v12, v3, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 84
    mul-int/lit8 v2, v4, 0xa

    add-int/lit16 v2, v2, 0x2328

    add-int/2addr v2, v8

    .line 85
    const/high16 v3, 0xc000000

    invoke-static {v0, v12}, Lcom/hltz/classreminder/AccountPanel;->mark(Landroid/content/Context;Landroid/content/Intent;)V
    invoke-static {v0, v2, v12, v3}, Landroid/app/PendingIntent;->getBroadcast(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v2

    .line 88
    sget v3, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v10, 0x1f

    if-lt v3, v10, :cond_c

    invoke-virtual {v5}, Landroid/app/AlarmManager;->canScheduleExactAlarms()Z

    move-result v3

    if-eqz v3, :cond_c

    .line 89
    invoke-virtual {v7}, Ljava/util/Calendar;->getTimeInMillis()J

    move-result-wide v12

    const/4 v3, 0x0

    invoke-virtual {v5, v3, v12, v13, v2}, Landroid/app/AlarmManager;->setExactAndAllowWhileIdle(IJLandroid/app/PendingIntent;)V

    goto :goto_5

    .line 88
    :cond_c
    const/4 v3, 0x0

    .line 91
    invoke-virtual {v7}, Ljava/util/Calendar;->getTimeInMillis()J

    move-result-wide v12

    invoke-virtual {v5, v3, v12, v13, v2}, Landroid/app/AlarmManager;->setAndAllowWhileIdle(IJLandroid/app/PendingIntent;)V

    .line 93
    :goto_5
    add-int/lit8 v9, v9, 0x1

    .line 51
    :goto_6
    add-int/lit8 v4, v4, 0x1

    move/from16 v10, v16

    move/from16 v14, v17

    move-object/from16 v2, v18

    move-object/from16 v3, v19

    move-object/from16 v7, v20

    move/from16 v12, v21

    move-object/from16 v13, v22

    move/from16 v15, v23

    goto/16 :goto_2

    .line 43
    :cond_d
    move-object/from16 v18, v2

    move-object/from16 v19, v3

    move-object/from16 v20, v7

    add-int/lit8 v8, v8, 0x1

    const/4 v4, 0x0

    goto/16 :goto_0

    .line 96
    :cond_e
    return v9

    .line 31
    :cond_f
    :goto_7
    const/4 v0, 0x0

    return v0

    .line 27
    :cond_10
    move v0, v4

    :goto_8
    return v0
.end method
