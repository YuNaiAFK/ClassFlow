.class Lcom/hltz/classreminder/ScoreActivity$1$1;
.super Ljava/lang/Object;
.source "ScoreActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/hltz/classreminder/ScoreActivity$1;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/hltz/classreminder/ScoreActivity$1;

.field final synthetic val$result:Ljava/util/List;


# direct methods
.method constructor <init>(Lcom/hltz/classreminder/ScoreActivity$1;Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010
        }
        names = {
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 299
    iput-object p1, p0, Lcom/hltz/classreminder/ScoreActivity$1$1;->this$1:Lcom/hltz/classreminder/ScoreActivity$1;

    iput-object p2, p0, Lcom/hltz/classreminder/ScoreActivity$1$1;->val$result:Ljava/util/List;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 302
    iget-object v0, p0, Lcom/hltz/classreminder/ScoreActivity$1$1;->this$1:Lcom/hltz/classreminder/ScoreActivity$1;

    iget-object v0, v0, Lcom/hltz/classreminder/ScoreActivity$1;->this$0:Lcom/hltz/classreminder/ScoreActivity;

    invoke-static {v0}, Lcom/hltz/classreminder/ScoreActivity;->access$100(Lcom/hltz/classreminder/ScoreActivity;)Landroid/widget/Button;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setEnabled(Z)V

    .line 303
    iget-object v0, p0, Lcom/hltz/classreminder/ScoreActivity$1$1;->this$1:Lcom/hltz/classreminder/ScoreActivity$1;

    iget-object v0, v0, Lcom/hltz/classreminder/ScoreActivity$1;->this$0:Lcom/hltz/classreminder/ScoreActivity;

    invoke-static {v0}, Lcom/hltz/classreminder/ScoreActivity;->access$200(Lcom/hltz/classreminder/ScoreActivity;)Landroid/widget/Button;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setEnabled(Z)V

    .line 304
    iget-object v0, p0, Lcom/hltz/classreminder/ScoreActivity$1$1;->val$result:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 305
    iget-object v0, p0, Lcom/hltz/classreminder/ScoreActivity$1$1;->this$1:Lcom/hltz/classreminder/ScoreActivity$1;

    iget-object v0, v0, Lcom/hltz/classreminder/ScoreActivity$1;->this$0:Lcom/hltz/classreminder/ScoreActivity;

    invoke-static {v0}, Lcom/hltz/classreminder/ScoreActivity;->access$300(Lcom/hltz/classreminder/ScoreActivity;)Landroid/widget/TextView;

    move-result-object v0

    const-string v1, "\u6ca1\u6709\u89e3\u6790\u5230\u6210\u7ee9\u3002\u53ef\u80fd\u662f\u6210\u7ee9\u5c1a\u672a\u53d1\u5e03\uff0c\u6216\u63a5\u53e3\u8fd4\u56de\u683c\u5f0f\u53d8\u5316\u3002"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 306
    return-void

    .line 308
    :cond_0
    iget-object v0, p0, Lcom/hltz/classreminder/ScoreActivity$1$1;->this$1:Lcom/hltz/classreminder/ScoreActivity$1;

    iget-object v0, v0, Lcom/hltz/classreminder/ScoreActivity$1;->this$0:Lcom/hltz/classreminder/ScoreActivity;

    invoke-static {v0}, Lcom/hltz/classreminder/ScoreActivity;->access$400(Lcom/hltz/classreminder/ScoreActivity;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 309
    iget-object v0, p0, Lcom/hltz/classreminder/ScoreActivity$1$1;->this$1:Lcom/hltz/classreminder/ScoreActivity$1;

    iget-object v0, v0, Lcom/hltz/classreminder/ScoreActivity$1;->this$0:Lcom/hltz/classreminder/ScoreActivity;

    invoke-static {v0}, Lcom/hltz/classreminder/ScoreActivity;->access$400(Lcom/hltz/classreminder/ScoreActivity;)Ljava/util/List;

    move-result-object v0

    iget-object v1, p0, Lcom/hltz/classreminder/ScoreActivity$1$1;->val$result:Ljava/util/List;

    invoke-interface {v0, v1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 310
    iget-object v0, p0, Lcom/hltz/classreminder/ScoreActivity$1$1;->this$1:Lcom/hltz/classreminder/ScoreActivity$1;

    iget-object v0, v0, Lcom/hltz/classreminder/ScoreActivity$1;->this$0:Lcom/hltz/classreminder/ScoreActivity;

    invoke-static {v0}, Lcom/hltz/classreminder/ScoreActivity;->access$500(Lcom/hltz/classreminder/ScoreActivity;)V

    .line 311
    iget-object v0, p0, Lcom/hltz/classreminder/ScoreActivity$1$1;->this$1:Lcom/hltz/classreminder/ScoreActivity$1;

    iget-object v0, v0, Lcom/hltz/classreminder/ScoreActivity$1;->this$0:Lcom/hltz/classreminder/ScoreActivity;

    invoke-static {v0}, Lcom/hltz/classreminder/ScoreActivity;->access$300(Lcom/hltz/classreminder/ScoreActivity;)Landroid/widget/TextView;

    move-result-object v0

    const-string v1, "\u67e5\u8be2\u6210\u529f\u3002"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 312
    iget-object v0, p0, Lcom/hltz/classreminder/ScoreActivity$1$1;->this$1:Lcom/hltz/classreminder/ScoreActivity$1;

    iget-object v0, v0, Lcom/hltz/classreminder/ScoreActivity$1;->this$0:Lcom/hltz/classreminder/ScoreActivity;

    invoke-static {v0}, Lcom/hltz/classreminder/ScoreActivity;->access$600(Lcom/hltz/classreminder/ScoreActivity;)Landroid/widget/TextView;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u5171 "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/hltz/classreminder/ScoreActivity$1$1;->val$result:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " \u95e8\u8bfe\u7a0b\uff0c\u70b9\u51fb\u6761\u76ee\u53ef\u770b\u8be6\u60c5\u3002"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 313
    return-void
.end method
