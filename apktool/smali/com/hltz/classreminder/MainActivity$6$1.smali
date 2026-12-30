.class Lcom/hltz/classreminder/MainActivity$6$1;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/hltz/classreminder/MainActivity$6;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/hltz/classreminder/MainActivity$6;

.field final synthetic val$kbResult:Lcom/hltz/classreminder/ScheduleParser$KbResult;

.field final synthetic val$result:Ljava/util/List;

.field final synthetic val$sjms:Ljava/lang/String;

.field final synthetic val$start:Ljava/lang/String;

.field final synthetic val$weekList:Ljava/util/List;

.field final synthetic val$xnxq:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/hltz/classreminder/MainActivity$6;Ljava/util/List;Lcom/hltz/classreminder/ScheduleParser$KbResult;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010,
            0x1010,
            0x1010,
            0x1010,
            0x1010,
            0x1010
        }
        names = {
            null,
            null,
            null,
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

    .line 1108
    iput-object p1, p0, Lcom/hltz/classreminder/MainActivity$6$1;->this$1:Lcom/hltz/classreminder/MainActivity$6;

    iput-object p2, p0, Lcom/hltz/classreminder/MainActivity$6$1;->val$result:Ljava/util/List;

    iput-object p3, p0, Lcom/hltz/classreminder/MainActivity$6$1;->val$kbResult:Lcom/hltz/classreminder/ScheduleParser$KbResult;

    iput-object p4, p0, Lcom/hltz/classreminder/MainActivity$6$1;->val$sjms:Ljava/lang/String;

    iput-object p5, p0, Lcom/hltz/classreminder/MainActivity$6$1;->val$xnxq:Ljava/lang/String;

    iput-object p6, p0, Lcom/hltz/classreminder/MainActivity$6$1;->val$start:Ljava/lang/String;

    iput-object p7, p0, Lcom/hltz/classreminder/MainActivity$6$1;->val$weekList:Ljava/util/List;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    iget-object v0, p0, Lcom/hltz/classreminder/MainActivity$6$1;->this$1:Lcom/hltz/classreminder/MainActivity$6;
    invoke-static {v0}, Lcom/hltz/classreminder/AccountPanel;->current(Ljava/lang/Object;)Z
    move-result v0
    if-nez v0, :active_login
    return-void
    :active_login
    .line 1111
    iget-object v0, p0, Lcom/hltz/classreminder/MainActivity$6$1;->this$1:Lcom/hltz/classreminder/MainActivity$6;

    iget-object v0, v0, Lcom/hltz/classreminder/MainActivity$6;->this$0:Lcom/hltz/classreminder/MainActivity;

    invoke-static {v0}, Lcom/hltz/classreminder/MainActivity;->access$1100(Lcom/hltz/classreminder/MainActivity;)Landroid/widget/Button;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setEnabled(Z)V

    .line 1112
    iget-object v0, p0, Lcom/hltz/classreminder/MainActivity$6$1;->this$1:Lcom/hltz/classreminder/MainActivity$6;

    iget-object v0, v0, Lcom/hltz/classreminder/MainActivity$6;->this$0:Lcom/hltz/classreminder/MainActivity;

    invoke-static {v0}, Lcom/hltz/classreminder/MainActivity;->access$500(Lcom/hltz/classreminder/MainActivity;)Lcom/hltz/classreminder/Store;

    move-result-object v0

    iget-object v1, p0, Lcom/hltz/classreminder/MainActivity$6$1;->val$result:Ljava/util/List;

    invoke-virtual {v0, v1}, Lcom/hltz/classreminder/Store;->saveCourses(Ljava/util/List;)V

    .line 1113
    iget-object v0, p0, Lcom/hltz/classreminder/MainActivity$6$1;->this$1:Lcom/hltz/classreminder/MainActivity$6;

    iget-object v0, v0, Lcom/hltz/classreminder/MainActivity$6;->this$0:Lcom/hltz/classreminder/MainActivity;

    invoke-static {v0}, Lcom/hltz/classreminder/MainActivity;->access$500(Lcom/hltz/classreminder/MainActivity;)Lcom/hltz/classreminder/Store;

    move-result-object v0

    iget-object v1, p0, Lcom/hltz/classreminder/MainActivity$6$1;->val$kbResult:Lcom/hltz/classreminder/ScheduleParser$KbResult;

    iget-object v1, v1, Lcom/hltz/classreminder/ScheduleParser$KbResult;->rows:Ljava/util/List;

    iget-object v2, p0, Lcom/hltz/classreminder/MainActivity$6$1;->val$kbResult:Lcom/hltz/classreminder/ScheduleParser$KbResult;

    iget-object v2, v2, Lcom/hltz/classreminder/ScheduleParser$KbResult;->remark:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lcom/hltz/classreminder/Store;->saveKbMeta(Ljava/util/List;Ljava/lang/String;)V

    .line 1114
    iget-object v0, p0, Lcom/hltz/classreminder/MainActivity$6$1;->this$1:Lcom/hltz/classreminder/MainActivity$6;

    iget-object v0, v0, Lcom/hltz/classreminder/MainActivity$6;->this$0:Lcom/hltz/classreminder/MainActivity;

    invoke-static {v0}, Lcom/hltz/classreminder/MainActivity;->access$500(Lcom/hltz/classreminder/MainActivity;)Lcom/hltz/classreminder/Store;

    move-result-object v0

    iget-object v1, p0, Lcom/hltz/classreminder/MainActivity$6$1;->val$sjms:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/hltz/classreminder/Store;->setSjms(Ljava/lang/String;)V

    .line 1115
    iget-object v0, p0, Lcom/hltz/classreminder/MainActivity$6$1;->this$1:Lcom/hltz/classreminder/MainActivity$6;

    iget-object v0, v0, Lcom/hltz/classreminder/MainActivity$6;->this$0:Lcom/hltz/classreminder/MainActivity;

    invoke-static {v0}, Lcom/hltz/classreminder/MainActivity;->access$500(Lcom/hltz/classreminder/MainActivity;)Lcom/hltz/classreminder/Store;

    move-result-object v0

    iget-object v1, p0, Lcom/hltz/classreminder/MainActivity$6$1;->val$xnxq:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/hltz/classreminder/Store;->setXnxq(Ljava/lang/String;)V

    .line 1116
    iget-object v0, p0, Lcom/hltz/classreminder/MainActivity$6$1;->this$1:Lcom/hltz/classreminder/MainActivity$6;

    iget-object v0, v0, Lcom/hltz/classreminder/MainActivity$6;->this$0:Lcom/hltz/classreminder/MainActivity;

    invoke-static {v0}, Lcom/hltz/classreminder/MainActivity;->access$500(Lcom/hltz/classreminder/MainActivity;)Lcom/hltz/classreminder/Store;

    move-result-object v0

    iget-object v1, p0, Lcom/hltz/classreminder/MainActivity$6$1;->val$start:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/hltz/classreminder/Store;->setSemesterStart(Ljava/lang/String;)V

    .line 1117
    iget-object v0, p0, Lcom/hltz/classreminder/MainActivity$6$1;->this$1:Lcom/hltz/classreminder/MainActivity$6;

    iget-object v0, v0, Lcom/hltz/classreminder/MainActivity$6;->this$0:Lcom/hltz/classreminder/MainActivity;

    invoke-static {v0}, Lcom/hltz/classreminder/MainActivity;->access$500(Lcom/hltz/classreminder/MainActivity;)Lcom/hltz/classreminder/Store;

    move-result-object v0

    iget-object v1, p0, Lcom/hltz/classreminder/MainActivity$6$1;->val$weekList:Ljava/util/List;

    invoke-virtual {v0, v1}, Lcom/hltz/classreminder/Store;->saveWeeks(Ljava/util/List;)V

    .line 1118
    iget-object v0, p0, Lcom/hltz/classreminder/MainActivity$6$1;->this$1:Lcom/hltz/classreminder/MainActivity$6;

    iget-object v0, v0, Lcom/hltz/classreminder/MainActivity$6;->this$0:Lcom/hltz/classreminder/MainActivity;

    iget-object v1, p0, Lcom/hltz/classreminder/MainActivity$6$1;->val$weekList:Ljava/util/List;

    invoke-static {v0, v1}, Lcom/hltz/classreminder/MainActivity;->access$302(Lcom/hltz/classreminder/MainActivity;Ljava/util/List;)Ljava/util/List;

    .line 1119
    iget-object v0, p0, Lcom/hltz/classreminder/MainActivity$6$1;->this$1:Lcom/hltz/classreminder/MainActivity$6;

    iget-object v0, v0, Lcom/hltz/classreminder/MainActivity$6;->this$0:Lcom/hltz/classreminder/MainActivity;

    const/4 v1, -0x2

    invoke-static {v0, v1}, Lcom/hltz/classreminder/MainActivity;->access$102(Lcom/hltz/classreminder/MainActivity;I)I

    .line 1120
    iget-object v0, p0, Lcom/hltz/classreminder/MainActivity$6$1;->this$1:Lcom/hltz/classreminder/MainActivity$6;

    iget-object v0, v0, Lcom/hltz/classreminder/MainActivity$6;->this$0:Lcom/hltz/classreminder/MainActivity;

    invoke-static {v0}, Lcom/hltz/classreminder/MainActivity;->access$1200(Lcom/hltz/classreminder/MainActivity;)V

    .line 1121
    iget-object v0, p0, Lcom/hltz/classreminder/MainActivity$6$1;->this$1:Lcom/hltz/classreminder/MainActivity$6;

    iget-object v0, v0, Lcom/hltz/classreminder/MainActivity$6;->this$0:Lcom/hltz/classreminder/MainActivity;

    invoke-static {v0}, Lcom/hltz/classreminder/ReminderScheduler;->scheduleAll(Landroid/content/Context;)I

    move-result v0

    .line 1122
    new-instance v1, Ljava/lang/Thread;

    new-instance v2, Lcom/hltz/classreminder/MainActivity$6$1$1;

    invoke-direct {v2, p0}, Lcom/hltz/classreminder/MainActivity$6$1$1;-><init>(Lcom/hltz/classreminder/MainActivity$6$1;)V

    invoke-direct {v1, v2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 1130
    invoke-virtual {v1}, Ljava/lang/Thread;->start()V

    .line 1131
    new-instance v1, Ljava/text/SimpleDateFormat;

    const-string v2, "MM-dd HH:mm"

    sget-object v3, Ljava/util/Locale;->CHINA:Ljava/util/Locale;

    invoke-direct {v1, v2, v3}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    new-instance v2, Ljava/util/Date;

    invoke-direct {v2}, Ljava/util/Date;-><init>()V

    invoke-virtual {v1, v2}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v1

    .line 1132
    iget-object v2, p0, Lcom/hltz/classreminder/MainActivity$6$1;->this$1:Lcom/hltz/classreminder/MainActivity$6;

    iget-object v2, v2, Lcom/hltz/classreminder/MainActivity$6;->this$0:Lcom/hltz/classreminder/MainActivity;

    invoke-static {v2}, Lcom/hltz/classreminder/MainActivity;->access$500(Lcom/hltz/classreminder/MainActivity;)Lcom/hltz/classreminder/Store;

    move-result-object v2

    invoke-virtual {v2, v1}, Lcom/hltz/classreminder/Store;->setLastSync(Ljava/lang/String;)V

    .line 1133
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 1134
    const-string v2, "\u540c\u6b65\u6210\u529f\uff1a"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v3, p0, Lcom/hltz/classreminder/MainActivity$6$1;->val$result:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " \u4e2a\u4e0a\u8bfe\u65f6\u6bb5\uff0c\u5df2\u6392 "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    .line 1135
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " \u4e2a\u63d0\u9192\u3002"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1136
    iget-object v0, p0, Lcom/hltz/classreminder/MainActivity$6$1;->val$start:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    .line 1137
    const-string v0, "\n\u5b66\u671f\uff1a"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v2, p0, Lcom/hltz/classreminder/MainActivity$6$1;->val$xnxq:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "\uff0c\u7b2c 1 \u5468\u4ece "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v2, p0, Lcom/hltz/classreminder/MainActivity$6$1;->val$start:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " \u5f00\u59cb"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1139
    :cond_0
    const-string v0, "\n\u63d0\u524d "

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v2, p0, Lcom/hltz/classreminder/MainActivity$6$1;->this$1:Lcom/hltz/classreminder/MainActivity$6;

    iget v2, v2, Lcom/hltz/classreminder/MainActivity$6;->val$advance:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " \u5206\u949f\u63d0\u9192\u3002"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1140
    iget-object v0, p0, Lcom/hltz/classreminder/MainActivity$6$1;->this$1:Lcom/hltz/classreminder/MainActivity$6;

    iget-object v0, v0, Lcom/hltz/classreminder/MainActivity$6;->this$0:Lcom/hltz/classreminder/MainActivity;

    invoke-static {v0}, Lcom/hltz/classreminder/MainActivity;->access$1300(Lcom/hltz/classreminder/MainActivity;)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1141
    iget-object v0, p0, Lcom/hltz/classreminder/MainActivity$6$1;->this$1:Lcom/hltz/classreminder/MainActivity$6;

    iget-object v0, v0, Lcom/hltz/classreminder/MainActivity$6;->this$0:Lcom/hltz/classreminder/MainActivity;

    invoke-static {v0}, Lcom/hltz/classreminder/MainActivity;->access$400(Lcom/hltz/classreminder/MainActivity;)V

    .line 1143
    iget-object v0, p0, Lcom/hltz/classreminder/MainActivity$6$1;->this$1:Lcom/hltz/classreminder/MainActivity$6;

    iget-object v0, v0, Lcom/hltz/classreminder/MainActivity$6;->this$0:Lcom/hltz/classreminder/MainActivity;

    invoke-static {v0}, Lcom/hltz/classreminder/MainActivity;->access$1400(Lcom/hltz/classreminder/MainActivity;)Landroid/widget/LinearLayout;

    move-result-object v0

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 1144
    return-void
.end method
