.class public Lcom/hltz/classreminder/ScheduleParser$KbResult;
.super Ljava/lang/Object;
.source "ScheduleParser.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hltz/classreminder/ScheduleParser;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "KbResult"
.end annotation


# instance fields
.field public courses:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/hltz/classreminder/Course;",
            ">;"
        }
    .end annotation
.end field

.field public remark:Ljava/lang/String;

.field public rows:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/hltz/classreminder/ScheduleParser$KbRow;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 31
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 32
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/hltz/classreminder/ScheduleParser$KbResult;->courses:Ljava/util/List;

    .line 33
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/hltz/classreminder/ScheduleParser$KbResult;->rows:Ljava/util/List;

    .line 34
    const-string v0, ""

    iput-object v0, p0, Lcom/hltz/classreminder/ScheduleParser$KbResult;->remark:Ljava/lang/String;

    return-void
.end method
