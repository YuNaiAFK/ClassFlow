.class Lcom/hltz/classreminder/ChaoxingActivity$1;
.super Ljava/lang/Object;
.source "ChaoxingActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/hltz/classreminder/ChaoxingActivity;->startLoad()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/hltz/classreminder/ChaoxingActivity;


# direct methods
.method constructor <init>(Lcom/hltz/classreminder/ChaoxingActivity;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 195
    iput-object p1, p0, Lcom/hltz/classreminder/ChaoxingActivity$1;->this$0:Lcom/hltz/classreminder/ChaoxingActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method synthetic lambda$run$0$com-hltz-classreminder-ChaoxingActivity$1()V
    .locals 2

    .line 202
    iget-object v0, p0, Lcom/hltz/classreminder/ChaoxingActivity$1;->this$0:Lcom/hltz/classreminder/ChaoxingActivity;

    invoke-static {v0}, Lcom/hltz/classreminder/ChaoxingActivity;->access$200(Lcom/hltz/classreminder/ChaoxingActivity;)Landroid/widget/TextView;

    move-result-object v0

    const-string v1, "\u767b\u5f55\u5931\u8d25\uff0c\u8bf7\u68c0\u67e5\u8d26\u53f7\u5bc6\u7801"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 203
    iget-object v0, p0, Lcom/hltz/classreminder/ChaoxingActivity$1;->this$0:Lcom/hltz/classreminder/ChaoxingActivity;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/hltz/classreminder/ChaoxingActivity;->access$302(Lcom/hltz/classreminder/ChaoxingActivity;Z)Z

    .line 204
    iget-object v0, p0, Lcom/hltz/classreminder/ChaoxingActivity$1;->this$0:Lcom/hltz/classreminder/ChaoxingActivity;

    invoke-static {v0}, Lcom/hltz/classreminder/ChaoxingActivity;->access$400(Lcom/hltz/classreminder/ChaoxingActivity;)Landroid/widget/Button;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setEnabled(Z)V

    .line 205
    return-void
.end method

.method synthetic lambda$run$1$com-hltz-classreminder-ChaoxingActivity$1()V
    .locals 2

    .line 208
    iget-object v0, p0, Lcom/hltz/classreminder/ChaoxingActivity$1;->this$0:Lcom/hltz/classreminder/ChaoxingActivity;

    invoke-static {v0}, Lcom/hltz/classreminder/ChaoxingActivity;->access$200(Lcom/hltz/classreminder/ChaoxingActivity;)Landroid/widget/TextView;

    move-result-object v0

    const-string v1, "\u767b\u5f55\u6210\u529f\uff0c\u6b63\u5728\u62c9\u53d6\u4f5c\u4e1a\u2026"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method synthetic lambda$run$2$com-hltz-classreminder-ChaoxingActivity$1(Ljava/util/List;)V
    .locals 3

    .line 217
    iget-object v0, p0, Lcom/hltz/classreminder/ChaoxingActivity$1;->this$0:Lcom/hltz/classreminder/ChaoxingActivity;

    invoke-static {v0}, Lcom/hltz/classreminder/ChaoxingActivity;->access$600(Lcom/hltz/classreminder/ChaoxingActivity;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 218
    iget-object v0, p0, Lcom/hltz/classreminder/ChaoxingActivity$1;->this$0:Lcom/hltz/classreminder/ChaoxingActivity;

    invoke-static {v0}, Lcom/hltz/classreminder/ChaoxingActivity;->access$600(Lcom/hltz/classreminder/ChaoxingActivity;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0, p1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 219
    iget-object v0, p0, Lcom/hltz/classreminder/ChaoxingActivity$1;->this$0:Lcom/hltz/classreminder/ChaoxingActivity;

    invoke-static {v0}, Lcom/hltz/classreminder/ChaoxingActivity;->access$500(Lcom/hltz/classreminder/ChaoxingActivity;)V

    .line 220
    iget-object v0, p0, Lcom/hltz/classreminder/ChaoxingActivity$1;->this$0:Lcom/hltz/classreminder/ChaoxingActivity;

    invoke-static {v0}, Lcom/hltz/classreminder/ChaoxingActivity;->access$200(Lcom/hltz/classreminder/ChaoxingActivity;)Landroid/widget/TextView;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u6b63\u5728\u68c0\u67e5\u4f5c\u4e1a\u72b6\u6001 0/"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 221
    return-void
.end method

.method synthetic lambda$run$3$com-hltz-classreminder-ChaoxingActivity$1(II)V
    .locals 3

    .line 232
    iget-object v0, p0, Lcom/hltz/classreminder/ChaoxingActivity$1;->this$0:Lcom/hltz/classreminder/ChaoxingActivity;

    invoke-static {v0}, Lcom/hltz/classreminder/ChaoxingActivity;->access$200(Lcom/hltz/classreminder/ChaoxingActivity;)Landroid/widget/TextView;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u6b63\u5728\u68c0\u67e5\u4f5c\u4e1a\u72b6\u6001 "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v1, "/"

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 233
    iget-object p1, p0, Lcom/hltz/classreminder/ChaoxingActivity$1;->this$0:Lcom/hltz/classreminder/ChaoxingActivity;

    invoke-static {p1}, Lcom/hltz/classreminder/ChaoxingActivity;->access$500(Lcom/hltz/classreminder/ChaoxingActivity;)V

    .line 234
    return-void
.end method

.method synthetic lambda$run$4$com-hltz-classreminder-ChaoxingActivity$1()V
    .locals 2

    .line 238
    iget-object v0, p0, Lcom/hltz/classreminder/ChaoxingActivity$1;->this$0:Lcom/hltz/classreminder/ChaoxingActivity;

    invoke-static {v0}, Lcom/hltz/classreminder/ChaoxingActivity;->access$200(Lcom/hltz/classreminder/ChaoxingActivity;)Landroid/widget/TextView;

    move-result-object v0

    const-string v1, "\u5df2\u66f4\u65b0"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 239
    iget-object v0, p0, Lcom/hltz/classreminder/ChaoxingActivity$1;->this$0:Lcom/hltz/classreminder/ChaoxingActivity;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/hltz/classreminder/ChaoxingActivity;->access$302(Lcom/hltz/classreminder/ChaoxingActivity;Z)Z

    .line 240
    iget-object v0, p0, Lcom/hltz/classreminder/ChaoxingActivity$1;->this$0:Lcom/hltz/classreminder/ChaoxingActivity;

    invoke-static {v0}, Lcom/hltz/classreminder/ChaoxingActivity;->access$400(Lcom/hltz/classreminder/ChaoxingActivity;)Landroid/widget/Button;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setEnabled(Z)V

    .line 241
    iget-object v0, p0, Lcom/hltz/classreminder/ChaoxingActivity$1;->this$0:Lcom/hltz/classreminder/ChaoxingActivity;

    invoke-static {v0}, Lcom/hltz/classreminder/ChaoxingActivity;->access$500(Lcom/hltz/classreminder/ChaoxingActivity;)V

    .line 242
    return-void
.end method

.method synthetic lambda$run$5$com-hltz-classreminder-ChaoxingActivity$1(Ljava/lang/String;)V
    .locals 3

    .line 246
    iget-object v0, p0, Lcom/hltz/classreminder/ChaoxingActivity$1;->this$0:Lcom/hltz/classreminder/ChaoxingActivity;

    invoke-static {v0}, Lcom/hltz/classreminder/ChaoxingActivity;->access$200(Lcom/hltz/classreminder/ChaoxingActivity;)Landroid/widget/TextView;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u52a0\u8f7d\u5931\u8d25\uff1a"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 247
    iget-object p1, p0, Lcom/hltz/classreminder/ChaoxingActivity$1;->this$0:Lcom/hltz/classreminder/ChaoxingActivity;

    const/4 v0, 0x0

    invoke-static {p1, v0}, Lcom/hltz/classreminder/ChaoxingActivity;->access$302(Lcom/hltz/classreminder/ChaoxingActivity;Z)Z

    .line 248
    iget-object p1, p0, Lcom/hltz/classreminder/ChaoxingActivity$1;->this$0:Lcom/hltz/classreminder/ChaoxingActivity;

    invoke-static {p1}, Lcom/hltz/classreminder/ChaoxingActivity;->access$400(Lcom/hltz/classreminder/ChaoxingActivity;)Landroid/widget/Button;

    move-result-object p1

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Landroid/widget/Button;->setEnabled(Z)V

    .line 249
    return-void
.end method

.method public run()V
    .locals 7

    .line 199
    :try_start_0
    new-instance v0, Lcom/hltz/classreminder/ChaoxingClient;

    invoke-direct {v0}, Lcom/hltz/classreminder/ChaoxingClient;-><init>()V

    .line 200
    iget-object v3, p0, Lcom/hltz/classreminder/ChaoxingActivity$1;->this$0:Lcom/hltz/classreminder/ChaoxingActivity;
    iget-object v1, v3, Lcom/hltz/classreminder/ChaoxingActivity;->sessionUser:Ljava/lang/String;
    iget-object v2, v3, Lcom/hltz/classreminder/ChaoxingActivity;->sessionPass:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lcom/hltz/classreminder/ChaoxingClient;->login(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_0

    .line 201
    iget-object v0, p0, Lcom/hltz/classreminder/ChaoxingActivity$1;->this$0:Lcom/hltz/classreminder/ChaoxingActivity;

    invoke-static {v0}, Lcom/hltz/classreminder/ChaoxingActivity;->access$000(Lcom/hltz/classreminder/ChaoxingActivity;)Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Lcom/hltz/classreminder/ChaoxingActivity$1$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0}, Lcom/hltz/classreminder/ChaoxingActivity$1$$ExternalSyntheticLambda0;-><init>(Lcom/hltz/classreminder/ChaoxingActivity$1;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 206
    return-void

    .line 208
    :cond_0
    iget-object v1, p0, Lcom/hltz/classreminder/ChaoxingActivity$1;->this$0:Lcom/hltz/classreminder/ChaoxingActivity;

    invoke-static {v1}, Lcom/hltz/classreminder/ChaoxingActivity;->access$000(Lcom/hltz/classreminder/ChaoxingActivity;)Landroid/os/Handler;

    move-result-object v1

    new-instance v2, Lcom/hltz/classreminder/ChaoxingActivity$1$$ExternalSyntheticLambda1;

    invoke-direct {v2, p0}, Lcom/hltz/classreminder/ChaoxingActivity$1$$ExternalSyntheticLambda1;-><init>(Lcom/hltz/classreminder/ChaoxingActivity$1;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 210
    invoke-virtual {v0}, Lcom/hltz/classreminder/ChaoxingClient;->fetchAssignments()Ljava/util/List;

    move-result-object v1

    .line 211
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 212
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_2

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/hltz/classreminder/Assignment;

    .line 213
    iget-object v4, p0, Lcom/hltz/classreminder/ChaoxingActivity$1;->this$0:Lcom/hltz/classreminder/ChaoxingActivity;

    invoke-static {v4}, Lcom/hltz/classreminder/ChaoxingActivity;->access$100(Lcom/hltz/classreminder/ChaoxingActivity;)Ljava/util/Set;

    move-result-object v4

    iget-object v5, v3, Lcom/hltz/classreminder/Assignment;->idCode:Ljava/lang/String;

    invoke-interface {v4, v5}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_1

    invoke-interface {v2, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 214
    :cond_1
    goto :goto_0

    .line 216
    :cond_2
    iget-object v1, p0, Lcom/hltz/classreminder/ChaoxingActivity$1;->this$0:Lcom/hltz/classreminder/ChaoxingActivity;

    invoke-static {v1}, Lcom/hltz/classreminder/ChaoxingActivity;->access$000(Lcom/hltz/classreminder/ChaoxingActivity;)Landroid/os/Handler;

    move-result-object v1

    new-instance v3, Lcom/hltz/classreminder/ChaoxingActivity$1$$ExternalSyntheticLambda2;

    invoke-direct {v3, p0, v2}, Lcom/hltz/classreminder/ChaoxingActivity$1$$ExternalSyntheticLambda2;-><init>(Lcom/hltz/classreminder/ChaoxingActivity$1;Ljava/util/List;)V

    invoke-virtual {v1, v3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 223
    nop

    .line 224
    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    const/4 v3, 0x0

    :goto_1
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_3

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/hltz/classreminder/Assignment;

    .line 225
    invoke-virtual {v0, v4}, Lcom/hltz/classreminder/ChaoxingClient;->checkStatus(Lcom/hltz/classreminder/Assignment;)Lcom/hltz/classreminder/Assignment;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1

    .line 227
    const-wide/16 v4, 0x1f4

    :try_start_1
    invoke-static {v4, v5}, Ljava/lang/Thread;->sleep(J)V
    :try_end_1
    .catch Ljava/lang/InterruptedException; {:try_start_1 .. :try_end_1} :catch_0
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    .line 228
    :goto_2
    goto :goto_3

    :catch_0
    move-exception v4

    goto :goto_2

    .line 229
    :goto_3
    add-int/lit8 v3, v3, 0x1

    .line 230
    :try_start_2
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v4

    .line 231
    iget-object v5, p0, Lcom/hltz/classreminder/ChaoxingActivity$1;->this$0:Lcom/hltz/classreminder/ChaoxingActivity;

    invoke-static {v5}, Lcom/hltz/classreminder/ChaoxingActivity;->access$000(Lcom/hltz/classreminder/ChaoxingActivity;)Landroid/os/Handler;

    move-result-object v5

    new-instance v6, Lcom/hltz/classreminder/ChaoxingActivity$1$$ExternalSyntheticLambda3;

    invoke-direct {v6, p0, v3, v4}, Lcom/hltz/classreminder/ChaoxingActivity$1$$ExternalSyntheticLambda3;-><init>(Lcom/hltz/classreminder/ChaoxingActivity$1;II)V

    invoke-virtual {v5, v6}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 235
    goto :goto_1

    .line 237
    :cond_3
    iget-object v0, p0, Lcom/hltz/classreminder/ChaoxingActivity$1;->this$0:Lcom/hltz/classreminder/ChaoxingActivity;

    invoke-static {v0}, Lcom/hltz/classreminder/ChaoxingActivity;->access$000(Lcom/hltz/classreminder/ChaoxingActivity;)Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Lcom/hltz/classreminder/ChaoxingActivity$1$$ExternalSyntheticLambda4;

    invoke-direct {v1, p0}, Lcom/hltz/classreminder/ChaoxingActivity$1$$ExternalSyntheticLambda4;-><init>(Lcom/hltz/classreminder/ChaoxingActivity$1;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_1

    .line 250
    goto :goto_5

    .line 243
    :catch_1
    move-exception v0

    .line 244
    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_4

    invoke-virtual {v0}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_4

    :cond_4
    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v0

    .line 245
    :goto_4
    iget-object v1, p0, Lcom/hltz/classreminder/ChaoxingActivity$1;->this$0:Lcom/hltz/classreminder/ChaoxingActivity;

    invoke-static {v1}, Lcom/hltz/classreminder/ChaoxingActivity;->access$000(Lcom/hltz/classreminder/ChaoxingActivity;)Landroid/os/Handler;

    move-result-object v1

    new-instance v2, Lcom/hltz/classreminder/ChaoxingActivity$1$$ExternalSyntheticLambda5;

    invoke-direct {v2, p0, v0}, Lcom/hltz/classreminder/ChaoxingActivity$1$$ExternalSyntheticLambda5;-><init>(Lcom/hltz/classreminder/ChaoxingActivity$1;Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 251
    :goto_5
    return-void
.end method

