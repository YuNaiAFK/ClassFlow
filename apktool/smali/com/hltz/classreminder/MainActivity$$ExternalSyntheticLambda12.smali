.class public final synthetic Lcom/hltz/classreminder/MainActivity$$ExternalSyntheticLambda12;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/widget/CompoundButton$OnCheckedChangeListener;


# instance fields
.field public final synthetic f$0:Lcom/hltz/classreminder/MainActivity;

.field public final synthetic f$1:I


# direct methods
.method public synthetic constructor <init>(Lcom/hltz/classreminder/MainActivity;I)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/hltz/classreminder/MainActivity$$ExternalSyntheticLambda12;->f$0:Lcom/hltz/classreminder/MainActivity;

    iput p2, p0, Lcom/hltz/classreminder/MainActivity$$ExternalSyntheticLambda12;->f$1:I

    return-void
.end method


# virtual methods
.method public final onCheckedChanged(Landroid/widget/CompoundButton;Z)V
    .locals 2

    .line 0
    iget-object v0, p0, Lcom/hltz/classreminder/MainActivity$$ExternalSyntheticLambda12;->f$0:Lcom/hltz/classreminder/MainActivity;

    iget v1, p0, Lcom/hltz/classreminder/MainActivity$$ExternalSyntheticLambda12;->f$1:I

    invoke-virtual {v0, v1, p1, p2}, Lcom/hltz/classreminder/MainActivity;->lambda$buildUi$9$com-hltz-classreminder-MainActivity(ILandroid/widget/CompoundButton;Z)V

    return-void
.end method
