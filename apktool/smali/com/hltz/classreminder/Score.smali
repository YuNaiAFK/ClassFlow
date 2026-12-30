.class public Lcom/hltz/classreminder/Score;
.super Ljava/lang/Object;
.source "Score.java"


# instance fields
.field public credit:Ljava/lang/String;

.field public examType:Ljava/lang/String;

.field public gpa:Ljava/lang/String;

.field public name:Ljava/lang/String;

.field public nature:Ljava/lang/String;

.field public score:Ljava/lang/String;

.field public term:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 4
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 5
    const-string v0, ""

    iput-object v0, p0, Lcom/hltz/classreminder/Score;->name:Ljava/lang/String;

    .line 6
    iput-object v0, p0, Lcom/hltz/classreminder/Score;->nature:Ljava/lang/String;

    .line 7
    iput-object v0, p0, Lcom/hltz/classreminder/Score;->credit:Ljava/lang/String;

    .line 8
    iput-object v0, p0, Lcom/hltz/classreminder/Score;->score:Ljava/lang/String;

    .line 9
    iput-object v0, p0, Lcom/hltz/classreminder/Score;->examType:Ljava/lang/String;

    .line 10
    iput-object v0, p0, Lcom/hltz/classreminder/Score;->term:Ljava/lang/String;

    .line 11
    iput-object v0, p0, Lcom/hltz/classreminder/Score;->gpa:Ljava/lang/String;

    return-void
.end method

.method private static csv(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .line 19
    if-nez p0, :cond_0

    const-string p0, ""

    return-object p0

    .line 20
    :cond_0
    const-string v0, "\"\""

    const-string v1, "\""

    invoke-virtual {p0, v1, v0}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    .line 21
    const-string v0, ","

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_2

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_2

    const-string v0, "\n"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_1

    goto :goto_0

    .line 24
    :cond_1
    return-object p0

    .line 22
    :cond_2
    :goto_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public toCsv()Ljava/lang/String;
    .locals 3

    .line 14
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lcom/hltz/classreminder/Score;->name:Ljava/lang/String;

    invoke-static {v1}, Lcom/hltz/classreminder/Score;->csv(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ","

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v2, p0, Lcom/hltz/classreminder/Score;->nature:Ljava/lang/String;

    invoke-static {v2}, Lcom/hltz/classreminder/Score;->csv(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v2, p0, Lcom/hltz/classreminder/Score;->credit:Ljava/lang/String;

    invoke-static {v2}, Lcom/hltz/classreminder/Score;->csv(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v2, p0, Lcom/hltz/classreminder/Score;->score:Ljava/lang/String;

    invoke-static {v2}, Lcom/hltz/classreminder/Score;->csv(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v2, p0, Lcom/hltz/classreminder/Score;->examType:Ljava/lang/String;

    .line 15
    invoke-static {v2}, Lcom/hltz/classreminder/Score;->csv(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v2, p0, Lcom/hltz/classreminder/Score;->term:Ljava/lang/String;

    invoke-static {v2}, Lcom/hltz/classreminder/Score;->csv(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/hltz/classreminder/Score;->gpa:Ljava/lang/String;

    invoke-static {v1}, Lcom/hltz/classreminder/Score;->csv(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 14
    return-object v0
.end method
