.class public Lcom/hltz/classreminder/ScheduleParser$KbRow;
.super Ljava/lang/Object;
.source "ScheduleParser.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hltz/classreminder/ScheduleParser;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "KbRow"
.end annotation


# instance fields
.field public endSection:I

.field public label:Ljava/lang/String;

.field public startSection:I

.field public timeText:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 24
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 27
    const-string v0, ""

    iput-object v0, p0, Lcom/hltz/classreminder/ScheduleParser$KbRow;->timeText:Ljava/lang/String;

    .line 28
    iput-object v0, p0, Lcom/hltz/classreminder/ScheduleParser$KbRow;->label:Ljava/lang/String;

    return-void
.end method
