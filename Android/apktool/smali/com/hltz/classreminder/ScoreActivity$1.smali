.class Lcom/hltz/classreminder/ScoreActivity$1;
.super Ljava/lang/Object;
.source "ScoreActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/hltz/classreminder/ScoreActivity;->doQuery()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field private final school:I
.field final synthetic this$0:Lcom/hltz/classreminder/ScoreActivity;

.field final synthetic val$acc:Ljava/lang/String;

.field final synthetic val$pwd:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/hltz/classreminder/ScoreActivity;Ljava/lang/String;Ljava/lang/String;)V
    .locals 1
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

    .line 283
    iput-object p1, p0, Lcom/hltz/classreminder/ScoreActivity$1;->this$0:Lcom/hltz/classreminder/ScoreActivity;

    iput-object p2, p0, Lcom/hltz/classreminder/ScoreActivity$1;->val$acc:Ljava/lang/String;

    iput-object p3, p0, Lcom/hltz/classreminder/ScoreActivity$1;->val$pwd:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    invoke-static {p1}, Lcom/hltz/classreminder/Schools;->school(Landroid/content/Context;)I
    move-result v0
    iput v0, p0, Lcom/hltz/classreminder/ScoreActivity$1;->school:I

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 287
    :try_start_0
    new-instance v0, Lcom/hltz/classreminder/SchoolClient;

    iget v1, p0, Lcom/hltz/classreminder/ScoreActivity$1;->school:I
    invoke-direct {v0, v1}, Lcom/hltz/classreminder/SchoolClient;-><init>(I)V

    .line 288
    iget-object v1, p0, Lcom/hltz/classreminder/ScoreActivity$1;->val$acc:Ljava/lang/String;

    iget-object v2, p0, Lcom/hltz/classreminder/ScoreActivity$1;->val$pwd:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lcom/hltz/classreminder/SchoolClient;->login(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 289
    iget-object v1, p0, Lcom/hltz/classreminder/ScoreActivity$1;->this$0:Lcom/hltz/classreminder/ScoreActivity;

    const-string v2, "\u6b63\u5728\u62c9\u53d6\u6210\u7ee9\u2026"

    invoke-static {v1, v2}, Lcom/hltz/classreminder/ScoreActivity;->access$000(Lcom/hltz/classreminder/ScoreActivity;Ljava/lang/String;)V

    .line 291
    const-string v1, ""

    invoke-virtual {v0, v1}, Lcom/hltz/classreminder/SchoolClient;->fetchScores(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 292
    invoke-static {v0}, Lcom/hltz/classreminder/ScoreParser;->parse(Ljava/lang/String;)Ljava/util/List;

    move-result-object v0

    .line 293
    if-eqz v0, :cond_0

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 295
    :cond_0
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 298
    :cond_1
    nop

    .line 299
    iget-object v1, p0, Lcom/hltz/classreminder/ScoreActivity$1;->this$0:Lcom/hltz/classreminder/ScoreActivity;

    new-instance v2, Lcom/hltz/classreminder/ScoreActivity$1$1;

    invoke-direct {v2, p0, v0}, Lcom/hltz/classreminder/ScoreActivity$1$1;-><init>(Lcom/hltz/classreminder/ScoreActivity$1;Ljava/util/List;)V

    invoke-virtual {v1, v2}, Lcom/hltz/classreminder/ScoreActivity;->runOnUiThread(Ljava/lang/Runnable;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 325
    goto :goto_1

    .line 315
    :catch_0
    move-exception v0

    iget-object v1, p0, Lcom/hltz/classreminder/ScoreActivity$1;->this$0:Lcom/hltz/classreminder/ScoreActivity;

    invoke-static {v1, v0}, Lcom/hltz/classreminder/Schools;->gradeFailure(Landroid/content/ContextWrapper;Ljava/lang/Exception;)V

    .line 316
    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_2

    invoke-virtual {v0}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_2
    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v0

    .line 317
    :goto_0
    iget-object v1, p0, Lcom/hltz/classreminder/ScoreActivity$1;->this$0:Lcom/hltz/classreminder/ScoreActivity;

    new-instance v2, Lcom/hltz/classreminder/ScoreActivity$1$2;

    invoke-direct {v2, p0, v0}, Lcom/hltz/classreminder/ScoreActivity$1$2;-><init>(Lcom/hltz/classreminder/ScoreActivity$1;Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Lcom/hltz/classreminder/ScoreActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 326
    :goto_1
    return-void
.end method
