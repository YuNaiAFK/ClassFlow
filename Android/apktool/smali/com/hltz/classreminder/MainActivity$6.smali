.class Lcom/hltz/classreminder/MainActivity$6;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/hltz/classreminder/MainActivity;->doSync()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field private final school:I
.field final synthetic this$0:Lcom/hltz/classreminder/MainActivity;

.field final synthetic val$acc:Ljava/lang/String;

.field final synthetic val$advance:I

.field final synthetic val$pwd:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/hltz/classreminder/MainActivity;Ljava/lang/String;Ljava/lang/String;I)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010,
            0x1010,
            0x1010
        }
        names = {
            null,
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

    .line 1063
    iput-object p1, p0, Lcom/hltz/classreminder/MainActivity$6;->this$0:Lcom/hltz/classreminder/MainActivity;

    iput-object p2, p0, Lcom/hltz/classreminder/MainActivity$6;->val$acc:Ljava/lang/String;

    iput-object p3, p0, Lcom/hltz/classreminder/MainActivity$6;->val$pwd:Ljava/lang/String;

    iput p4, p0, Lcom/hltz/classreminder/MainActivity$6;->val$advance:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    invoke-static {p1}, Lcom/hltz/classreminder/Schools;->school(Landroid/content/Context;)I
    move-result v0
    iput v0, p0, Lcom/hltz/classreminder/MainActivity$6;->school:I
    invoke-static {p0}, Lcom/hltz/classreminder/AccountPanel;->begin(Ljava/lang/Object;)V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 14

    .line 1067
    :try_start_0
    new-instance v0, Lcom/hltz/classreminder/SchoolClient;

    iget v1, p0, Lcom/hltz/classreminder/MainActivity$6;->school:I
    invoke-direct {v0, v1}, Lcom/hltz/classreminder/SchoolClient;-><init>(I)V

    .line 1068
    iget-object v1, p0, Lcom/hltz/classreminder/MainActivity$6;->val$acc:Ljava/lang/String;

    iget-object v2, p0, Lcom/hltz/classreminder/MainActivity$6;->val$pwd:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lcom/hltz/classreminder/SchoolClient;->login(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 1069
    iget-object v1, p0, Lcom/hltz/classreminder/MainActivity$6;->this$0:Lcom/hltz/classreminder/MainActivity;

    const-string v2, "\u6b63\u5728\u8bfb\u53d6\u5b66\u671f\u4fe1\u606f\u2026"

    invoke-static {v1, v2}, Lcom/hltz/classreminder/MainActivity;->access$900(Lcom/hltz/classreminder/MainActivity;Ljava/lang/String;)V

    .line 1071
    invoke-virtual {v0}, Lcom/hltz/classreminder/SchoolClient;->fetchMainNew()Ljava/lang/String;

    move-result-object v1

    .line 1072
    invoke-static {v1}, Lcom/hltz/classreminder/ScheduleParser;->extractSjms(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 1073
    invoke-static {v1}, Lcom/hltz/classreminder/ScheduleParser;->extractXnxq(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    .line 1074
    invoke-static {v1}, Lcom/hltz/classreminder/ScheduleParser;->extractFirstWeekDate(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    .line 1075
    invoke-static {v1}, Lcom/hltz/classreminder/ScheduleParser;->extractWeeks(Ljava/lang/String;)Ljava/util/List;

    move-result-object v9

    .line 1076
    invoke-virtual {v6}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_5

    invoke-virtual {v7}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_5

    iget-object v1, p0, Lcom/hltz/classreminder/MainActivity$6;->this$0:Lcom/hltz/classreminder/MainActivity;
    iget-object v2, p0, Lcom/hltz/classreminder/MainActivity$6;->val$acc:Ljava/lang/String;
    iget-object v3, p0, Lcom/hltz/classreminder/MainActivity$6;->val$pwd:Ljava/lang/String;
    invoke-static {v1, p0, v2, v3}, Lcom/hltz/classreminder/AccountPanel;->authenticated(Lcom/hltz/classreminder/MainActivity;Ljava/lang/Object;Ljava/lang/String;Ljava/lang/String;)V
    .line 1080
    iget-object v1, p0, Lcom/hltz/classreminder/MainActivity$6;->this$0:Lcom/hltz/classreminder/MainActivity;

    const-string v2, "\u6b63\u5728\u62c9\u53d6\u5168\u90e8\u8bfe\u8868\u2026"

    invoke-static {v1, v2}, Lcom/hltz/classreminder/MainActivity;->access$900(Lcom/hltz/classreminder/MainActivity;Ljava/lang/String;)V

    .line 1081
    const-string v1, "all"

    invoke-virtual {v0, v6, v7, v1}, Lcom/hltz/classreminder/SchoolClient;->fetchKbHtml(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 1082
    invoke-static {v1}, Lcom/hltz/classreminder/ScheduleParser;->parseKbHtml(Ljava/lang/String;)Lcom/hltz/classreminder/ScheduleParser$KbResult;

    move-result-object v5

    .line 1083
    new-instance v4, Ljava/util/ArrayList;

    iget-object v1, v5, Lcom/hltz/classreminder/ScheduleParser$KbResult;->courses:Ljava/util/List;

    invoke-direct {v4, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 1086
    new-instance v1, Ljava/util/HashSet;

    invoke-direct {v1}, Ljava/util/HashSet;-><init>()V

    .line 1087
    invoke-interface {v4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_0

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/hltz/classreminder/Course;

    invoke-static {v3}, Lcom/hltz/classreminder/MainActivity;->access$1000(Lcom/hltz/classreminder/Course;)Ljava/lang/String;

    move-result-object v3

    invoke-interface {v1, v3}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 1088
    :cond_0
    invoke-virtual {v0}, Lcom/hltz/classreminder/SchoolClient;->browserSync()Z
    move-result v2
    if-nez v2, :cond_3

    const/4 v2, 0x0

    :goto_1
    invoke-interface {v9}, Ljava/util/List;->size()I

    move-result v3

    if-ge v2, v3, :cond_3

    .line 1089
    invoke-interface {v9, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/hltz/classreminder/WeekInfo;

    .line 1090
    add-int/lit8 v2, v2, 0x1

    .line 1091
    invoke-interface {v9}, Ljava/util/List;->size()I

    move-result v10

    .line 1092
    iget-object v11, p0, Lcom/hltz/classreminder/MainActivity$6;->this$0:Lcom/hltz/classreminder/MainActivity;

    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    const-string v13, "\u6b63\u5728\u68c0\u67e5\u7b2c "

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v12

    const-string v13, "/"

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v10

    const-string v12, " \u5468\u2026"

    invoke-virtual {v10, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-static {v11, v10}, Lcom/hltz/classreminder/MainActivity;->access$900(Lcom/hltz/classreminder/MainActivity;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1

    .line 1094
    :try_start_1
    iget-object v3, v3, Lcom/hltz/classreminder/WeekInfo;->date:Ljava/lang/String;

    invoke-virtual {v0, v6, v7, v3}, Lcom/hltz/classreminder/SchoolClient;->fetchKbHtml(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 1095
    invoke-static {v3}, Lcom/hltz/classreminder/ScheduleParser;->parseKbHtml(Ljava/lang/String;)Lcom/hltz/classreminder/ScheduleParser$KbResult;

    move-result-object v3

    .line 1096
    iget-object v3, v3, Lcom/hltz/classreminder/ScheduleParser$KbResult;->courses:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_2
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v10

    if-eqz v10, :cond_2

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Lcom/hltz/classreminder/Course;

    .line 1097
    invoke-static {v10}, Lcom/hltz/classreminder/MainActivity;->access$1000(Lcom/hltz/classreminder/Course;)Ljava/lang/String;

    move-result-object v11

    invoke-interface {v1, v11}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_1

    .line 1098
    invoke-interface {v4, v10}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    .line 1100
    :cond_1
    goto :goto_2

    .line 1101
    :catch_0
    move-exception v0
    goto :report_failure

    :cond_2
    nop

    .line 1088
    goto :goto_1

    .line 1104
    :cond_3
    :try_start_2
    iget-object v1, p0, Lcom/hltz/classreminder/MainActivity$6;->this$0:Lcom/hltz/classreminder/MainActivity;
    iget-object v2, p0, Lcom/hltz/classreminder/MainActivity$6;->val$acc:Ljava/lang/String;
    invoke-virtual {v0, v1, p0, v2}, Lcom/hltz/classreminder/SchoolClient;->syncHualiGrades(Lcom/hltz/classreminder/MainActivity;Ljava/lang/Object;Ljava/lang/String;)V

    invoke-interface {v4}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_4

    .line 1108
    iget-object v0, p0, Lcom/hltz/classreminder/MainActivity$6;->this$0:Lcom/hltz/classreminder/MainActivity;

    new-instance v1, Lcom/hltz/classreminder/MainActivity$6$1;

    move-object v2, v1

    move-object v3, p0

    invoke-direct/range {v2 .. v9}, Lcom/hltz/classreminder/MainActivity$6$1;-><init>(Lcom/hltz/classreminder/MainActivity$6;Ljava/util/List;Lcom/hltz/classreminder/ScheduleParser$KbResult;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;)V

    invoke-virtual {v0, v1}, Lcom/hltz/classreminder/MainActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 1155
    goto :goto_4

    .line 1105
    :cond_4
    new-instance v0, Ljava/io/IOException;

    const-string v1, "\u8bfe\u8868\u89e3\u6790\u7ed3\u679c\u4e3a\u7a7a"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 1077
    :cond_5
    new-instance v0, Ljava/io/IOException;

    const-string v1, "\u672a\u80fd\u8bfb\u53d6\u5b66\u671f\u4fe1\u606f\uff08\u9875\u9762\u7ed3\u6784\u53ef\u80fd\u5df2\u53d8\u5316\uff09"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_1

    .line 1146
    :catch_1
    move-exception v0
    :report_failure

    iget-object v1, p0, Lcom/hltz/classreminder/MainActivity$6;->this$0:Lcom/hltz/classreminder/MainActivity;

    invoke-static {v1, v0}, Lcom/hltz/classreminder/Schools;->syncFailure(Landroid/app/Activity;Ljava/lang/Exception;)V

    .line 1147
    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_6

    invoke-virtual {v0}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_3

    :cond_6
    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v0

    .line 1148
    :goto_3
    iget-object v1, p0, Lcom/hltz/classreminder/MainActivity$6;->this$0:Lcom/hltz/classreminder/MainActivity;

    new-instance v2, Lcom/hltz/classreminder/MainActivity$6$2;

    invoke-direct {v2, p0, v0}, Lcom/hltz/classreminder/MainActivity$6$2;-><init>(Lcom/hltz/classreminder/MainActivity$6;Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Lcom/hltz/classreminder/MainActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 1156
    :goto_4
    return-void
.end method
