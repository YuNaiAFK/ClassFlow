.class Lcom/hltz/classreminder/MainActivity$5$1;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/hltz/classreminder/MainActivity$5;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/hltz/classreminder/MainActivity$5;

.field final synthetic val$finalErr:Ljava/lang/String;

.field final synthetic val$finalMsg:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/hltz/classreminder/MainActivity$5;Ljava/lang/String;Ljava/lang/String;)V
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

    .line 860
    iput-object p1, p0, Lcom/hltz/classreminder/MainActivity$5$1;->this$1:Lcom/hltz/classreminder/MainActivity$5;

    iput-object p2, p0, Lcom/hltz/classreminder/MainActivity$5$1;->val$finalErr:Ljava/lang/String;

    iput-object p3, p0, Lcom/hltz/classreminder/MainActivity$5$1;->val$finalMsg:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 863
    iget-object v0, p0, Lcom/hltz/classreminder/MainActivity$5$1;->val$finalErr:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    .line 864
    iget-object v0, p0, Lcom/hltz/classreminder/MainActivity$5$1;->this$1:Lcom/hltz/classreminder/MainActivity$5;

    iget-object v0, v0, Lcom/hltz/classreminder/MainActivity$5;->this$0:Lcom/hltz/classreminder/MainActivity;

    invoke-static {v0}, Lcom/hltz/classreminder/MainActivity;->access$800(Lcom/hltz/classreminder/MainActivity;)Landroid/widget/TextView;

    move-result-object v0

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u26a0 "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v3, p0, Lcom/hltz/classreminder/MainActivity$5$1;->val$finalErr:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "\uff0c\u4e0d\u5f71\u54cd\u8bfe\u8868"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 865
    iget-object v0, p0, Lcom/hltz/classreminder/MainActivity$5$1;->this$1:Lcom/hltz/classreminder/MainActivity$5;

    iget-object v0, v0, Lcom/hltz/classreminder/MainActivity$5;->this$0:Lcom/hltz/classreminder/MainActivity;

    invoke-static {v0}, Lcom/hltz/classreminder/MainActivity;->access$800(Lcom/hltz/classreminder/MainActivity;)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    goto :goto_0

    .line 867
    :cond_0
    iget-object v0, p0, Lcom/hltz/classreminder/MainActivity$5$1;->this$1:Lcom/hltz/classreminder/MainActivity$5;

    iget-object v0, v0, Lcom/hltz/classreminder/MainActivity$5;->this$0:Lcom/hltz/classreminder/MainActivity;

    invoke-static {v0}, Lcom/hltz/classreminder/MainActivity;->access$800(Lcom/hltz/classreminder/MainActivity;)Landroid/widget/TextView;

    move-result-object v0

    iget-object v2, p0, Lcom/hltz/classreminder/MainActivity$5$1;->val$finalMsg:Ljava/lang/String;

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 868
    iget-object v0, p0, Lcom/hltz/classreminder/MainActivity$5$1;->this$1:Lcom/hltz/classreminder/MainActivity$5;

    iget-object v0, v0, Lcom/hltz/classreminder/MainActivity$5;->this$0:Lcom/hltz/classreminder/MainActivity;

    invoke-static {v0}, Lcom/hltz/classreminder/MainActivity;->access$800(Lcom/hltz/classreminder/MainActivity;)Landroid/widget/TextView;

    move-result-object v0

    iget-object v2, p0, Lcom/hltz/classreminder/MainActivity$5$1;->val$finalMsg:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_1

    const/16 v1, 0x8

    :cond_1
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 870
    :goto_0
    return-void
.end method
