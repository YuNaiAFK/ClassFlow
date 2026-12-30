.class Lcom/hltz/classreminder/MainActivity$5;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/hltz/classreminder/MainActivity;->updateWeather(Ljava/lang/String;Ljava/util/List;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/hltz/classreminder/MainActivity;

.field final synthetic val$list:Ljava/util/List;

.field final synthetic val$weekBase:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/hltz/classreminder/MainActivity;Ljava/util/List;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010,
            0x1010
        }
        names = {
            null,
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 781
    iput-object p1, p0, Lcom/hltz/classreminder/MainActivity$5;->this$0:Lcom/hltz/classreminder/MainActivity;

    iput-object p2, p0, Lcom/hltz/classreminder/MainActivity$5;->val$list:Ljava/util/List;

    iput-object p3, p0, Lcom/hltz/classreminder/MainActivity$5;->val$weekBase:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 20

    .line 784
    move-object/from16 v1, p0

    const-string v2, "%02d:%02d"

    const-string v3, ""

    .line 785
    nop

    .line 787
    :try_start_0
    new-instance v4, Ljava/util/HashMap;

    invoke-direct {v4}, Ljava/util/HashMap;-><init>()V

    .line 788
    iget-object v0, v1, Lcom/hltz/classreminder/MainActivity$5;->this$0:Lcom/hltz/classreminder/MainActivity;

    invoke-static {v0}, Lcom/hltz/classreminder/MainActivity;->access$500(Lcom/hltz/classreminder/MainActivity;)Lcom/hltz/classreminder/Store;

    move-result-object v0

    invoke-virtual {v0}, Lcom/hltz/classreminder/Store;->qweatherKey()Ljava/lang/String;

    move-result-object v0

    .line 789
    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v5
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_2

    if-nez v5, :cond_0

    .line 791
    :try_start_1
    new-instance v5, Lcom/hltz/classreminder/WeatherClient;

    invoke-direct {v5}, Lcom/hltz/classreminder/WeatherClient;-><init>()V

    invoke-virtual {v5, v0}, Lcom/hltz/classreminder/WeatherClient;->fetchQWeatherHourly(Ljava/lang/String;)Ljava/util/Map;

    move-result-object v4
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    .line 792
    :goto_0
    goto :goto_1

    :catch_0
    move-exception v0

    goto :goto_0

    .line 794
    :cond_0
    :goto_1
    if-eqz v4, :cond_1

    :try_start_2
    invoke-interface {v4}, Ljava/util/Map;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 795
    :cond_1
    new-instance v0, Lcom/hltz/classreminder/WeatherClient;

    invoke-direct {v0}, Lcom/hltz/classreminder/WeatherClient;-><init>()V

    invoke-virtual {v0}, Lcom/hltz/classreminder/WeatherClient;->fetchHourlyProb()Ljava/util/Map;

    move-result-object v4
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_2

    .line 797
    :cond_2
    const-string v0, "\u3001"

    const/4 v5, 0x7

    const/4 v6, 0x1

    if-eqz v4, :cond_e

    :try_start_3
    invoke-interface {v4}, Ljava/util/Map;->isEmpty()Z

    move-result v7

    if-nez v7, :cond_e

    .line 798
    const/16 v7, 0x1e

    const/16 v8, 0x8

    filled-new-array {v8, v7}, [I

    move-result-object v7

    const/16 v8, 0x14

    const/16 v9, 0xa

    filled-new-array {v9, v8}, [I

    move-result-object v8

    const/4 v9, 0x0

    const/16 v10, 0xe

    filled-new-array {v10, v9}, [I

    move-result-object v10

    const/16 v11, 0x32

    const/16 v12, 0xf

    filled-new-array {v12, v11}, [I

    move-result-object v12

    const/16 v13, 0x13

    filled-new-array {v13, v9}, [I

    move-result-object v13

    filled-new-array {v7, v8, v10, v12, v13}, [[I

    move-result-object v7

    .line 799
    new-instance v8, Ljava/util/ArrayList;

    invoke-direct {v8}, Ljava/util/ArrayList;-><init>()V

    .line 800
    iget-object v10, v1, Lcom/hltz/classreminder/MainActivity$5;->val$list:Ljava/util/List;

    invoke-interface {v10}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v10

    :goto_2
    invoke-interface {v10}, Ljava/util/Iterator;->hasNext()Z

    move-result v12

    if-eqz v12, :cond_a

    invoke-interface {v10}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Lcom/hltz/classreminder/Course;

    .line 801
    iget v13, v12, Lcom/hltz/classreminder/Course;->dayOfWeek:I

    if-lt v13, v6, :cond_9

    iget v13, v12, Lcom/hltz/classreminder/Course;->dayOfWeek:I

    if-le v13, v5, :cond_3

    goto :goto_2

    .line 802
    :cond_3
    iget v13, v12, Lcom/hltz/classreminder/Course;->startSection:I

    sub-int/2addr v13, v6

    div-int/lit8 v13, v13, 0x2

    invoke-static {v9, v13}, Ljava/lang/Math;->max(II)I

    move-result v13

    const/4 v14, 0x4

    invoke-static {v14, v13}, Ljava/lang/Math;->min(II)I

    move-result v13

    .line 803
    aget-object v14, v7, v13

    aget v14, v14, v9

    .line 804
    aget-object v13, v7, v13

    aget v13, v13, v6

    .line 805
    iget-object v15, v1, Lcom/hltz/classreminder/MainActivity$5;->val$weekBase:Ljava/lang/String;

    iget v9, v12, Lcom/hltz/classreminder/Course;->dayOfWeek:I

    sub-int/2addr v9, v6

    invoke-static {v15, v9}, Lcom/hltz/classreminder/MainActivity;->access$600(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v9

    .line 806
    invoke-virtual {v9}, Ljava/lang/String;->isEmpty()Z

    move-result v15
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_2

    if-eqz v15, :cond_4

    const/4 v9, 0x0

    goto :goto_2

    .line 808
    :cond_4
    mul-int/lit8 v15, v14, 0x3c

    add-int/2addr v15, v13

    .line 809
    add-int/lit8 v5, v15, 0x5a

    .line 810
    nop

    .line 811
    nop

    :goto_3
    const-string v6, " "

    if-ge v15, v5, :cond_7

    .line 812
    :try_start_4
    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v11, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_2

    move-object/from16 v16, v3

    :try_start_5
    sget-object v3, Ljava/util/Locale;->CHINA:Ljava/util/Locale;

    move-object/from16 v17, v7

    const-string v7, "%02d"

    div-int/lit8 v18, v15, 0x3c

    invoke-static/range {v18 .. v18}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v18

    move-object/from16 v19, v9

    filled-new-array/range {v18 .. v18}, [Ljava/lang/Object;

    move-result-object v9

    invoke-static {v3, v7, v9}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v11, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 813
    invoke-interface {v4, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    .line 814
    if-eqz v3, :cond_5

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    const/16 v7, 0x32

    if-lt v3, v7, :cond_6

    const/4 v3, 0x1

    goto :goto_4

    :cond_5
    const/16 v7, 0x32

    .line 811
    :cond_6
    add-int/lit8 v15, v15, 0x3c

    move v11, v7

    move-object/from16 v3, v16

    move-object/from16 v7, v17

    move-object/from16 v9, v19

    const/4 v6, 0x1

    goto :goto_3

    :cond_7
    move-object/from16 v16, v3

    move-object/from16 v17, v7

    move v7, v11

    const/4 v3, 0x0

    .line 816
    :goto_4
    if-eqz v3, :cond_8

    .line 817
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Lcom/hltz/classreminder/MainActivity;->access$700()[Ljava/lang/String;

    move-result-object v9

    iget v11, v12, Lcom/hltz/classreminder/Course;->dayOfWeek:I

    const/4 v12, 0x1

    sub-int/2addr v11, v12

    aget-object v9, v9, v11

    invoke-virtual {v3, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    sget-object v6, Ljava/util/Locale;->CHINA:Ljava/util/Locale;

    .line 818
    invoke-static {v14}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    invoke-static {v13}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    filled-new-array {v9, v11}, [Ljava/lang/Object;

    move-result-object v9

    invoke-static {v6, v2, v9}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v6, "-"

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    sget-object v6, Ljava/util/Locale;->CHINA:Ljava/util/Locale;

    div-int/lit8 v9, v5, 0x3c

    .line 819
    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    rem-int/lit8 v5, v5, 0x3c

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    filled-new-array {v9, v5}, [Ljava/lang/Object;

    move-result-object v5

    invoke-static {v6, v2, v5}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 820
    invoke-interface {v8, v3}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_8

    invoke-interface {v8, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 822
    :cond_8
    move v11, v7

    move-object/from16 v3, v16

    move-object/from16 v7, v17

    const/4 v5, 0x7

    const/4 v6, 0x1

    const/4 v9, 0x0

    goto/16 :goto_2

    .line 801
    :cond_9
    move-object/from16 v16, v3

    move-object/from16 v17, v7

    move v7, v11

    move-object/from16 v7, v17

    const/4 v5, 0x7

    const/4 v6, 0x1

    const/4 v9, 0x0

    goto/16 :goto_2

    .line 823
    :cond_a
    move-object/from16 v16, v3

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    .line 824
    invoke-interface {v8}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_5
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_c

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    .line 825
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->length()I

    move-result v5

    if-lez v5, :cond_b

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 826
    :cond_b
    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 827
    goto :goto_5

    .line 828
    :cond_c
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->length()I

    move-result v0

    if-nez v0, :cond_d

    move-object/from16 v0, v16

    goto :goto_6

    :cond_d
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\ud83c\udf27 \u4e0a\u8bfe\u65f6\u6bb5\u53ef\u80fd\u4e0b\u96e8\uff1a"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "\uff0c\u8bb0\u5f97\u5e26\u4f1e"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 829
    :goto_6
    goto/16 :goto_b

    .line 797
    :cond_e
    move-object/from16 v16, v3

    .line 830
    new-instance v2, Lcom/hltz/classreminder/WeatherClient;

    invoke-direct {v2}, Lcom/hltz/classreminder/WeatherClient;-><init>()V

    invoke-virtual {v2}, Lcom/hltz/classreminder/WeatherClient;->fetchDailyWeather()Ljava/util/Map;

    move-result-object v2

    .line 831
    new-instance v3, Ljava/text/SimpleDateFormat;

    const-string v4, "yyyy-MM-dd"

    sget-object v5, Ljava/util/Locale;->CHINA:Ljava/util/Locale;

    invoke-direct {v3, v4, v5}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    new-instance v4, Ljava/util/Date;

    invoke-direct {v4}, Ljava/util/Date;-><init>()V

    invoke-virtual {v3, v4}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v3

    .line 832
    const/4 v4, 0x1

    invoke-static {v3, v4}, Lcom/hltz/classreminder/MainActivity;->access$600(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v5

    .line 833
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    .line 834
    iget-object v6, v1, Lcom/hltz/classreminder/MainActivity$5;->val$list:Ljava/util/List;

    invoke-interface {v6}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :goto_7
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_16

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/hltz/classreminder/Course;

    .line 835
    iget v8, v7, Lcom/hltz/classreminder/Course;->dayOfWeek:I

    const/4 v9, 0x1

    if-lt v8, v9, :cond_15

    iget v8, v7, Lcom/hltz/classreminder/Course;->dayOfWeek:I

    const/4 v9, 0x7

    if-le v8, v9, :cond_f

    goto :goto_7

    .line 836
    :cond_f
    iget-object v8, v1, Lcom/hltz/classreminder/MainActivity$5;->val$weekBase:Ljava/lang/String;

    iget v10, v7, Lcom/hltz/classreminder/Course;->dayOfWeek:I

    const/4 v11, 0x1

    sub-int/2addr v10, v11

    invoke-static {v8, v10}, Lcom/hltz/classreminder/MainActivity;->access$600(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v8

    .line 837
    invoke-virtual {v8}, Ljava/lang/String;->isEmpty()Z

    move-result v10

    if-eqz v10, :cond_10

    goto :goto_7

    .line 838
    :cond_10
    invoke-interface {v2, v8}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/lang/String;

    .line 839
    if-eqz v10, :cond_13

    const-string v11, "\u96e8"

    invoke-virtual {v10, v11}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v11

    if-eqz v11, :cond_13

    .line 841
    invoke-virtual {v8, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_11

    const-string v7, "\u4eca\u5929"

    const/4 v11, 0x1

    goto :goto_8

    .line 842
    :cond_11
    invoke-virtual {v8, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_12

    const-string v7, "\u660e\u5929"

    const/4 v11, 0x1

    goto :goto_8

    .line 843
    :cond_12
    invoke-static {}, Lcom/hltz/classreminder/MainActivity;->access$700()[Ljava/lang/String;

    move-result-object v8

    iget v7, v7, Lcom/hltz/classreminder/Course;->dayOfWeek:I

    const/4 v11, 0x1

    sub-int/2addr v7, v11

    aget-object v7, v8, v7

    .line 844
    :goto_8
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v8, "\u6709\u96e8("

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v8, ")"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    .line 845
    invoke-interface {v4, v7}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_14

    invoke-interface {v4, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_9

    .line 839
    :cond_13
    const/4 v11, 0x1

    .line 847
    :cond_14
    :goto_9
    goto :goto_7

    .line 835
    :cond_15
    move v11, v9

    const/4 v9, 0x7

    goto/16 :goto_7

    .line 848
    :cond_16
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    .line 849
    invoke-interface {v4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_a
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_18

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    .line 850
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->length()I

    move-result v5

    if-lez v5, :cond_17

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 851
    :cond_17
    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 852
    goto :goto_a

    .line 853
    :cond_18
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->length()I

    move-result v0

    if-nez v0, :cond_19

    move-object/from16 v0, v16

    goto :goto_b

    :cond_19
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\ud83c\udf27 "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "\uff0c\u4e0a\u8bfe\u8bb0\u5f97\u5e26\u4f1e"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_1

    .line 857
    :goto_b
    move-object v3, v0

    move-object/from16 v0, v16

    goto :goto_d

    .line 855
    :catch_1
    move-exception v0

    goto :goto_c

    :catch_2
    move-exception v0

    move-object/from16 v16, v3

    .line 856
    :goto_c
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u5929\u6c14\u83b7\u53d6\u5931\u8d25\uff08"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "\uff09"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    move-object/from16 v3, v16

    .line 858
    :goto_d
    nop

    .line 859
    nop

    .line 860
    iget-object v2, v1, Lcom/hltz/classreminder/MainActivity$5;->this$0:Lcom/hltz/classreminder/MainActivity;

    new-instance v4, Lcom/hltz/classreminder/MainActivity$5$1;

    invoke-direct {v4, v1, v0, v3}, Lcom/hltz/classreminder/MainActivity$5$1;-><init>(Lcom/hltz/classreminder/MainActivity$5;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v2, v4}, Lcom/hltz/classreminder/MainActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 872
    return-void
.end method
