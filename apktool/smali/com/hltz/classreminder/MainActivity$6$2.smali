.class Lcom/hltz/classreminder/MainActivity$6$2;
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

.field final synthetic val$msg:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/hltz/classreminder/MainActivity$6;Ljava/lang/String;)V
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

    .line 1148
    iput-object p1, p0, Lcom/hltz/classreminder/MainActivity$6$2;->this$1:Lcom/hltz/classreminder/MainActivity$6;

    iput-object p2, p0, Lcom/hltz/classreminder/MainActivity$6$2;->val$msg:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 1151
    iget-object v0, p0, Lcom/hltz/classreminder/MainActivity$6$2;->this$1:Lcom/hltz/classreminder/MainActivity$6;

    iget-object v0, v0, Lcom/hltz/classreminder/MainActivity$6;->this$0:Lcom/hltz/classreminder/MainActivity;

    invoke-static {v0}, Lcom/hltz/classreminder/MainActivity;->access$1100(Lcom/hltz/classreminder/MainActivity;)Landroid/widget/Button;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setEnabled(Z)V

    .line 1152
    iget-object v0, p0, Lcom/hltz/classreminder/MainActivity$6$2;->this$1:Lcom/hltz/classreminder/MainActivity$6;

    iget-object v0, v0, Lcom/hltz/classreminder/MainActivity$6;->this$0:Lcom/hltz/classreminder/MainActivity;

    invoke-static {v0}, Lcom/hltz/classreminder/MainActivity;->access$1300(Lcom/hltz/classreminder/MainActivity;)Landroid/widget/TextView;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u540c\u6b65\u5931\u8d25\uff1a"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/hltz/classreminder/MainActivity$6$2;->val$msg:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "\n\u8bf7\u68c0\u67e5\u8d26\u53f7\u5bc6\u7801\uff0c\u6216\u7a0d\u540e\u518d\u8bd5\u3002"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1153
    return-void
.end method
