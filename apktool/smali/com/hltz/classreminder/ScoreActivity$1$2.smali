.class Lcom/hltz/classreminder/ScoreActivity$1$2;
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

.field final synthetic val$msg:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/hltz/classreminder/ScoreActivity$1;Ljava/lang/String;)V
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

    .line 317
    iput-object p1, p0, Lcom/hltz/classreminder/ScoreActivity$1$2;->this$1:Lcom/hltz/classreminder/ScoreActivity$1;

    iput-object p2, p0, Lcom/hltz/classreminder/ScoreActivity$1$2;->val$msg:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 320
    iget-object v0, p0, Lcom/hltz/classreminder/ScoreActivity$1$2;->this$1:Lcom/hltz/classreminder/ScoreActivity$1;

    iget-object v0, v0, Lcom/hltz/classreminder/ScoreActivity$1;->this$0:Lcom/hltz/classreminder/ScoreActivity;

    invoke-static {v0}, Lcom/hltz/classreminder/ScoreActivity;->access$100(Lcom/hltz/classreminder/ScoreActivity;)Landroid/widget/Button;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setEnabled(Z)V

    .line 321
    iget-object v0, p0, Lcom/hltz/classreminder/ScoreActivity$1$2;->this$1:Lcom/hltz/classreminder/ScoreActivity$1;

    iget-object v0, v0, Lcom/hltz/classreminder/ScoreActivity$1;->this$0:Lcom/hltz/classreminder/ScoreActivity;

    invoke-static {v0}, Lcom/hltz/classreminder/ScoreActivity;->access$200(Lcom/hltz/classreminder/ScoreActivity;)Landroid/widget/Button;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setEnabled(Z)V

    .line 322
    iget-object v0, p0, Lcom/hltz/classreminder/ScoreActivity$1$2;->this$1:Lcom/hltz/classreminder/ScoreActivity$1;

    iget-object v0, v0, Lcom/hltz/classreminder/ScoreActivity$1;->this$0:Lcom/hltz/classreminder/ScoreActivity;

    invoke-static {v0}, Lcom/hltz/classreminder/ScoreActivity;->access$300(Lcom/hltz/classreminder/ScoreActivity;)Landroid/widget/TextView;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u67e5\u8be2\u5931\u8d25\uff1a"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/hltz/classreminder/ScoreActivity$1$2;->val$msg:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 323
    return-void
.end method
