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
    .locals 2

    .line 1126
    :try_start_0
    new-instance v0, Lcom/hltz/classreminder/WeatherClient;

    invoke-direct {v0}, Lcom/hltz/classreminder/WeatherClient;-><init>()V

    invoke-virtual {v0}, Lcom/hltz/classreminder/WeatherClient;->fetchHourlyProb()Ljava/util/Map;

    move-result-object v0

    .line 1127
    iget-object v1, p0, Lcom/hltz/classreminder/MainActivity$6$1$1;->this$2:Lcom/hltz/classreminder/MainActivity$6$1;

    iget-object v1, v1, Lcom/hltz/classreminder/MainActivity$6$1;->this$1:Lcom/hltz/classreminder/MainActivity$6;

    iget-object v1, v1, Lcom/hltz/classreminder/MainActivity$6;->this$0:Lcom/hltz/classreminder/MainActivity;

    invoke-static {v1, v0}, Lcom/hltz/classreminder/WeatherScheduler;->scheduleAll(Landroid/content/Context;Ljava/util/Map;)I
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 1128
    :catch_0
    move-exception v0

    :goto_0
    nop

    .line 1129
    return-void
.end method
