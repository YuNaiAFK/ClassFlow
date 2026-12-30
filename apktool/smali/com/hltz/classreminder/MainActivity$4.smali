.class Lcom/hltz/classreminder/MainActivity$4;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Landroid/widget/AdapterView$OnItemSelectedListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/hltz/classreminder/MainActivity;->setupSpinners()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/hltz/classreminder/MainActivity;

.field final synthetic val$first:[Z


# direct methods
.method constructor <init>(Lcom/hltz/classreminder/MainActivity;[Z)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010
        }
        names = {
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 601
    iput-object p1, p0, Lcom/hltz/classreminder/MainActivity$4;->this$0:Lcom/hltz/classreminder/MainActivity;

    iput-object p2, p0, Lcom/hltz/classreminder/MainActivity$4;->val$first:[Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onItemSelected(Landroid/widget/AdapterView;Landroid/view/View;IJ)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/widget/AdapterView<",
            "*>;",
            "Landroid/view/View;",
            "IJ)V"
        }
    .end annotation

    .line 604
    iget-object p1, p0, Lcom/hltz/classreminder/MainActivity$4;->this$0:Lcom/hltz/classreminder/MainActivity;

    if-nez p3, :cond_0

    const/4 p2, -0x1

    goto :goto_0

    :cond_0
    move p2, p3

    :goto_0
    invoke-static {p1, p2}, Lcom/hltz/classreminder/MainActivity;->access$102(Lcom/hltz/classreminder/MainActivity;I)I

    .line 605
    iget-object p1, p0, Lcom/hltz/classreminder/MainActivity$4;->val$first:[Z

    const/4 p2, 0x0

    aget-boolean p1, p1, p2

    if-eqz p1, :cond_1

    .line 606
    iget-object p1, p0, Lcom/hltz/classreminder/MainActivity$4;->val$first:[Z

    aput-boolean p2, p1, p2

    .line 607
    return-void

    .line 609
    :cond_1
    if-nez p3, :cond_2

    .line 610
    iget-object p1, p0, Lcom/hltz/classreminder/MainActivity$4;->this$0:Lcom/hltz/classreminder/MainActivity;

    invoke-static {p1}, Lcom/hltz/classreminder/MainActivity;->access$200(Lcom/hltz/classreminder/MainActivity;)Landroid/widget/TextView;

    move-result-object p1

    const-string p2, "\u663e\u793a\u5168\u90e8\u5468\u6b21"

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_1

    .line 611
    :cond_2
    iget-object p1, p0, Lcom/hltz/classreminder/MainActivity$4;->this$0:Lcom/hltz/classreminder/MainActivity;

    invoke-static {p1}, Lcom/hltz/classreminder/MainActivity;->access$300(Lcom/hltz/classreminder/MainActivity;)Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    if-gt p3, p1, :cond_3

    .line 612
    iget-object p1, p0, Lcom/hltz/classreminder/MainActivity$4;->this$0:Lcom/hltz/classreminder/MainActivity;

    invoke-static {p1}, Lcom/hltz/classreminder/MainActivity;->access$200(Lcom/hltz/classreminder/MainActivity;)Landroid/widget/TextView;

    move-result-object p1

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string p4, "\u6b63\u5728\u67e5\u770b\uff1a"

    invoke-virtual {p2, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    iget-object p4, p0, Lcom/hltz/classreminder/MainActivity$4;->this$0:Lcom/hltz/classreminder/MainActivity;

    invoke-static {p4}, Lcom/hltz/classreminder/MainActivity;->access$300(Lcom/hltz/classreminder/MainActivity;)Ljava/util/List;

    move-result-object p4

    add-int/lit8 p3, p3, -0x1

    invoke-interface {p4, p3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Lcom/hltz/classreminder/WeekInfo;

    iget-object p3, p3, Lcom/hltz/classreminder/WeekInfo;->label:Ljava/lang/String;

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 614
    :cond_3
    :goto_1
    iget-object p1, p0, Lcom/hltz/classreminder/MainActivity$4;->this$0:Lcom/hltz/classreminder/MainActivity;

    invoke-static {p1}, Lcom/hltz/classreminder/MainActivity;->access$400(Lcom/hltz/classreminder/MainActivity;)V

    .line 615
    return-void
.end method

.method public onNothingSelected(Landroid/widget/AdapterView;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/widget/AdapterView<",
            "*>;)V"
        }
    .end annotation

    .line 618
    return-void
.end method
