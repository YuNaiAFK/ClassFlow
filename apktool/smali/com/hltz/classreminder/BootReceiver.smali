.class public Lcom/hltz/classreminder/BootReceiver;
.super Landroid/content/BroadcastReceiver;
.source "BootReceiver.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 8
    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 0

    .line 12
    :try_start_0
    invoke-static {p1}, Lcom/hltz/classreminder/ReminderScheduler;->scheduleAll(Landroid/content/Context;)I
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 13
    :goto_0
    goto :goto_1

    :catch_0
    move-exception p1

    goto :goto_0

    .line 14
    :goto_1
    return-void
.end method
