.class public final synthetic Lcom/hltz/classreminder/MainActivity$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic f$0:Lcom/hltz/classreminder/MainActivity;

.field public final synthetic f$1:Lcom/hltz/classreminder/Course;


# direct methods
.method public synthetic constructor <init>(Lcom/hltz/classreminder/MainActivity;Lcom/hltz/classreminder/Course;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/hltz/classreminder/MainActivity$$ExternalSyntheticLambda0;->f$0:Lcom/hltz/classreminder/MainActivity;

    iput-object p2, p0, Lcom/hltz/classreminder/MainActivity$$ExternalSyntheticLambda0;->f$1:Lcom/hltz/classreminder/Course;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .locals 2

    .line 0
    iget-object v0, p0, Lcom/hltz/classreminder/MainActivity$$ExternalSyntheticLambda0;->f$0:Lcom/hltz/classreminder/MainActivity;

    iget-object v1, p0, Lcom/hltz/classreminder/MainActivity$$ExternalSyntheticLambda0;->f$1:Lcom/hltz/classreminder/Course;

    invoke-virtual {v0, v1, p1}, Lcom/hltz/classreminder/MainActivity;->lambda$courseCell$12$com-hltz-classreminder-MainActivity(Lcom/hltz/classreminder/Course;Landroid/view/View;)V

    return-void
.end method
