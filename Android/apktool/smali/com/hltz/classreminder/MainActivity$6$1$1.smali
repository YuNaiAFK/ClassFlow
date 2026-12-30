.class Lcom/hltz/classreminder/MainActivity$6$1$1;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/hltz/classreminder/MainActivity$6$1;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$2:Lcom/hltz/classreminder/MainActivity$6$1;


# direct methods
.method constructor <init>(Lcom/hltz/classreminder/MainActivity$6$1;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 1122
    iput-object p1, p0, Lcom/hltz/classreminder/MainActivity$6$1$1;->this$2:Lcom/hltz/classreminder/MainActivity$6$1;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 0
    invoke-static {}, Lcom/hltz/classreminder/Rain;->schedule()V
    return-void
.end method
