.class public Lcom/hltz/classreminder/ChaoxingActivity;
.super Landroid/app/Activity;
.source "ChaoxingActivity.java"


# static fields
.field private static final FILTERS:[Ljava/lang/String;

.field private static final PREF:Ljava/lang/String; = "cx_hidden"


# instance fields
.field private final all:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/hltz/classreminder/Assignment;",
            ">;"
        }
    .end annotation
.end field

.field private btnRefresh:Landroid/widget/Button;

.field private filter:Ljava/lang/String;

.field private final filterBtns:[Landroid/widget/TextView;

.field private final hidden:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private listContainer:Landroid/widget/LinearLayout;

.field private loading:Z
.field sessionUser:Ljava/lang/String;
.field sessionPass:Ljava/lang/String;

.field private tvCount:Landroid/widget/TextView;

.field private tvStatus:Landroid/widget/TextView;

.field private final ui:Landroid/os/Handler;


# direct methods
.method static constructor <clinit>()V
    .locals 4

    .line 31
    const-string v0, "\u5df2\u5b8c\u6210"

    const-string v1, "\u5df2\u6253\u56de"

    const-string v2, "\u5168\u90e8"

    const-string v3, "\u672a\u5b8c\u6210"

    filled-new-array {v2, v3, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/hltz/classreminder/ChaoxingActivity;->FILTERS:[Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 2

    .line 29
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    .line 34
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/hltz/classreminder/ChaoxingActivity;->all:Ljava/util/List;

    .line 35
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Lcom/hltz/classreminder/ChaoxingActivity;->hidden:Ljava/util/Set;

    .line 36
    const/4 v0, 0x4

    new-array v0, v0, [Landroid/widget/TextView;

    iput-object v0, p0, Lcom/hltz/classreminder/ChaoxingActivity;->filterBtns:[Landroid/widget/TextView;

    .line 37
    const-string v0, "\u5168\u90e8"

    iput-object v0, p0, Lcom/hltz/classreminder/ChaoxingActivity;->filter:Ljava/lang/String;

    .line 42
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/hltz/classreminder/ChaoxingActivity;->ui:Landroid/os/Handler;

    .line 43
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/hltz/classreminder/ChaoxingActivity;->loading:Z

    return-void
.end method

.method static synthetic access$000(Lcom/hltz/classreminder/ChaoxingActivity;)Landroid/os/Handler;
    .locals 0

    .line 29
    iget-object p0, p0, Lcom/hltz/classreminder/ChaoxingActivity;->ui:Landroid/os/Handler;

    return-object p0
.end method

.method static synthetic access$100(Lcom/hltz/classreminder/ChaoxingActivity;)Ljava/util/Set;
    .locals 0

    .line 29
    iget-object p0, p0, Lcom/hltz/classreminder/ChaoxingActivity;->hidden:Ljava/util/Set;

    return-object p0
.end method

.method static synthetic access$200(Lcom/hltz/classreminder/ChaoxingActivity;)Landroid/widget/TextView;
    .locals 0

    .line 29
    iget-object p0, p0, Lcom/hltz/classreminder/ChaoxingActivity;->tvStatus:Landroid/widget/TextView;

    return-object p0
.end method

.method static synthetic access$302(Lcom/hltz/classreminder/ChaoxingActivity;Z)Z
    .locals 0

    .line 29
    iput-boolean p1, p0, Lcom/hltz/classreminder/ChaoxingActivity;->loading:Z

    return p1
.end method

.method static synthetic access$400(Lcom/hltz/classreminder/ChaoxingActivity;)Landroid/widget/Button;
    .locals 0

    .line 29
    iget-object p0, p0, Lcom/hltz/classreminder/ChaoxingActivity;->btnRefresh:Landroid/widget/Button;

    return-object p0
.end method

.method static synthetic access$500(Lcom/hltz/classreminder/ChaoxingActivity;)V
    .locals 0

    .line 29
    invoke-direct {p0}, Lcom/hltz/classreminder/ChaoxingActivity;->renderList()V

    return-void
.end method

.method static synthetic access$600(Lcom/hltz/classreminder/ChaoxingActivity;)Ljava/util/List;
    .locals 0

    .line 29
    iget-object p0, p0, Lcom/hltz/classreminder/ChaoxingActivity;->all:Ljava/util/List;

    return-object p0
.end method

.method private buildItem(Lcom/hltz/classreminder/Assignment;)Landroid/view/View;
    .locals 13

    .line 297
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 298
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 299
    const/16 v1, 0xa

    invoke-direct {p0, v1}, Lcom/hltz/classreminder/ChaoxingActivity;->dp(I)I

    move-result v2

    const-string v3, "#FFFFFF"

    invoke-direct {p0, v3, v2}, Lcom/hltz/classreminder/ChaoxingActivity;->roundRect(Ljava/lang/String;I)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 300
    const/16 v2, 0xc

    invoke-direct {p0, v2}, Lcom/hltz/classreminder/ChaoxingActivity;->dp(I)I

    move-result v3

    invoke-direct {p0, v1}, Lcom/hltz/classreminder/ChaoxingActivity;->dp(I)I

    move-result v4

    invoke-direct {p0, v2}, Lcom/hltz/classreminder/ChaoxingActivity;->dp(I)I

    move-result v2

    invoke-direct {p0, v1}, Lcom/hltz/classreminder/ChaoxingActivity;->dp(I)I

    move-result v1

    invoke-virtual {v0, v3, v4, v2, v1}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 301
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, -0x1

    const/4 v3, -0x2

    invoke-direct {v1, v2, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 302
    const/4 v4, 0x6

    invoke-direct {p0, v4}, Lcom/hltz/classreminder/ChaoxingActivity;->dp(I)I

    move-result v5

    iput v5, v1, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 303
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 304
    new-instance v1, Lcom/hltz/classreminder/ChaoxingActivity$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0, p1}, Lcom/hltz/classreminder/ChaoxingActivity$$ExternalSyntheticLambda1;-><init>(Lcom/hltz/classreminder/ChaoxingActivity;Lcom/hltz/classreminder/Assignment;)V

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 307
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 308
    const/4 v5, 0x0

    invoke-virtual {v1, v5}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 309
    const/16 v6, 0x10

    invoke-virtual {v1, v6}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 311
    new-instance v6, Landroid/widget/TextView;

    invoke-direct {v6, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 312
    iget-object v7, p1, Lcom/hltz/classreminder/Assignment;->status:Ljava/lang/String;

    invoke-virtual {v7}, Ljava/lang/String;->isEmpty()Z

    move-result v7

    if-eqz v7, :cond_0

    const-string v7, "\u68c0\u67e5\u4e2d"

    goto :goto_0

    :cond_0
    iget-object v7, p1, Lcom/hltz/classreminder/Assignment;->status:Ljava/lang/String;

    :goto_0
    invoke-virtual {v6, v7}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 313
    const/high16 v7, 0x41200000    # 10.0f

    invoke-virtual {v6, v7}, Landroid/widget/TextView;->setTextSize(F)V

    .line 314
    invoke-virtual {v6, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 315
    invoke-direct {p0, v4}, Lcom/hltz/classreminder/ChaoxingActivity;->dp(I)I

    move-result v2

    const/4 v8, 0x2

    invoke-direct {p0, v8}, Lcom/hltz/classreminder/ChaoxingActivity;->dp(I)I

    move-result v9

    invoke-direct {p0, v4}, Lcom/hltz/classreminder/ChaoxingActivity;->dp(I)I

    move-result v4

    invoke-direct {p0, v8}, Lcom/hltz/classreminder/ChaoxingActivity;->dp(I)I

    move-result v10

    invoke-virtual {v6, v2, v9, v4, v10}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 316
    iget-object v2, p1, Lcom/hltz/classreminder/Assignment;->status:Ljava/lang/String;

    invoke-direct {p0, v2}, Lcom/hltz/classreminder/ChaoxingActivity;->statusColor(Ljava/lang/String;)I

    move-result v2

    const/4 v4, 0x4

    invoke-direct {p0, v4}, Lcom/hltz/classreminder/ChaoxingActivity;->dp(I)I

    move-result v9

    invoke-direct {p0, v2, v9}, Lcom/hltz/classreminder/ChaoxingActivity;->roundRectInt(II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v2

    invoke-virtual {v6, v2}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 317
    invoke-virtual {v1, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 319
    new-instance v2, Landroid/widget/TextView;

    invoke-direct {v2, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 320
    iget-object v6, p1, Lcom/hltz/classreminder/Assignment;->title:Ljava/lang/String;

    invoke-virtual {v6}, Ljava/lang/String;->isEmpty()Z

    move-result v6

    if-eqz v6, :cond_1

    const-string v6, "(\u65e0\u6807\u9898)"

    goto :goto_1

    :cond_1
    iget-object v6, p1, Lcom/hltz/classreminder/Assignment;->title:Ljava/lang/String;

    :goto_1
    invoke-virtual {v2, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 321
    const/high16 v6, 0x41500000    # 13.0f

    invoke-virtual {v2, v6}, Landroid/widget/TextView;->setTextSize(F)V

    .line 322
    const-string v6, "#111827"

    invoke-static {v6}, Lcom/hltz/classreminder/Shell$Palette;->color(Ljava/lang/String;)I

    move-result v6

    invoke-virtual {v2, v6}, Landroid/widget/TextView;->setTextColor(I)V

    .line 323
    invoke-virtual {v2, v8}, Landroid/widget/TextView;->setMaxLines(I)V

    .line 324
    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v9, 0x3f800000    # 1.0f

    invoke-direct {v6, v5, v3, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 325
    const/16 v3, 0x8

    invoke-direct {p0, v3}, Lcom/hltz/classreminder/ChaoxingActivity;->dp(I)I

    move-result v9

    iput v9, v6, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 326
    invoke-virtual {v1, v2, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 328
    new-instance v2, Landroid/widget/TextView;

    invoke-direct {v2, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 329
    const-string v6, "\u5220\u9664"

    invoke-virtual {v2, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 330
    const/high16 v6, 0x41300000    # 11.0f

    invoke-virtual {v2, v6}, Landroid/widget/TextView;->setTextSize(F)V

    .line 331
    const-string v9, "#DC2626"

    invoke-static {v9}, Lcom/hltz/classreminder/Shell$Palette;->color(Ljava/lang/String;)I

    move-result v10

    invoke-virtual {v2, v10}, Landroid/widget/TextView;->setTextColor(I)V

    .line 332
    invoke-direct {p0, v3}, Lcom/hltz/classreminder/ChaoxingActivity;->dp(I)I

    move-result v3

    invoke-direct {p0, v8}, Lcom/hltz/classreminder/ChaoxingActivity;->dp(I)I

    move-result v10

    invoke-direct {p0, v8}, Lcom/hltz/classreminder/ChaoxingActivity;->dp(I)I

    move-result v11

    invoke-direct {p0, v8}, Lcom/hltz/classreminder/ChaoxingActivity;->dp(I)I

    move-result v12

    invoke-virtual {v2, v3, v10, v11, v12}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 333
    new-instance v3, Lcom/hltz/classreminder/ChaoxingActivity$$ExternalSyntheticLambda2;

    invoke-direct {v3, p0, p1}, Lcom/hltz/classreminder/ChaoxingActivity$$ExternalSyntheticLambda2;-><init>(Lcom/hltz/classreminder/ChaoxingActivity;Lcom/hltz/classreminder/Assignment;)V

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 334
    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 336
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 339
    new-instance v1, Landroid/widget/TextView;

    invoke-direct {v1, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 340
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v3, p1, Lcom/hltz/classreminder/Assignment;->course:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "\u3000"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v3, p1, Lcom/hltz/classreminder/Assignment;->time:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 341
    invoke-virtual {v1, v7}, Landroid/widget/TextView;->setTextSize(F)V

    .line 342
    const-string v2, "#625B71"

    invoke-static {v2}, Lcom/hltz/classreminder/Shell$Palette;->color(Ljava/lang/String;)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 343
    invoke-direct {p0, v8}, Lcom/hltz/classreminder/ChaoxingActivity;->dp(I)I

    move-result v2

    invoke-direct {p0, v4}, Lcom/hltz/classreminder/ChaoxingActivity;->dp(I)I

    move-result v3

    invoke-virtual {v1, v2, v3, v5, v5}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 344
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 347
    invoke-virtual {p1}, Lcom/hltz/classreminder/Assignment;->isDone()Z

    move-result v1

    if-eqz v1, :cond_2

    iget-object v1, p1, Lcom/hltz/classreminder/Assignment;->score:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_2

    .line 348
    new-instance v1, Landroid/widget/TextView;

    invoke-direct {v1, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 349
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u5f97\u5206\uff1a"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object p1, p1, Lcom/hltz/classreminder/Assignment;->score:Ljava/lang/String;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 350
    const/high16 p1, 0x41400000    # 12.0f

    invoke-virtual {v1, p1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 351
    const-string p1, "#16A34A"

    invoke-static {p1}, Lcom/hltz/classreminder/Shell$Palette;->color(Ljava/lang/String;)I

    move-result p1

    invoke-virtual {v1, p1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 352
    invoke-direct {p0, v8}, Lcom/hltz/classreminder/ChaoxingActivity;->dp(I)I

    move-result p1

    invoke-direct {p0, v8}, Lcom/hltz/classreminder/ChaoxingActivity;->dp(I)I

    move-result v2

    invoke-virtual {v1, p1, v2, v5, v5}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 353
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    goto :goto_2

    .line 354
    :cond_2
    invoke-virtual {p1}, Lcom/hltz/classreminder/Assignment;->isBack()Z

    move-result v1

    if-eqz v1, :cond_3

    iget-object v1, p1, Lcom/hltz/classreminder/Assignment;->reason:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_3

    .line 355
    new-instance v1, Landroid/widget/TextView;

    invoke-direct {v1, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 356
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u6253\u56de\u7406\u7531\uff1a"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object p1, p1, Lcom/hltz/classreminder/Assignment;->reason:Ljava/lang/String;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 357
    invoke-virtual {v1, v6}, Landroid/widget/TextView;->setTextSize(F)V

    .line 358
    invoke-static {v9}, Lcom/hltz/classreminder/Shell$Palette;->color(Ljava/lang/String;)I

    move-result p1

    invoke-virtual {v1, p1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 359
    invoke-direct {p0, v8}, Lcom/hltz/classreminder/ChaoxingActivity;->dp(I)I

    move-result p1

    invoke-direct {p0, v8}, Lcom/hltz/classreminder/ChaoxingActivity;->dp(I)I

    move-result v2

    invoke-virtual {v1, p1, v2, v5, v5}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 360
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    goto :goto_3

    .line 354
    :cond_3
    :goto_2
    nop

    .line 363
    :goto_3
    return-object v0
.end method

.method private buildUi()Landroid/view/View;
    .locals 16

    .line 56
    move-object/from16 v0, p0

    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 57
    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 58
    const-string v3, "#FFF8FF"

    invoke-static {v3}, Lcom/hltz/classreminder/Shell$Palette;->color(Ljava/lang/String;)I

    move-result v3

    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    .line 61
    new-instance v3, Landroid/widget/LinearLayout;

    invoke-direct {v3, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 62
    const/4 v4, 0x0

    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 63
    const/16 v5, 0x10

    invoke-virtual {v3, v5}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 64
    const-string v6, "#6750A4"

    invoke-static {v6}, Lcom/hltz/classreminder/Shell$Palette;->color(Ljava/lang/String;)I

    move-result v6

    invoke-virtual {v3, v6}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    .line 65
    const/16 v6, 0xa

    invoke-direct {v0, v6}, Lcom/hltz/classreminder/ChaoxingActivity;->dp(I)I

    move-result v7

    invoke-direct {v0, v6}, Lcom/hltz/classreminder/ChaoxingActivity;->dp(I)I

    move-result v8

    invoke-direct {v0, v6}, Lcom/hltz/classreminder/ChaoxingActivity;->dp(I)I

    move-result v9

    invoke-direct {v0, v6}, Lcom/hltz/classreminder/ChaoxingActivity;->dp(I)I

    move-result v10

    invoke-virtual {v3, v7, v8, v9, v10}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 67
    new-instance v7, Landroid/widget/TextView;

    invoke-direct {v7, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 68
    const-string v8, "\u2039 \u8fd4\u56de"

    invoke-virtual {v7, v8}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 69
    const/4 v8, -0x1

    invoke-virtual {v7, v8}, Landroid/widget/TextView;->setTextColor(I)V

    .line 70
    const/high16 v9, 0x41600000    # 14.0f

    invoke-virtual {v7, v9}, Landroid/widget/TextView;->setTextSize(F)V

    .line 71
    const/4 v9, 0x4

    invoke-direct {v0, v9}, Lcom/hltz/classreminder/ChaoxingActivity;->dp(I)I

    move-result v10

    invoke-direct {v0, v6}, Lcom/hltz/classreminder/ChaoxingActivity;->dp(I)I

    move-result v11

    invoke-direct {v0, v9}, Lcom/hltz/classreminder/ChaoxingActivity;->dp(I)I

    move-result v12

    invoke-virtual {v7, v4, v10, v11, v12}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 72
    new-instance v10, Lcom/hltz/classreminder/ChaoxingActivity$$ExternalSyntheticLambda3;

    invoke-direct {v10, v0}, Lcom/hltz/classreminder/ChaoxingActivity$$ExternalSyntheticLambda3;-><init>(Lcom/hltz/classreminder/ChaoxingActivity;)V

    invoke-virtual {v7, v10}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 73
    invoke-virtual {v3, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 75
    new-instance v7, Landroid/widget/TextView;

    invoke-direct {v7, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 76
    const-string v10, "\u5b66\u4e60\u901a\u4f5c\u4e1a"

    invoke-virtual {v7, v10}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 77
    invoke-virtual {v7, v8}, Landroid/widget/TextView;->setTextColor(I)V

    .line 78
    const/high16 v10, 0x41800000    # 16.0f

    invoke-virtual {v7, v10}, Landroid/widget/TextView;->setTextSize(F)V

    .line 79
    new-instance v10, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v11, -0x2

    const/high16 v12, 0x3f800000    # 1.0f

    invoke-direct {v10, v4, v11, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v3, v7, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 81
    new-instance v7, Landroid/widget/Button;

    invoke-direct {v7, v0}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    iput-object v7, v0, Lcom/hltz/classreminder/ChaoxingActivity;->btnRefresh:Landroid/widget/Button;

    .line 82
    iget-object v7, v0, Lcom/hltz/classreminder/ChaoxingActivity;->btnRefresh:Landroid/widget/Button;

    const-string v10, "\u5237\u65b0"

    invoke-virtual {v7, v10}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 83
    iget-object v7, v0, Lcom/hltz/classreminder/ChaoxingActivity;->btnRefresh:Landroid/widget/Button;

    invoke-virtual {v7, v4}, Landroid/widget/Button;->setAllCaps(Z)V

    .line 84
    iget-object v7, v0, Lcom/hltz/classreminder/ChaoxingActivity;->btnRefresh:Landroid/widget/Button;

    const/high16 v10, 0x41400000    # 12.0f

    invoke-virtual {v7, v10}, Landroid/widget/Button;->setTextSize(F)V

    .line 85
    iget-object v7, v0, Lcom/hltz/classreminder/ChaoxingActivity;->btnRefresh:Landroid/widget/Button;

    invoke-virtual {v7, v8}, Landroid/widget/Button;->setTextColor(I)V

    .line 86
    iget-object v7, v0, Lcom/hltz/classreminder/ChaoxingActivity;->btnRefresh:Landroid/widget/Button;

    const/16 v13, 0x8

    invoke-direct {v0, v13}, Lcom/hltz/classreminder/ChaoxingActivity;->dp(I)I

    move-result v14

    const-string v15, "#4F378B"

    invoke-direct {v0, v15, v14}, Lcom/hltz/classreminder/ChaoxingActivity;->roundRect(Ljava/lang/String;I)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v14

    invoke-virtual {v7, v14}, Landroid/widget/Button;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 87
    iget-object v7, v0, Lcom/hltz/classreminder/ChaoxingActivity;->btnRefresh:Landroid/widget/Button;

    const/16 v14, 0xc

    invoke-direct {v0, v14}, Lcom/hltz/classreminder/ChaoxingActivity;->dp(I)I

    move-result v15

    const/4 v5, 0x2

    invoke-direct {v0, v5}, Lcom/hltz/classreminder/ChaoxingActivity;->dp(I)I

    move-result v2

    invoke-direct {v0, v14}, Lcom/hltz/classreminder/ChaoxingActivity;->dp(I)I

    move-result v12

    invoke-direct {v0, v5}, Lcom/hltz/classreminder/ChaoxingActivity;->dp(I)I

    move-result v13

    invoke-virtual {v7, v15, v2, v12, v13}, Landroid/widget/Button;->setPadding(IIII)V

    .line 88
    iget-object v2, v0, Lcom/hltz/classreminder/ChaoxingActivity;->btnRefresh:Landroid/widget/Button;

    new-instance v7, Lcom/hltz/classreminder/ChaoxingActivity$$ExternalSyntheticLambda4;

    invoke-direct {v7, v0}, Lcom/hltz/classreminder/ChaoxingActivity$$ExternalSyntheticLambda4;-><init>(Lcom/hltz/classreminder/ChaoxingActivity;)V

    invoke-virtual {v2, v7}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 91
    iget-object v2, v0, Lcom/hltz/classreminder/ChaoxingActivity;->btnRefresh:Landroid/widget/Button;

    invoke-virtual {v3, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 93
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v2, v8, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v3, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 96
    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 97
    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 98
    invoke-direct {v0, v6}, Lcom/hltz/classreminder/ChaoxingActivity;->dp(I)I

    move-result v3

    invoke-direct {v0, v6}, Lcom/hltz/classreminder/ChaoxingActivity;->dp(I)I

    move-result v7

    invoke-direct {v0, v6}, Lcom/hltz/classreminder/ChaoxingActivity;->dp(I)I

    move-result v12

    invoke-direct {v0, v9}, Lcom/hltz/classreminder/ChaoxingActivity;->dp(I)I

    move-result v9

    invoke-virtual {v2, v3, v7, v12, v9}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 99
    move v3, v4

    :goto_0
    sget-object v7, Lcom/hltz/classreminder/ChaoxingActivity;->FILTERS:[Ljava/lang/String;

    array-length v7, v7

    const/4 v9, 0x6

    if-ge v3, v7, :cond_0

    .line 100
    sget-object v7, Lcom/hltz/classreminder/ChaoxingActivity;->FILTERS:[Ljava/lang/String;

    aget-object v7, v7, v3

    .line 101
    new-instance v12, Landroid/widget/TextView;

    invoke-direct {v12, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 102
    invoke-virtual {v12, v7}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 103
    invoke-virtual {v12, v10}, Landroid/widget/TextView;->setTextSize(F)V

    .line 104
    invoke-direct {v0, v14}, Lcom/hltz/classreminder/ChaoxingActivity;->dp(I)I

    move-result v13

    invoke-direct {v0, v9}, Lcom/hltz/classreminder/ChaoxingActivity;->dp(I)I

    move-result v15

    invoke-direct {v0, v14}, Lcom/hltz/classreminder/ChaoxingActivity;->dp(I)I

    move-result v10

    invoke-direct {v0, v9}, Lcom/hltz/classreminder/ChaoxingActivity;->dp(I)I

    move-result v9

    invoke-virtual {v12, v13, v15, v10, v9}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 105
    new-instance v9, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v9, v11, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 106
    const/16 v10, 0x8

    invoke-direct {v0, v10}, Lcom/hltz/classreminder/ChaoxingActivity;->dp(I)I

    move-result v13

    iput v13, v9, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 107
    invoke-virtual {v2, v12, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 108
    iget-object v9, v0, Lcom/hltz/classreminder/ChaoxingActivity;->filterBtns:[Landroid/widget/TextView;

    aput-object v12, v9, v3

    .line 109
    new-instance v9, Lcom/hltz/classreminder/ChaoxingActivity$$ExternalSyntheticLambda5;

    invoke-direct {v9, v0, v7}, Lcom/hltz/classreminder/ChaoxingActivity$$ExternalSyntheticLambda5;-><init>(Lcom/hltz/classreminder/ChaoxingActivity;Ljava/lang/String;)V

    invoke-virtual {v12, v9}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 99
    add-int/lit8 v3, v3, 0x1

    const/high16 v10, 0x41400000    # 12.0f

    goto :goto_0

    .line 115
    :cond_0
    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 117
    new-instance v2, Landroid/widget/TextView;

    invoke-direct {v2, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v2, v0, Lcom/hltz/classreminder/ChaoxingActivity;->tvStatus:Landroid/widget/TextView;

    .line 118
    iget-object v2, v0, Lcom/hltz/classreminder/ChaoxingActivity;->tvStatus:Landroid/widget/TextView;

    const/high16 v3, 0x41300000    # 11.0f

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTextSize(F)V

    .line 119
    iget-object v2, v0, Lcom/hltz/classreminder/ChaoxingActivity;->tvStatus:Landroid/widget/TextView;

    const-string v7, "#625B71"

    invoke-static {v7}, Lcom/hltz/classreminder/Shell$Palette;->color(Ljava/lang/String;)I

    move-result v7

    invoke-virtual {v2, v7}, Landroid/widget/TextView;->setTextColor(I)V

    .line 120
    iget-object v2, v0, Lcom/hltz/classreminder/ChaoxingActivity;->tvStatus:Landroid/widget/TextView;

    const/16 v7, 0xe

    invoke-direct {v0, v7}, Lcom/hltz/classreminder/ChaoxingActivity;->dp(I)I

    move-result v10

    invoke-direct {v0, v5}, Lcom/hltz/classreminder/ChaoxingActivity;->dp(I)I

    move-result v12

    invoke-direct {v0, v7}, Lcom/hltz/classreminder/ChaoxingActivity;->dp(I)I

    move-result v13

    invoke-direct {v0, v5}, Lcom/hltz/classreminder/ChaoxingActivity;->dp(I)I

    move-result v14

    invoke-virtual {v2, v10, v12, v13, v14}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 121
    iget-object v2, v0, Lcom/hltz/classreminder/ChaoxingActivity;->tvStatus:Landroid/widget/TextView;

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 123
    new-instance v2, Landroid/widget/TextView;

    invoke-direct {v2, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v2, v0, Lcom/hltz/classreminder/ChaoxingActivity;->tvCount:Landroid/widget/TextView;

    .line 124
    iget-object v2, v0, Lcom/hltz/classreminder/ChaoxingActivity;->tvCount:Landroid/widget/TextView;

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTextSize(F)V

    .line 125
    iget-object v2, v0, Lcom/hltz/classreminder/ChaoxingActivity;->tvCount:Landroid/widget/TextView;

    const-string v3, "#6750A4"

    invoke-static {v3}, Lcom/hltz/classreminder/Shell$Palette;->color(Ljava/lang/String;)I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 126
    iget-object v2, v0, Lcom/hltz/classreminder/ChaoxingActivity;->tvCount:Landroid/widget/TextView;

    invoke-direct {v0, v7}, Lcom/hltz/classreminder/ChaoxingActivity;->dp(I)I

    move-result v3

    invoke-direct {v0, v5}, Lcom/hltz/classreminder/ChaoxingActivity;->dp(I)I

    move-result v5

    invoke-direct {v0, v7}, Lcom/hltz/classreminder/ChaoxingActivity;->dp(I)I

    move-result v7

    invoke-direct {v0, v9}, Lcom/hltz/classreminder/ChaoxingActivity;->dp(I)I

    move-result v9

    invoke-virtual {v2, v3, v5, v7, v9}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 127
    iget-object v2, v0, Lcom/hltz/classreminder/ChaoxingActivity;->tvCount:Landroid/widget/TextView;

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 129
    new-instance v2, Landroid/widget/ScrollView;

    invoke-direct {v2, v0}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 130
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v5, 0x3f800000    # 1.0f

    invoke-direct {v3, v8, v4, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 131
    new-instance v5, Landroid/widget/LinearLayout;

    invoke-direct {v5, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v5, v0, Lcom/hltz/classreminder/ChaoxingActivity;->listContainer:Landroid/widget/LinearLayout;

    .line 132
    iget-object v5, v0, Lcom/hltz/classreminder/ChaoxingActivity;->listContainer:Landroid/widget/LinearLayout;

    const/4 v7, 0x1

    invoke-virtual {v5, v7}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 133
    iget-object v5, v0, Lcom/hltz/classreminder/ChaoxingActivity;->listContainer:Landroid/widget/LinearLayout;

    invoke-direct {v0, v6}, Lcom/hltz/classreminder/ChaoxingActivity;->dp(I)I

    move-result v7

    invoke-direct {v0, v6}, Lcom/hltz/classreminder/ChaoxingActivity;->dp(I)I

    move-result v6

    const/16 v9, 0x10

    invoke-direct {v0, v9}, Lcom/hltz/classreminder/ChaoxingActivity;->dp(I)I

    move-result v9

    invoke-virtual {v5, v7, v4, v6, v9}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 134
    iget-object v4, v0, Lcom/hltz/classreminder/ChaoxingActivity;->listContainer:Landroid/widget/LinearLayout;

    new-instance v5, Landroid/view/ViewGroup$LayoutParams;

    invoke-direct {v5, v8, v11}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v4, v5}, Landroid/widget/ScrollView;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 135
    invoke-virtual {v1, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 137
    invoke-direct/range {p0 .. p0}, Lcom/hltz/classreminder/ChaoxingActivity;->updateFilterButtons()V

    .line 138
    return-object v1
.end method

.method private confirmDelete(Lcom/hltz/classreminder/Assignment;)V
    .locals 2

    .line 391
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 392
    const-string v1, "\u5220\u9664\u8fd9\u6761\u8bb0\u5f55"

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 393
    const-string v1, "\u53ea\u4f1a\u4ece\u672c App \u5217\u8868\u91cc\u9690\u85cf\uff0c\u4e0d\u4f1a\u5f71\u54cd\u5b66\u4e60\u901a\u91cc\u7684\u6570\u636e\u3002"

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v1, Lcom/hltz/classreminder/ChaoxingActivity$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0, p1}, Lcom/hltz/classreminder/ChaoxingActivity$$ExternalSyntheticLambda0;-><init>(Lcom/hltz/classreminder/ChaoxingActivity;Lcom/hltz/classreminder/Assignment;)V

    .line 394
    const-string p1, "\u5220\u9664"

    invoke-virtual {v0, p1, v1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 401
    const-string v0, "\u53d6\u6d88"

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 402
    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 403
    return-void
.end method

.method private dp(I)I
    .locals 1

    .line 164
    int-to-float p1, p1

    invoke-virtual {p0}, Lcom/hltz/classreminder/ChaoxingActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr p1, v0

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    return p1
.end method

.method private loadHidden()V
    .locals 5

    .line 170
    const-string v0, "cx_hidden"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Lcom/hltz/classreminder/ChaoxingActivity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 171
    const-string v2, "ids"

    const-string v3, ""

    invoke-interface {v0, v2, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 172
    iget-object v2, p0, Lcom/hltz/classreminder/ChaoxingActivity;->hidden:Ljava/util/Set;

    invoke-interface {v2}, Ljava/util/Set;->clear()V

    .line 173
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_1

    .line 174
    const-string v2, ","

    invoke-virtual {v0, v2}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    array-length v2, v0

    :goto_0
    if-ge v1, v2, :cond_1

    aget-object v3, v0, v1

    .line 175
    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_0

    iget-object v4, p0, Lcom/hltz/classreminder/ChaoxingActivity;->hidden:Ljava/util/Set;

    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v4, v3}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 174
    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 178
    :cond_1
    return-void
.end method

.method private renderList()V
    .locals 7

    .line 256
    iget-object v0, p0, Lcom/hltz/classreminder/ChaoxingActivity;->listContainer:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 258
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 259
    iget-object v1, p0, Lcom/hltz/classreminder/ChaoxingActivity;->all:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_5

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/hltz/classreminder/Assignment;

    .line 260
    const-string v3, "\u5168\u90e8"

    iget-object v4, p0, Lcom/hltz/classreminder/ChaoxingActivity;->filter:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    .line 261
    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 262
    :cond_0
    const-string v3, "\u672a\u5b8c\u6210"

    iget-object v4, p0, Lcom/hltz/classreminder/ChaoxingActivity;->filter:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_2

    invoke-virtual {v2}, Lcom/hltz/classreminder/Assignment;->isTodo()Z

    move-result v3

    if-nez v3, :cond_1

    iget-object v3, v2, Lcom/hltz/classreminder/Assignment;->status:Ljava/lang/String;

    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_2

    .line 263
    :cond_1
    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 264
    :cond_2
    const-string v3, "\u5df2\u5b8c\u6210"

    iget-object v4, p0, Lcom/hltz/classreminder/ChaoxingActivity;->filter:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_3

    invoke-virtual {v2}, Lcom/hltz/classreminder/Assignment;->isDone()Z

    move-result v3

    if-eqz v3, :cond_3

    .line 265
    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 266
    :cond_3
    const-string v3, "\u5df2\u6253\u56de"

    iget-object v4, p0, Lcom/hltz/classreminder/ChaoxingActivity;->filter:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_4

    invoke-virtual {v2}, Lcom/hltz/classreminder/Assignment;->isBack()Z

    move-result v3

    if-eqz v3, :cond_4

    .line 267
    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 269
    :cond_4
    :goto_1
    goto :goto_0

    .line 271
    :cond_5
    nop

    .line 272
    iget-object v1, p0, Lcom/hltz/classreminder/ChaoxingActivity;->all:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    const/4 v2, 0x0

    move v3, v2

    move v4, v3

    :goto_2
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_8

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/hltz/classreminder/Assignment;

    .line 273
    invoke-virtual {v5}, Lcom/hltz/classreminder/Assignment;->isBack()Z

    move-result v6

    if-eqz v6, :cond_6

    add-int/lit8 v4, v4, 0x1

    goto :goto_3

    .line 274
    :cond_6
    invoke-virtual {v5}, Lcom/hltz/classreminder/Assignment;->isDone()Z

    move-result v5

    if-eqz v5, :cond_7

    add-int/lit8 v3, v3, 0x1

    goto :goto_3

    .line 275
    :cond_7
    add-int/lit8 v2, v2, 0x1

    .line 276
    :goto_3
    goto :goto_2

    .line 277
    :cond_8
    iget-object v1, p0, Lcom/hltz/classreminder/ChaoxingActivity;->tvCount:Landroid/widget/TextView;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "\u5171 "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    iget-object v6, p0, Lcom/hltz/classreminder/ChaoxingActivity;->all:Ljava/util/List;

    invoke-interface {v6}, Ljava/util/List;->size()I

    move-result v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, " \u6761 \u00b7 \u672a\u5b8c\u6210 "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v5, " \u00b7 \u5df2\u5b8c\u6210 "

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " \u00b7 \u5df2\u6253\u56de "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "\u3000\uff08\u5f53\u524d\u663e\u793a "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    .line 279
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " \u6761\uff09"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 277
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 281
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_9

    .line 282
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 283
    const-string v1, "\u6ca1\u6709\u7b26\u5408\u6761\u4ef6\u7684\u4f5c\u4e1a"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 284
    const/high16 v1, 0x41400000    # 12.0f

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 285
    const-string v1, "#9CA3AF"

    invoke-static {v1}, Lcom/hltz/classreminder/Shell$Palette;->color(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 286
    const/4 v1, 0x4

    invoke-direct {p0, v1}, Lcom/hltz/classreminder/ChaoxingActivity;->dp(I)I

    move-result v2

    const/16 v3, 0x14

    invoke-direct {p0, v3}, Lcom/hltz/classreminder/ChaoxingActivity;->dp(I)I

    move-result v4

    invoke-direct {p0, v1}, Lcom/hltz/classreminder/ChaoxingActivity;->dp(I)I

    move-result v1

    invoke-direct {p0, v3}, Lcom/hltz/classreminder/ChaoxingActivity;->dp(I)I

    move-result v3

    invoke-virtual {v0, v2, v4, v1, v3}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 287
    iget-object v1, p0, Lcom/hltz/classreminder/ChaoxingActivity;->listContainer:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 288
    return-void

    .line 291
    :cond_9
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_4
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_a

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/hltz/classreminder/Assignment;

    .line 292
    iget-object v2, p0, Lcom/hltz/classreminder/ChaoxingActivity;->listContainer:Landroid/widget/LinearLayout;

    invoke-direct {p0, v1}, Lcom/hltz/classreminder/ChaoxingActivity;->buildItem(Lcom/hltz/classreminder/Assignment;)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v2, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 293
    goto :goto_4

    .line 294
    :cond_a
    return-void
.end method

.method private roundRect(Ljava/lang/String;I)Landroid/graphics/drawable/GradientDrawable;
    .locals 1

    .line 150
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 151
    invoke-static {p1}, Lcom/hltz/classreminder/Shell$Palette;->color(Ljava/lang/String;)I

    move-result p1

    invoke-virtual {v0, p1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 152
    int-to-float p1, p2

    invoke-virtual {v0, p1}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 153
    return-object v0
.end method

.method private roundRectInt(II)Landroid/graphics/drawable/GradientDrawable;
    .locals 1

    .line 157
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 158
    invoke-virtual {v0, p1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 159
    int-to-float p1, p2

    invoke-virtual {v0, p1}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 160
    return-object v0
.end method

.method private saveHidden()V
    .locals 4

    .line 181
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 182
    iget-object v1, p0, Lcom/hltz/classreminder/ChaoxingActivity;->hidden:Ljava/util/Set;

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 183
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v3

    if-lez v3, :cond_0

    const-string v3, ","

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 184
    :cond_0
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 185
    goto :goto_0

    .line 186
    :cond_1
    const-string v1, "cx_hidden"

    const/4 v2, 0x0

    invoke-virtual {p0, v1, v2}, Lcom/hltz/classreminder/ChaoxingActivity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v2, "ids"

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {v1, v2, v0}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 187
    return-void
.end method

.method private showDetail(Lcom/hltz/classreminder/Assignment;)V
    .locals 5

    .line 376
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 377
    const-string v1, "\u8bfe\u7a0b\uff1a"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p1, Lcom/hltz/classreminder/Assignment;->course:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    const-string v3, "-"

    if-eqz v2, :cond_0

    move-object v2, v3

    goto :goto_0

    :cond_0
    iget-object v2, p1, Lcom/hltz/classreminder/Assignment;->course:Ljava/lang/String;

    :goto_0
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "\n"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 378
    const-string v1, "\u4f5c\u4e1a\uff1a"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v4, p1, Lcom/hltz/classreminder/Assignment;->title:Ljava/lang/String;

    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_1

    move-object v4, v3

    goto :goto_1

    :cond_1
    iget-object v4, p1, Lcom/hltz/classreminder/Assignment;->title:Ljava/lang/String;

    :goto_1
    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 379
    const-string v1, "\u901a\u77e5\u65f6\u95f4\uff1a"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v4, p1, Lcom/hltz/classreminder/Assignment;->time:Ljava/lang/String;

    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_2

    goto :goto_2

    :cond_2
    iget-object v3, p1, Lcom/hltz/classreminder/Assignment;->time:Ljava/lang/String;

    :goto_2
    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 380
    const-string v1, "\u72b6\u6001\uff1a"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v3, p1, Lcom/hltz/classreminder/Assignment;->status:Ljava/lang/String;

    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_3

    const-string v3, "\u68c0\u67e5\u4e2d"

    goto :goto_3

    :cond_3
    iget-object v3, p1, Lcom/hltz/classreminder/Assignment;->status:Ljava/lang/String;

    :goto_3
    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 381
    invoke-virtual {p1}, Lcom/hltz/classreminder/Assignment;->isDone()Z

    move-result v1

    if-eqz v1, :cond_4

    iget-object v1, p1, Lcom/hltz/classreminder/Assignment;->score:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_4

    const-string v1, "\u5f97\u5206\uff1a"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v3, p1, Lcom/hltz/classreminder/Assignment;->score:Ljava/lang/String;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 382
    :cond_4
    invoke-virtual {p1}, Lcom/hltz/classreminder/Assignment;->isBack()Z

    move-result v1

    if-eqz v1, :cond_5

    iget-object v1, p1, Lcom/hltz/classreminder/Assignment;->reason:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_5

    const-string v1, "\u6253\u56de\u7406\u7531\uff1a"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object p1, p1, Lcom/hltz/classreminder/Assignment;->reason:Ljava/lang/String;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 383
    :cond_5
    new-instance p1, Landroid/app/AlertDialog$Builder;

    invoke-direct {p1, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 384
    const-string v1, "\u4f5c\u4e1a\u8be6\u60c5"

    invoke-virtual {p1, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 385
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 386
    const-string v0, "\u597d"

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 387
    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 388
    return-void
.end method

.method final startLoad()V
    .locals 2

    .line 190
    iget-boolean v0, p0, Lcom/hltz/classreminder/ChaoxingActivity;->loading:Z

    if-eqz v0, :cond_0

    return-void

    .line 191
    :cond_0
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/hltz/classreminder/ChaoxingActivity;->loading:Z

    .line 192
    iget-object v0, p0, Lcom/hltz/classreminder/ChaoxingActivity;->btnRefresh:Landroid/widget/Button;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setEnabled(Z)V

    .line 193
    iget-object v0, p0, Lcom/hltz/classreminder/ChaoxingActivity;->tvStatus:Landroid/widget/TextView;

    const-string v1, "\u6b63\u5728\u767b\u5f55\u5b66\u4e60\u901a\u2026"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 195
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/hltz/classreminder/ChaoxingActivity$1;

    invoke-direct {v1, p0}, Lcom/hltz/classreminder/ChaoxingActivity$1;-><init>(Lcom/hltz/classreminder/ChaoxingActivity;)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 252
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 253
    return-void
.end method

.method private statusColor(Ljava/lang/String;)I
    .locals 1

    .line 367
    const-string v0, "\u5df2\u5b8c\u6210"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const-string p1, "#16A34A"

    invoke-static {p1}, Lcom/hltz/classreminder/Shell;->badge(Ljava/lang/String;)I

    move-result p1

    return p1

    .line 368
    :cond_0
    const-string v0, "\u5f85\u6279\u9605"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    const-string p1, "#6750A4"

    invoke-static {p1}, Lcom/hltz/classreminder/Shell;->badge(Ljava/lang/String;)I

    move-result p1

    return p1

    .line 369
    :cond_1
    const-string v0, "\u5df2\u6253\u56de"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    const-string p1, "#DC2626"

    invoke-static {p1}, Lcom/hltz/classreminder/Shell;->badge(Ljava/lang/String;)I

    move-result p1

    return p1

    .line 370
    :cond_2
    const-string v0, "\u672a\u5b8c\u6210"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    const-string p1, "#F59E0B"

    invoke-static {p1}, Lcom/hltz/classreminder/Shell;->badge(Ljava/lang/String;)I

    move-result p1

    return p1

    .line 371
    :cond_3
    const-string v0, "\u9700\u67e5\u770b"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_4

    const-string p1, "#625B71"

    invoke-static {p1}, Lcom/hltz/classreminder/Shell;->badge(Ljava/lang/String;)I

    move-result p1

    return p1

    .line 372
    :cond_4
    const-string p1, "#9CA3AF"

    invoke-static {p1}, Lcom/hltz/classreminder/Shell;->badge(Ljava/lang/String;)I

    move-result p1

    return p1
.end method

.method private updateFilterButtons()V
    .locals 5

    .line 142
    const/4 v0, 0x0

    :goto_0
    sget-object v1, Lcom/hltz/classreminder/ChaoxingActivity;->FILTERS:[Ljava/lang/String;

    array-length v1, v1

    if-ge v0, v1, :cond_2

    .line 143
    sget-object v1, Lcom/hltz/classreminder/ChaoxingActivity;->FILTERS:[Ljava/lang/String;

    aget-object v1, v1, v0

    iget-object v2, p0, Lcom/hltz/classreminder/ChaoxingActivity;->filter:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    .line 144
    iget-object v2, p0, Lcom/hltz/classreminder/ChaoxingActivity;->filterBtns:[Landroid/widget/TextView;

    aget-object v2, v2, v0

    if-eqz v1, :cond_0

    const-string v3, "#6750A4"

    goto :goto_1

    :cond_0
    const-string v3, "#FFFFFF"

    :goto_1
    const/16 v4, 0xe

    invoke-direct {p0, v4}, Lcom/hltz/classreminder/ChaoxingActivity;->dp(I)I

    move-result v4

    invoke-direct {p0, v3, v4}, Lcom/hltz/classreminder/ChaoxingActivity;->roundRect(Ljava/lang/String;I)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 145
    iget-object v2, p0, Lcom/hltz/classreminder/ChaoxingActivity;->filterBtns:[Landroid/widget/TextView;

    aget-object v2, v2, v0

    if-eqz v1, :cond_1

    const/4 v1, -0x1

    goto :goto_2

    :cond_1
    const-string v1, "#49454F"

    invoke-static {v1}, Lcom/hltz/classreminder/Shell$Palette;->color(Ljava/lang/String;)I

    move-result v1

    :goto_2
    invoke-virtual {v2, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 142
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 147
    :cond_2
    return-void
.end method


# virtual methods
.method synthetic lambda$buildItem$3$com-hltz-classreminder-ChaoxingActivity(Lcom/hltz/classreminder/Assignment;Landroid/view/View;)V
    .locals 0

    .line 304
    invoke-direct {p0, p1}, Lcom/hltz/classreminder/ChaoxingActivity;->showDetail(Lcom/hltz/classreminder/Assignment;)V

    return-void
.end method

.method synthetic lambda$buildItem$4$com-hltz-classreminder-ChaoxingActivity(Lcom/hltz/classreminder/Assignment;Landroid/view/View;)V
    .locals 0

    .line 333
    invoke-direct {p0, p1}, Lcom/hltz/classreminder/ChaoxingActivity;->confirmDelete(Lcom/hltz/classreminder/Assignment;)V

    return-void
.end method

.method synthetic lambda$buildUi$0$com-hltz-classreminder-ChaoxingActivity(Landroid/view/View;)V
    .locals 0

    .line 72
    invoke-virtual {p0}, Lcom/hltz/classreminder/ChaoxingActivity;->finish()V

    return-void
.end method

.method synthetic lambda$buildUi$1$com-hltz-classreminder-ChaoxingActivity(Landroid/view/View;)V
    .locals 0

    .line 89
    iget-boolean p1, p0, Lcom/hltz/classreminder/ChaoxingActivity;->loading:Z

    if-nez p1, :cond_0

    invoke-static {p0}, Lcom/hltz/classreminder/StudyLogin;->prompt(Lcom/hltz/classreminder/ChaoxingActivity;)V

    .line 90
    :cond_0
    return-void
.end method

.method synthetic lambda$buildUi$2$com-hltz-classreminder-ChaoxingActivity(Ljava/lang/String;Landroid/view/View;)V
    .locals 0

    .line 110
    iput-object p1, p0, Lcom/hltz/classreminder/ChaoxingActivity;->filter:Ljava/lang/String;

    .line 111
    invoke-direct {p0}, Lcom/hltz/classreminder/ChaoxingActivity;->updateFilterButtons()V

    .line 112
    invoke-direct {p0}, Lcom/hltz/classreminder/ChaoxingActivity;->renderList()V

    .line 113
    return-void
.end method

.method synthetic lambda$confirmDelete$5$com-hltz-classreminder-ChaoxingActivity(Lcom/hltz/classreminder/Assignment;Landroid/content/DialogInterface;I)V
    .locals 0

    .line 395
    iget-object p2, p0, Lcom/hltz/classreminder/ChaoxingActivity;->hidden:Ljava/util/Set;

    iget-object p3, p1, Lcom/hltz/classreminder/Assignment;->idCode:Ljava/lang/String;

    invoke-interface {p2, p3}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 396
    invoke-direct {p0}, Lcom/hltz/classreminder/ChaoxingActivity;->saveHidden()V

    .line 397
    iget-object p2, p0, Lcom/hltz/classreminder/ChaoxingActivity;->all:Ljava/util/List;

    invoke-interface {p2, p1}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    .line 398
    invoke-direct {p0}, Lcom/hltz/classreminder/ChaoxingActivity;->renderList()V

    .line 399
    const-string p1, "\u5df2\u4ece\u5217\u8868\u79fb\u9664"

    const/4 p2, 0x0

    invoke-static {p0, p1, p2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 400
    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 0

    .line 47
    invoke-static {p0}, Lcom/hltz/classreminder/Shell;->applyTheme(Landroid/app/Activity;)V
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 48
    invoke-direct {p0}, Lcom/hltz/classreminder/ChaoxingActivity;->loadHidden()V

    .line 49
    invoke-direct {p0}, Lcom/hltz/classreminder/ChaoxingActivity;->buildUi()Landroid/view/View;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/hltz/classreminder/Shell;->queryPage(Landroid/app/Activity;Landroid/view/View;)V
    invoke-virtual {p0, p1}, Lcom/hltz/classreminder/ChaoxingActivity;->setContentView(Landroid/view/View;)V

    .line 50
    invoke-static {p0}, Lcom/hltz/classreminder/StudyLogin;->prompt(Lcom/hltz/classreminder/ChaoxingActivity;)V

    .line 51
    return-void
.end method



