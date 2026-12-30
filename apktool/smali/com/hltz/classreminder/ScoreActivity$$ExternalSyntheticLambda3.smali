.class public final synthetic Lcom/hltz/classreminder/ScoreActivity$$ExternalSyntheticLambda3;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic f$0:Lcom/hltz/classreminder/ScoreActivity;

.field public final synthetic f$1:Lcom/hltz/classreminder/Score;


# direct methods
.method public synthetic constructor <init>(Lcom/hltz/classreminder/ScoreActivity;Lcom/hltz/classreminder/Score;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/hltz/classreminder/ScoreActivity$$ExternalSyntheticLambda3;->f$0:Lcom/hltz/classreminder/ScoreActivity;

    iput-object p2, p0, Lcom/hltz/classreminder/ScoreActivity$$ExternalSyntheticLambda3;->f$1:Lcom/hltz/classreminder/Score;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .locals 2

    .line 0
    iget-object v0, p0, Lcom/hltz/classreminder/ScoreActivity$$ExternalSyntheticLambda3;->f$0:Lcom/hltz/classreminder/ScoreActivity;

    iget-object v1, p0, Lcom/hltz/classreminder/ScoreActivity$$ExternalSyntheticLambda3;->f$1:Lcom/hltz/classreminder/Score;

    invoke-virtual {v0, v1, p1}, Lcom/hltz/classreminder/ScoreActivity;->lambda$renderList$3$com-hltz-classreminder-ScoreActivity(Lcom/hltz/classreminder/Score;Landroid/view/View;)V

    return-void
.end method
