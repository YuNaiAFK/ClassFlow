.class Lcom/hltz/classreminder/MainActivity$7;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/hltz/classreminder/MainActivity;->setStatus(Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/hltz/classreminder/MainActivity;

.field final synthetic val$s:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/hltz/classreminder/MainActivity;Ljava/lang/String;)V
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

    .line 1161
    iput-object p1, p0, Lcom/hltz/classreminder/MainActivity$7;->this$0:Lcom/hltz/classreminder/MainActivity;

    iput-object p2, p0, Lcom/hltz/classreminder/MainActivity$7;->val$s:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 1164
    iget-object v0, p0, Lcom/hltz/classreminder/MainActivity$7;->this$0:Lcom/hltz/classreminder/MainActivity;

    invoke-static {v0}, Lcom/hltz/classreminder/MainActivity;->access$1300(Lcom/hltz/classreminder/MainActivity;)Landroid/widget/TextView;

    move-result-object v0

    iget-object v1, p0, Lcom/hltz/classreminder/MainActivity$7;->val$s:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1165
    return-void
.end method
