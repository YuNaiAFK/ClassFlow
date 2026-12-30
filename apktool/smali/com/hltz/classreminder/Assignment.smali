.class public Lcom/hltz/classreminder/Assignment;
.super Ljava/lang/Object;
.source "Assignment.java"


# instance fields
.field public course:Ljava/lang/String;

.field public idCode:Ljava/lang/String;

.field public reason:Ljava/lang/String;

.field public score:Ljava/lang/String;

.field public status:Ljava/lang/String;

.field public time:Ljava/lang/String;

.field public title:Ljava/lang/String;

.field public workUrl:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 4
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 5
    const-string v0, ""

    iput-object v0, p0, Lcom/hltz/classreminder/Assignment;->idCode:Ljava/lang/String;

    .line 6
    iput-object v0, p0, Lcom/hltz/classreminder/Assignment;->title:Ljava/lang/String;

    .line 7
    iput-object v0, p0, Lcom/hltz/classreminder/Assignment;->course:Ljava/lang/String;

    .line 8
    iput-object v0, p0, Lcom/hltz/classreminder/Assignment;->time:Ljava/lang/String;

    .line 9
    iput-object v0, p0, Lcom/hltz/classreminder/Assignment;->workUrl:Ljava/lang/String;

    .line 10
    iput-object v0, p0, Lcom/hltz/classreminder/Assignment;->status:Ljava/lang/String;

    .line 11
    iput-object v0, p0, Lcom/hltz/classreminder/Assignment;->score:Ljava/lang/String;

    .line 12
    iput-object v0, p0, Lcom/hltz/classreminder/Assignment;->reason:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public isBack()Z
    .locals 2

    .line 15
    const-string v0, "\u5df2\u6253\u56de"

    iget-object v1, p0, Lcom/hltz/classreminder/Assignment;->status:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method public isDone()Z
    .locals 2

    .line 14
    const-string v0, "\u5df2\u5b8c\u6210"

    iget-object v1, p0, Lcom/hltz/classreminder/Assignment;->status:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "\u5f85\u6279\u9605"

    iget-object v1, p0, Lcom/hltz/classreminder/Assignment;->status:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v0, 0x1

    :goto_1
    return v0
.end method

.method public isTodo()Z
    .locals 2

    .line 16
    const-string v0, "\u672a\u5b8c\u6210"

    iget-object v1, p0, Lcom/hltz/classreminder/Assignment;->status:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method
