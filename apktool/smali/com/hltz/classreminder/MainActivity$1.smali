.class Lcom/hltz/classreminder/MainActivity$1;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/hltz/classreminder/MainActivity;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/hltz/classreminder/MainActivity;


# direct methods
.method constructor <init>(Lcom/hltz/classreminder/MainActivity;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 92
    iput-object p1, p0, Lcom/hltz/classreminder/MainActivity$1;->this$0:Lcom/hltz/classreminder/MainActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 96
    :try_start_0
    new-instance v0, Lcom/hltz/classreminder/WeatherClient;

    invoke-direct {v0}, Lcom/hltz/classreminder/WeatherClient;-><init>()V

    invoke-virtual {v0}, Lcom/hltz/classreminder/WeatherClient;->fetchHourlyProb()Ljava/util/Map;

    move-result-object v0

    .line 97
    iget-object v1, p0, Lcom/hltz/classreminder/MainActivity$1;->this$0:Lcom/hltz/classreminder/MainActivity;

    invoke-static {v1, v0}, Lcom/hltz/classreminder/WeatherScheduler;->scheduleAll(Landroid/content/Context;Ljava/util/Map;)I
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 98
    :catch_0
    move-exception v0

    :goto_0
    nop

    .line 99
    return-void
.end method
