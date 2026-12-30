.class public Lcom/hltz/classreminder/ReminderScheduler;
.super Ljava/lang/Object;
.source "ReminderScheduler.java"


# static fields
.field private static final DAYS_AHEAD:I = 0xe

.field private static final HOURS:[I

.field private static final MINS:[I


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 16
    const/4 v0, 0x6

    new-array v1, v0, [I

    fill-array-data v1, :array_0

    sput-object v1, Lcom/hltz/classreminder/ReminderScheduler;->HOURS:[I

    .line 17
    new-array v0, v0, [I

    fill-array-data v0, :array_1

    sput-object v0, Lcom/hltz/classreminder/ReminderScheduler;->MINS:[I

    return-void

    :array_0
    .array-data 4
        0x8
        0xa
        0xe
        0xf
        0x13
        0x14
    .end array-data

    :array_1
    .array-data 4
        0x1e
        0x14
        0x0
        0x32
        0x0
        0x1e
    .end array-data
.end method

.method public constructor <init>()V
    .locals 0

    .line 13
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static clamp(I)I
    .locals 1

    .line 108
    sget-object v0, Lcom/hltz/classreminder/ReminderScheduler;->HOURS:[I

    array-length v0, v0

    add-int/lit8 v0, v0, -0x1

    invoke-static {v0, p0}, Ljava/lang/Math;->min(II)I

    move-result p0

    const/4 v0, 0x0

    invoke-static {v0, p0}, Ljava/lang/Math;->max(II)I

    move-result p0

    return p0
.end method

.method static parseStart(Ljava/lang/String;)Ljava/util/Calendar;
    .locals 10

    .line 79
    const/4 v0, 0x0

    if-eqz p0, :cond_1

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_0

    .line 81
    :cond_0
    :try_start_0
    const-string v1, "-"

    invoke-virtual {p0, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    .line 82
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v8

    .line 83
    const/4 v9, 0x0

    aget-object v1, p0, v9

    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v2

    const/4 v1, 0x1

    aget-object v3, p0, v1

    invoke-static {v3}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v3

    sub-int/2addr v3, v1

    const/4 v1, 0x2

    aget-object p0, p0, v1

    invoke-static {p0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v4

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v5, 0x0

    move-object v1, v8

    invoke-virtual/range {v1 .. v7}, Ljava/util/Calendar;->set(IIIIII)V

    .line 84
    const/16 p0, 0xe

    invoke-virtual {v8, p0, v9}, Ljava/util/Calendar;->set(II)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 85
    return-object v8

    .line 86
    :catch_0
    move-exception p0

    .line 87
    return-object v0

    .line 79
    :cond_1
    :goto_0
    return-object v0
.end method

.method public static scheduleAll(Landroid/content/Context;)I
    .locals 18

    .line 21
    move-object/from16 v0, p0

    new-instance v1, Lcom/hltz/classreminder/Store;

    invoke-direct {v1, v0}, Lcom/hltz/classreminder/Store;-><init>(Landroid/content/Context;)V

    .line 22
    invoke-virtual {v1}, Lcom/hltz/classreminder/Store;->loadCourses()Ljava/util/List;

    move-result-object v2

    .line 23
    const-string v3, "alarm"

    invoke-virtual {v0, v3}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/app/AlarmManager;

    .line 24
    if-eqz v3, :cond_9

    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    move-result v5

    if-eqz v5, :cond_0

    goto/16 :goto_6

    .line 26
    :cond_0
    invoke-virtual {v1}, Lcom/hltz/classreminder/Store;->semesterStart()Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Lcom/hltz/classreminder/ReminderScheduler;->parseStart(Ljava/lang/String;)Ljava/util/Calendar;

    move-result-object v5

    .line 27
    invoke-virtual {v1}, Lcom/hltz/classreminder/Store;->advanceMinutes()I

    move-result v1

    .line 28
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v6

    .line 29
    nop

    .line 31
    const/4 v7, 0x0

    const/4 v8, 0x0

    :goto_0
    const/16 v9, 0xe

    if-ge v7, v9, :cond_8

    .line 32
    invoke-virtual {v6}, Ljava/util/Calendar;->clone()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/util/Calendar;

    .line 33
    const/4 v11, 0x5

    invoke-virtual {v10, v11, v7}, Ljava/util/Calendar;->add(II)V

    .line 34
    const/4 v11, 0x7

    invoke-virtual {v10, v11}, Ljava/util/Calendar;->get(I)I

    move-result v11

    invoke-static {v11}, Lcom/hltz/classreminder/ReminderScheduler;->toIso(I)I

    move-result v11

    .line 35
    if-nez v5, :cond_1

    const/4 v12, -0x1

    goto :goto_1

    :cond_1
    invoke-static {v5, v10}, Lcom/hltz/classreminder/ReminderScheduler;->weekOf(Ljava/util/Calendar;Ljava/util/Calendar;)I

    move-result v12

    .line 37
    :goto_1
    const/4 v13, 0x0

    :goto_2
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v14

    if-ge v13, v14, :cond_7

    .line 38
    invoke-interface {v2, v13}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Lcom/hltz/classreminder/Course;

    .line 39
    iget v15, v14, Lcom/hltz/classreminder/Course;->dayOfWeek:I

    if-eq v15, v11, :cond_2

    move-object/from16 v16, v2

    goto :goto_3

    .line 40
    :cond_2
    if-lez v12, :cond_3

    iget-object v15, v14, Lcom/hltz/classreminder/Course;->weeks:Ljava/lang/String;

    invoke-static {v15, v12}, Lcom/hltz/classreminder/ScheduleParser;->weekIncluded(Ljava/lang/String;I)Z

    move-result v15

    if-nez v15, :cond_3

    move-object/from16 v16, v2

    goto :goto_3

    .line 42
    :cond_3
    iget v15, v14, Lcom/hltz/classreminder/Course;->startSection:I

    add-int/lit8 v15, v15, -0x1

    div-int/lit8 v15, v15, 0x2

    invoke-static {v15}, Lcom/hltz/classreminder/ReminderScheduler;->clamp(I)I

    move-result v15

    .line 43
    invoke-virtual {v10}, Ljava/util/Calendar;->clone()Ljava/lang/Object;

    move-result-object v16

    move-object/from16 v9, v16

    check-cast v9, Ljava/util/Calendar;

    .line 44
    sget-object v16, Lcom/hltz/classreminder/ReminderScheduler;->HOURS:[I

    aget v4, v16, v15

    move-object/from16 v16, v2

    const/16 v2, 0xb

    invoke-virtual {v9, v2, v4}, Ljava/util/Calendar;->set(II)V

    .line 45
    sget-object v2, Lcom/hltz/classreminder/ReminderScheduler;->MINS:[I

    aget v2, v2, v15

    const/16 v4, 0xc

    invoke-virtual {v9, v4, v2}, Ljava/util/Calendar;->set(II)V

    .line 46
    const/16 v2, 0xd

    const/4 v4, 0x0

    invoke-virtual {v9, v2, v4}, Ljava/util/Calendar;->set(II)V

    .line 47
    const/16 v2, 0xe

    invoke-virtual {v9, v2, v4}, Ljava/util/Calendar;->set(II)V

    .line 48
    neg-int v4, v1

    const/16 v2, 0xc

    invoke-virtual {v9, v2, v4}, Ljava/util/Calendar;->add(II)V

    .line 49
    invoke-virtual {v9, v6}, Ljava/util/Calendar;->before(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_4

    .line 37
    :goto_3
    move-object/from16 v17, v5

    goto :goto_5

    .line 51
    :cond_4
    new-instance v2, Landroid/content/Intent;

    const-class v4, Lcom/hltz/classreminder/AlarmReceiver;

    invoke-direct {v2, v0, v4}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 52
    const-string v4, "name"

    move-object/from16 v17, v5

    iget-object v5, v14, Lcom/hltz/classreminder/Course;->name:Ljava/lang/String;

    invoke-virtual {v2, v4, v5}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 53
    const-string v4, "room"

    iget-object v5, v14, Lcom/hltz/classreminder/Course;->room:Ljava/lang/String;

    invoke-virtual {v2, v4, v5}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 54
    const-string v4, "teacher"

    iget-object v5, v14, Lcom/hltz/classreminder/Course;->teacher:Ljava/lang/String;

    invoke-virtual {v2, v4, v5}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 55
    const-string v4, "minutes"

    invoke-virtual {v2, v4, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 56
    sget-object v4, Lcom/hltz/classreminder/ReminderScheduler;->HOURS:[I

    aget v4, v4, v15

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    sget-object v5, Lcom/hltz/classreminder/ReminderScheduler;->MINS:[I

    aget v5, v5, v15

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    filled-new-array {v4, v5}, [Ljava/lang/Object;

    move-result-object v4

    const-string v5, "%02d:%02d"

    invoke-static {v5, v4}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    const-string v5, "classTime"

    invoke-virtual {v2, v5, v4}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 58
    mul-int/lit8 v4, v13, 0x64

    add-int/2addr v4, v7

    .line 59
    const/high16 v5, 0xc000000

    invoke-static {v0, v2}, Lcom/hltz/classreminder/AccountPanel;->mark(Landroid/content/Context;Landroid/content/Intent;)V
    invoke-static {v0, v4, v2, v5}, Landroid/app/PendingIntent;->getBroadcast(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v2

    .line 63
    sget v4, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v5, 0x1f

    if-lt v4, v5, :cond_6

    .line 64
    invoke-virtual {v3}, Landroid/app/AlarmManager;->canScheduleExactAlarms()Z

    move-result v4

    if-eqz v4, :cond_5

    .line 65
    invoke-virtual {v9}, Ljava/util/Calendar;->getTimeInMillis()J

    move-result-wide v4

    const/4 v14, 0x0

    invoke-virtual {v3, v14, v4, v5, v2}, Landroid/app/AlarmManager;->setExactAndAllowWhileIdle(IJLandroid/app/PendingIntent;)V

    goto :goto_4

    .line 67
    :cond_5
    const/4 v14, 0x0

    invoke-virtual {v9}, Ljava/util/Calendar;->getTimeInMillis()J

    move-result-wide v4

    invoke-virtual {v3, v14, v4, v5, v2}, Landroid/app/AlarmManager;->setAndAllowWhileIdle(IJLandroid/app/PendingIntent;)V

    goto :goto_4

    .line 70
    :cond_6
    const/4 v14, 0x0

    invoke-virtual {v9}, Ljava/util/Calendar;->getTimeInMillis()J

    move-result-wide v4

    invoke-virtual {v3, v14, v4, v5, v2}, Landroid/app/AlarmManager;->setExact(IJLandroid/app/PendingIntent;)V

    .line 72
    :goto_4
    add-int/lit8 v8, v8, 0x1

    .line 37
    :goto_5
    add-int/lit8 v13, v13, 0x1

    move-object/from16 v2, v16

    move-object/from16 v5, v17

    const/16 v9, 0xe

    goto/16 :goto_2

    .line 31
    :cond_7
    move-object/from16 v16, v2

    move-object/from16 v17, v5

    add-int/lit8 v7, v7, 0x1

    goto/16 :goto_0

    .line 75
    :cond_8
    return v8

    .line 24
    :cond_9
    :goto_6
    const/4 v0, 0x0

    return v0
.end method

.method private static toIso(I)I
    .locals 1

    .line 104
    const/4 v0, 0x1

    if-ne p0, v0, :cond_0

    const/4 p0, 0x7

    goto :goto_0

    :cond_0
    sub-int/2addr p0, v0

    :goto_0
    return p0
.end method

.method static weekOf(Ljava/util/Calendar;Ljava/util/Calendar;)I
    .locals 2

    .line 93
    invoke-virtual {p1}, Ljava/util/Calendar;->clone()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/Calendar;

    .line 94
    const/16 v0, 0xb

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Ljava/util/Calendar;->set(II)V

    .line 95
    const/16 v0, 0xc

    invoke-virtual {p1, v0, v1}, Ljava/util/Calendar;->set(II)V

    .line 96
    const/16 v0, 0xd

    invoke-virtual {p1, v0, v1}, Ljava/util/Calendar;->set(II)V

    .line 97
    const/16 v0, 0xe

    invoke-virtual {p1, v0, v1}, Ljava/util/Calendar;->set(II)V

    .line 98
    invoke-virtual {p1}, Ljava/util/Calendar;->getTimeInMillis()J

    move-result-wide v0

    invoke-virtual {p0}, Ljava/util/Calendar;->getTimeInMillis()J

    move-result-wide p0

    sub-long/2addr v0, p0

    .line 99
    long-to-double p0, v0

    const-wide v0, 0x4194997000000000L    # 8.64E7

    div-double/2addr p0, v0

    invoke-static {p0, p1}, Ljava/lang/Math;->round(D)J

    move-result-wide p0

    long-to-int p0, p0

    .line 100
    const/4 p1, 0x7

    invoke-static {p0, p1}, Ljava/lang/Math;->floorDiv(II)I

    move-result p0

    add-int/lit8 p0, p0, 0x1

    return p0
.end method
