.class Lcom/hltz/classreminder/MainActivity$3;
.super Landroid/widget/ArrayAdapter;
.source "MainActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/hltz/classreminder/MainActivity;->setupSpinners()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroid/widget/ArrayAdapter<",
        "Ljava/lang/String;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/hltz/classreminder/MainActivity;


# direct methods
.method constructor <init>(Lcom/hltz/classreminder/MainActivity;Landroid/content/Context;ILjava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x0,
            0x0,
            0x0
        }
        names = {
            null,
            null,
            null,
            null
        }
    .end annotation

    .line 579
    iput-object p1, p0, Lcom/hltz/classreminder/MainActivity$3;->this$0:Lcom/hltz/classreminder/MainActivity;

    invoke-direct {p0, p2, p3, p4}, Landroid/widget/ArrayAdapter;-><init>(Landroid/content/Context;ILjava/util/List;)V

    return-void
.end method


# virtual methods
.method public getDropDownView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
    .locals 1

    .line 590
    invoke-super {p0, p1, p2, p3}, Landroid/widget/ArrayAdapter;->getDropDownView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    .line 591
    iget-object p2, p0, Lcom/hltz/classreminder/MainActivity$3;->this$0:Lcom/hltz/classreminder/MainActivity;

    const-string p3, "#111827"

    const-string v0, "#E5E7EB"

    invoke-static {p2, p3, v0}, Lcom/hltz/classreminder/MainActivity;->access$000(Lcom/hltz/classreminder/MainActivity;Ljava/lang/String;Ljava/lang/String;)I

    move-result p2

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 592
    return-object p1
.end method

.method public getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
    .locals 1

    .line 582
    invoke-super {p0, p1, p2, p3}, Landroid/widget/ArrayAdapter;->getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    .line 583
    iget-object p2, p0, Lcom/hltz/classreminder/MainActivity$3;->this$0:Lcom/hltz/classreminder/MainActivity;

    const-string p3, "#111827"

    const-string v0, "#E5E7EB"

    invoke-static {p2, p3, v0}, Lcom/hltz/classreminder/MainActivity;->access$000(Lcom/hltz/classreminder/MainActivity;Ljava/lang/String;Ljava/lang/String;)I

    move-result p2

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 584
    const/high16 p2, 0x41500000    # 13.0f

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setTextSize(F)V

    .line 585
    return-object p1
.end method
