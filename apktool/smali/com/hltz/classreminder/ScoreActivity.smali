.class public Lcom/hltz/classreminder/ScoreActivity;
.super Landroid/app/Activity;
.source "ScoreActivity.java"


# instance fields
.field private btnExport:Landroid/widget/Button;

.field private btnQuery:Landroid/widget/Button;

.field private listContainer:Landroid/widget/LinearLayout;

.field termFilter:Lcom/hltz/classreminder/ScoreFilter;

.field final scores:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/hltz/classreminder/Score;",
            ">;"
        }
    .end annotation
.end field

.field private store:Lcom/hltz/classreminder/Store;

.field private tvStatus:Landroid/widget/TextView;

.field private tvSummary:Landroid/widget/TextView;

.field private final ui:Landroid/os/Handler;


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 28
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    .line 34
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/hltz/classreminder/ScoreActivity;->scores:Ljava/util/List;

    .line 35
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/hltz/classreminder/ScoreActivity;->ui:Landroid/os/Handler;

    return-void
.end method

.method static synthetic access$000(Lcom/hltz/classreminder/ScoreActivity;Ljava/lang/String;)V
    .locals 0

    .line 28
    invoke-direct {p0, p1}, Lcom/hltz/classreminder/ScoreActivity;->setStatus(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$100(Lcom/hltz/classreminder/ScoreActivity;)Landroid/widget/Button;
    .locals 0

    .line 28
    iget-object p0, p0, Lcom/hltz/classreminder/ScoreActivity;->btnQuery:Landroid/widget/Button;

    return-object p0
.end method

.method static synthetic access$200(Lcom/hltz/classreminder/ScoreActivity;)Landroid/widget/Button;
    .locals 0

    .line 28
    iget-object p0, p0, Lcom/hltz/classreminder/ScoreActivity;->btnExport:Landroid/widget/Button;

    return-object p0
.end method

.method static synthetic access$300(Lcom/hltz/classreminder/ScoreActivity;)Landroid/widget/TextView;
    .locals 0

    .line 28
    iget-object p0, p0, Lcom/hltz/classreminder/ScoreActivity;->tvStatus:Landroid/widget/TextView;

    return-object p0
.end method

.method static synthetic access$400(Lcom/hltz/classreminder/ScoreActivity;)Ljava/util/List;
    .locals 0

    .line 28
    iget-object p0, p0, Lcom/hltz/classreminder/ScoreActivity;->scores:Ljava/util/List;

    return-object p0
.end method

.method static synthetic access$500(Lcom/hltz/classreminder/ScoreActivity;)V
    .locals 2
    iget-object v0, p0, Lcom/hltz/classreminder/ScoreActivity;->termFilter:Lcom/hltz/classreminder/ScoreFilter;
    iget-object v1, p0, Lcom/hltz/classreminder/ScoreActivity;->scores:Ljava/util/List;
    invoke-virtual {v0, v1}, Lcom/hltz/classreminder/ScoreFilter;->reset(Ljava/util/List;)V

    .line 28
    invoke-virtual {p0}, Lcom/hltz/classreminder/ScoreActivity;->renderList()V

    return-void
.end method

.method static synthetic access$600(Lcom/hltz/classreminder/ScoreActivity;)Landroid/widget/TextView;
    .locals 0

    .line 28
    iget-object p0, p0, Lcom/hltz/classreminder/ScoreActivity;->tvSummary:Landroid/widget/TextView;

    return-object p0
.end method

.method private borderRect(Ljava/lang/String;Ljava/lang/String;)Landroid/graphics/drawable/GradientDrawable;
    .locals 1

    .line 68
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 69
    invoke-direct {p0, p1}, Lcom/hltz/classreminder/ScoreActivity;->color(Ljava/lang/String;)I

    move-result p1

    invoke-virtual {v0, p1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 70
    const/16 p1, 0x8

    invoke-direct {p0, p1}, Lcom/hltz/classreminder/ScoreActivity;->dp(I)I

    move-result p1

    int-to-float p1, p1

    invoke-virtual {v0, p1}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 71
    const/4 p1, 0x1

    invoke-direct {p0, p1}, Lcom/hltz/classreminder/ScoreActivity;->dp(I)I

    move-result p1

    invoke-direct {p0, p2}, Lcom/hltz/classreminder/ScoreActivity;->color(Ljava/lang/String;)I

    move-result p2

    invoke-virtual {v0, p1, p2}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 72
    return-object v0
.end method

.method private buildUi()Landroid/view/View;
    .locals 16

    .line 76
    move-object/from16 v0, p0

    new-instance v1, Landroid/widget/ScrollView;

    invoke-direct {v1, v0}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 77
    const-string v2, "#FFF8FF"

    invoke-direct {v0, v2}, Lcom/hltz/classreminder/ScoreActivity;->color(Ljava/lang/String;)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/widget/ScrollView;->setBackgroundColor(I)V

    .line 78
    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Landroid/widget/ScrollView;->setFillViewport(Z)V

    .line 80
    new-instance v3, Landroid/widget/LinearLayout;

    invoke-direct {v3, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 81
    invoke-virtual {v3, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 82
    const/16 v4, 0xe

    invoke-direct {v0, v4}, Lcom/hltz/classreminder/ScoreActivity;->dp(I)I

    move-result v5

    invoke-direct {v0, v4}, Lcom/hltz/classreminder/ScoreActivity;->dp(I)I

    move-result v6

    invoke-direct {v0, v4}, Lcom/hltz/classreminder/ScoreActivity;->dp(I)I

    move-result v7

    const/16 v8, 0x14

    invoke-direct {v0, v8}, Lcom/hltz/classreminder/ScoreActivity;->dp(I)I

    move-result v8

    invoke-virtual {v3, v5, v6, v7, v8}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 83
    new-instance v5, Landroid/view/ViewGroup$LayoutParams;

    const/4 v6, -0x1

    const/4 v7, -0x2

    invoke-direct {v5, v6, v7}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v3, v5}, Landroid/widget/ScrollView;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 86
    new-instance v5, Landroid/widget/LinearLayout;

    invoke-direct {v5, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 87
    invoke-virtual {v5, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 88
    const/16 v8, 0x12

    invoke-direct {v0, v8}, Lcom/hltz/classreminder/ScoreActivity;->dp(I)I

    move-result v8

    const v9, -0xb0b91b

    const v10, -0x83c513

    invoke-direct {v0, v9, v10, v8}, Lcom/hltz/classreminder/ScoreActivity;->gradient(III)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v8

    invoke-virtual {v5, v8}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 89
    invoke-direct {v0, v4}, Lcom/hltz/classreminder/ScoreActivity;->dp(I)I

    move-result v8

    const/16 v9, 0xc

    invoke-direct {v0, v9}, Lcom/hltz/classreminder/ScoreActivity;->dp(I)I

    move-result v10

    invoke-direct {v0, v4}, Lcom/hltz/classreminder/ScoreActivity;->dp(I)I

    move-result v11

    invoke-direct {v0, v9}, Lcom/hltz/classreminder/ScoreActivity;->dp(I)I

    move-result v12

    invoke-virtual {v5, v8, v10, v11, v12}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 90
    const/4 v8, 0x5

    invoke-direct {v0, v8}, Lcom/hltz/classreminder/ScoreActivity;->dp(I)I

    move-result v8

    int-to-float v8, v8

    invoke-virtual {v5, v8}, Landroid/widget/LinearLayout;->setElevation(F)V

    .line 91
    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v8, v6, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 92
    const/16 v10, 0xa

    invoke-direct {v0, v10}, Lcom/hltz/classreminder/ScoreActivity;->dp(I)I

    move-result v11

    iput v11, v8, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 93
    invoke-virtual {v3, v5, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 95
    new-instance v8, Landroid/widget/LinearLayout;

    invoke-direct {v8, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 96
    const/4 v11, 0x0

    invoke-virtual {v8, v11}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 97
    const/16 v12, 0x10

    invoke-virtual {v8, v12}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 98
    new-instance v12, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v12, v6, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v5, v8, v12}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 100
    new-instance v5, Landroid/widget/TextView;

    invoke-direct {v5, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 101
    const-string v12, "\u2039 \u8fd4\u56de"

    invoke-virtual {v5, v12}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 102
    const/high16 v12, 0x41600000    # 14.0f

    invoke-virtual {v5, v12}, Landroid/widget/TextView;->setTextSize(F)V

    .line 103
    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setTextColor(I)V

    .line 104
    const/4 v13, 0x6

    invoke-direct {v0, v13}, Lcom/hltz/classreminder/ScoreActivity;->dp(I)I

    move-result v14

    invoke-direct {v0, v10}, Lcom/hltz/classreminder/ScoreActivity;->dp(I)I

    move-result v15

    invoke-direct {v0, v13}, Lcom/hltz/classreminder/ScoreActivity;->dp(I)I

    move-result v4

    invoke-virtual {v5, v11, v14, v15, v4}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 105
    new-instance v4, Lcom/hltz/classreminder/ScoreActivity$$ExternalSyntheticLambda0;

    invoke-direct {v4, v0}, Lcom/hltz/classreminder/ScoreActivity$$ExternalSyntheticLambda0;-><init>(Lcom/hltz/classreminder/ScoreActivity;)V

    invoke-virtual {v5, v4}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 106
    invoke-virtual {v8, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 108
    new-instance v4, Landroid/widget/TextView;

    invoke-direct {v4, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 109
    const-string v5, "\u6210\u7ee9\u67e5\u8be2"

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 110
    const/high16 v5, 0x41a00000    # 20.0f

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setTextSize(F)V

    .line 111
    const/4 v5, 0x0

    invoke-virtual {v4, v5, v2}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    .line 112
    invoke-virtual {v4, v6}, Landroid/widget/TextView;->setTextColor(I)V

    .line 113
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v14, 0x3f800000    # 1.0f

    invoke-direct {v5, v11, v7, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v8, v4, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 115
    new-instance v4, Landroid/widget/TextView;

    invoke-direct {v4, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 116
    iget-object v5, v0, Lcom/hltz/classreminder/ScoreActivity;->store:Lcom/hltz/classreminder/Store;

    invoke-virtual {v5}, Lcom/hltz/classreminder/Store;->account()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-eqz v5, :cond_0

    const-string v5, "\u672a\u767b\u5f55"

    goto :goto_0

    :cond_0
    iget-object v5, v0, Lcom/hltz/classreminder/ScoreActivity;->store:Lcom/hltz/classreminder/Store;

    invoke-virtual {v5}, Lcom/hltz/classreminder/Store;->account()Ljava/lang/String;

    move-result-object v5

    :goto_0
    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 117
    const/high16 v5, 0x41300000    # 11.0f

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setTextSize(F)V

    .line 118
    const-string v5, "#E0E7FF"

    invoke-static {v5}, Lcom/hltz/classreminder/Shell$Palette;->color(Ljava/lang/String;)I

    move-result v5

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setTextColor(I)V

    .line 119
    invoke-virtual {v8, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 122
    new-instance v4, Landroid/widget/Button;

    invoke-direct {v4, v0}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    iput-object v4, v0, Lcom/hltz/classreminder/ScoreActivity;->btnQuery:Landroid/widget/Button;

    .line 123
    iget-object v4, v0, Lcom/hltz/classreminder/ScoreActivity;->btnQuery:Landroid/widget/Button;

    const-string v5, "\u4e00\u952e\u67e5\u6210\u7ee9"

    invoke-virtual {v4, v5}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 124
    iget-object v4, v0, Lcom/hltz/classreminder/ScoreActivity;->btnQuery:Landroid/widget/Button;

    invoke-virtual {v4, v11}, Landroid/widget/Button;->setAllCaps(Z)V

    .line 125
    iget-object v4, v0, Lcom/hltz/classreminder/ScoreActivity;->btnQuery:Landroid/widget/Button;

    const/high16 v5, 0x41800000    # 16.0f

    invoke-virtual {v4, v5}, Landroid/widget/Button;->setTextSize(F)V

    .line 126
    iget-object v4, v0, Lcom/hltz/classreminder/ScoreActivity;->btnQuery:Landroid/widget/Button;

    invoke-virtual {v4, v6}, Landroid/widget/Button;->setTextColor(I)V

    .line 127
    iget-object v4, v0, Lcom/hltz/classreminder/ScoreActivity;->btnQuery:Landroid/widget/Button;

    invoke-direct {v0, v9}, Lcom/hltz/classreminder/ScoreActivity;->dp(I)I

    move-result v5

    const-string v8, "#6750A4"

    invoke-direct {v0, v8, v5}, Lcom/hltz/classreminder/ScoreActivity;->roundRect(Ljava/lang/String;I)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v5

    invoke-virtual {v4, v5}, Landroid/widget/Button;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 128
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v5, 0x30

    invoke-direct {v0, v5}, Lcom/hltz/classreminder/ScoreActivity;->dp(I)I

    move-result v5

    invoke-direct {v4, v6, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 129
    invoke-direct {v0, v9}, Lcom/hltz/classreminder/ScoreActivity;->dp(I)I

    move-result v5

    iput v5, v4, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 130
    iget-object v5, v0, Lcom/hltz/classreminder/ScoreActivity;->btnQuery:Landroid/widget/Button;

    invoke-virtual {v5, v4}, Landroid/widget/Button;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 131
    iget-object v4, v0, Lcom/hltz/classreminder/ScoreActivity;->btnQuery:Landroid/widget/Button;

    new-instance v5, Lcom/hltz/classreminder/ScoreActivity$$ExternalSyntheticLambda1;

    invoke-direct {v5, v0}, Lcom/hltz/classreminder/ScoreActivity$$ExternalSyntheticLambda1;-><init>(Lcom/hltz/classreminder/ScoreActivity;)V

    invoke-virtual {v4, v5}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 132
    iget-object v4, v0, Lcom/hltz/classreminder/ScoreActivity;->btnQuery:Landroid/widget/Button;

    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 134
    new-instance v4, Landroid/widget/TextView;

    invoke-direct {v4, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v4, v0, Lcom/hltz/classreminder/ScoreActivity;->tvStatus:Landroid/widget/TextView;

    .line 135
    iget-object v4, v0, Lcom/hltz/classreminder/ScoreActivity;->tvStatus:Landroid/widget/TextView;

    const/high16 v5, 0x41400000    # 12.0f

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setTextSize(F)V

    .line 136
    iget-object v4, v0, Lcom/hltz/classreminder/ScoreActivity;->tvStatus:Landroid/widget/TextView;

    const-string v9, "#625B71"

    invoke-direct {v0, v9}, Lcom/hltz/classreminder/ScoreActivity;->color(Ljava/lang/String;)I

    move-result v9

    invoke-virtual {v4, v9}, Landroid/widget/TextView;->setTextColor(I)V

    .line 137
    iget-object v4, v0, Lcom/hltz/classreminder/ScoreActivity;->tvStatus:Landroid/widget/TextView;

    const-string v9, "\u70b9\u51fb\u4e0a\u65b9\u6309\u94ae\uff0c\u81ea\u52a8\u767b\u5f55\u6559\u52a1\u7cfb\u7edf\u62c9\u53d6\u5168\u90e8\u6210\u7ee9\u3002"

    invoke-virtual {v4, v9}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 138
    iget-object v4, v0, Lcom/hltz/classreminder/ScoreActivity;->tvStatus:Landroid/widget/TextView;

    const/4 v9, 0x2

    invoke-direct {v0, v9}, Lcom/hltz/classreminder/ScoreActivity;->dp(I)I

    move-result v14

    invoke-direct {v0, v10}, Lcom/hltz/classreminder/ScoreActivity;->dp(I)I

    move-result v10

    invoke-direct {v0, v9}, Lcom/hltz/classreminder/ScoreActivity;->dp(I)I

    move-result v15

    const/4 v12, 0x4

    invoke-direct {v0, v12}, Lcom/hltz/classreminder/ScoreActivity;->dp(I)I

    move-result v12

    invoke-virtual {v4, v14, v10, v15, v12}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 139
    iget-object v4, v0, Lcom/hltz/classreminder/ScoreActivity;->tvStatus:Landroid/widget/TextView;

    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 141
    new-instance v4, Landroid/widget/TextView;

    invoke-direct {v4, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v4, v0, Lcom/hltz/classreminder/ScoreActivity;->tvSummary:Landroid/widget/TextView;

    .line 142
    iget-object v4, v0, Lcom/hltz/classreminder/ScoreActivity;->tvSummary:Landroid/widget/TextView;

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setTextSize(F)V

    .line 143
    iget-object v4, v0, Lcom/hltz/classreminder/ScoreActivity;->tvSummary:Landroid/widget/TextView;

    invoke-direct {v0, v8}, Lcom/hltz/classreminder/ScoreActivity;->color(Ljava/lang/String;)I

    move-result v5

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setTextColor(I)V

    .line 144
    iget-object v4, v0, Lcom/hltz/classreminder/ScoreActivity;->tvSummary:Landroid/widget/TextView;

    invoke-direct {v0, v9}, Lcom/hltz/classreminder/ScoreActivity;->dp(I)I

    move-result v5

    invoke-direct {v0, v9}, Lcom/hltz/classreminder/ScoreActivity;->dp(I)I

    move-result v10

    invoke-direct {v0, v13}, Lcom/hltz/classreminder/ScoreActivity;->dp(I)I

    move-result v12

    invoke-virtual {v4, v5, v11, v10, v12}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 145
    iget-object v4, v0, Lcom/hltz/classreminder/ScoreActivity;->tvSummary:Landroid/widget/TextView;

    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 147
    new-instance v4, Landroid/widget/LinearLayout;

    invoke-direct {v4, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v4, v0, Lcom/hltz/classreminder/ScoreActivity;->listContainer:Landroid/widget/LinearLayout;

    .line 148
    iget-object v4, v0, Lcom/hltz/classreminder/ScoreActivity;->listContainer:Landroid/widget/LinearLayout;

    invoke-virtual {v4, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 149
    iget-object v2, v0, Lcom/hltz/classreminder/ScoreActivity;->listContainer:Landroid/widget/LinearLayout;

    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v4, v6, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v3, v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 151
    new-instance v2, Landroid/widget/Button;

    invoke-direct {v2, v0}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    iput-object v2, v0, Lcom/hltz/classreminder/ScoreActivity;->btnExport:Landroid/widget/Button;

    .line 152
    iget-object v2, v0, Lcom/hltz/classreminder/ScoreActivity;->btnExport:Landroid/widget/Button;

    const-string v4, "\u5bfc\u51fa\u6210\u7ee9 CSV"

    invoke-virtual {v2, v4}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 153
    iget-object v2, v0, Lcom/hltz/classreminder/ScoreActivity;->btnExport:Landroid/widget/Button;

    invoke-virtual {v2, v11}, Landroid/widget/Button;->setAllCaps(Z)V

    .line 154
    iget-object v2, v0, Lcom/hltz/classreminder/ScoreActivity;->btnExport:Landroid/widget/Button;

    const/high16 v4, 0x41600000    # 14.0f

    invoke-virtual {v2, v4}, Landroid/widget/Button;->setTextSize(F)V

    .line 155
    iget-object v2, v0, Lcom/hltz/classreminder/ScoreActivity;->btnExport:Landroid/widget/Button;

    invoke-direct {v0, v8}, Lcom/hltz/classreminder/ScoreActivity;->color(Ljava/lang/String;)I

    move-result v4

    invoke-virtual {v2, v4}, Landroid/widget/Button;->setTextColor(I)V

    .line 156
    iget-object v2, v0, Lcom/hltz/classreminder/ScoreActivity;->btnExport:Landroid/widget/Button;

    const-string v4, "#FFFFFF"

    invoke-direct {v0, v4, v8}, Lcom/hltz/classreminder/ScoreActivity;->borderRect(Ljava/lang/String;Ljava/lang/String;)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v4

    invoke-virtual {v2, v4}, Landroid/widget/Button;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 157
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v4, 0x2c

    invoke-direct {v0, v4}, Lcom/hltz/classreminder/ScoreActivity;->dp(I)I

    move-result v4

    invoke-direct {v2, v6, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 158
    const/16 v4, 0xe

    invoke-direct {v0, v4}, Lcom/hltz/classreminder/ScoreActivity;->dp(I)I

    move-result v4

    iput v4, v2, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 159
    iget-object v4, v0, Lcom/hltz/classreminder/ScoreActivity;->btnExport:Landroid/widget/Button;

    invoke-virtual {v4, v2}, Landroid/widget/Button;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 160
    iget-object v2, v0, Lcom/hltz/classreminder/ScoreActivity;->btnExport:Landroid/widget/Button;

    new-instance v4, Lcom/hltz/classreminder/ScoreActivity$$ExternalSyntheticLambda2;

    invoke-direct {v4, v0}, Lcom/hltz/classreminder/ScoreActivity$$ExternalSyntheticLambda2;-><init>(Lcom/hltz/classreminder/ScoreActivity;)V

    invoke-virtual {v2, v4}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 161
    iget-object v2, v0, Lcom/hltz/classreminder/ScoreActivity;->btnExport:Landroid/widget/Button;

    invoke-virtual {v3, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 163
    new-instance v2, Landroid/widget/TextView;

    invoke-direct {v2, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 164
    const-string v4, "\u5bfc\u51fa\u7684 CSV \u4fdd\u5b58\u5230\u5e94\u7528\u79c1\u6709\u76ee\u5f55\uff0c\u53ef\u7528\u6587\u4ef6\u7ba1\u7406\u5668\u6253\u5f00\uff1b\u4e5f\u53ef\u590d\u5236\u5230\u7535\u8111\u7528 Excel \u6253\u5f00\u3002"

    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 165
    const/high16 v4, 0x41200000    # 10.0f

    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setTextSize(F)V

    .line 166
    const-string v4, "#9CA3AF"

    invoke-direct {v0, v4}, Lcom/hltz/classreminder/ScoreActivity;->color(Ljava/lang/String;)I

    move-result v4

    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setTextColor(I)V

    .line 167
    invoke-direct {v0, v9}, Lcom/hltz/classreminder/ScoreActivity;->dp(I)I

    move-result v4

    const/16 v5, 0x8

    invoke-direct {v0, v5}, Lcom/hltz/classreminder/ScoreActivity;->dp(I)I

    move-result v5

    invoke-direct {v0, v9}, Lcom/hltz/classreminder/ScoreActivity;->dp(I)I

    move-result v6

    invoke-virtual {v2, v4, v5, v6, v11}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 168
    invoke-virtual {v3, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 170
    return-object v1
.end method

.method private color(Ljava/lang/String;)I
    .locals 0

    .line 50
    invoke-static {p1}, Lcom/hltz/classreminder/Shell$Palette;->color(Ljava/lang/String;)I

    move-result p1

    return p1
.end method

.method private doQuery()V
    .locals 4

    .line 271
    iget-object v0, p0, Lcom/hltz/classreminder/ScoreActivity;->store:Lcom/hltz/classreminder/Store;

    invoke-virtual {v0}, Lcom/hltz/classreminder/Store;->account()Ljava/lang/String;

    move-result-object v0

    .line 272
    iget-object v1, p0, Lcom/hltz/classreminder/ScoreActivity;->store:Lcom/hltz/classreminder/Store;

    invoke-virtual {v1}, Lcom/hltz/classreminder/Store;->password()Ljava/lang/String;

    move-result-object v1

    .line 273
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_1

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_0

    goto :goto_0

    .line 278
    :cond_0
    iget-object v2, p0, Lcom/hltz/classreminder/ScoreActivity;->btnQuery:Landroid/widget/Button;

    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Landroid/widget/Button;->setEnabled(Z)V

    .line 279
    iget-object v2, p0, Lcom/hltz/classreminder/ScoreActivity;->btnExport:Landroid/widget/Button;

    invoke-virtual {v2, v3}, Landroid/widget/Button;->setEnabled(Z)V

    .line 280
    iget-object v2, p0, Lcom/hltz/classreminder/ScoreActivity;->tvStatus:Landroid/widget/TextView;

    const-string v3, "\u6b63\u5728\u767b\u5f55\u6559\u52a1\u7cfb\u7edf\u2026"

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 281
    iget-object v2, p0, Lcom/hltz/classreminder/ScoreActivity;->tvSummary:Landroid/widget/TextView;

    const-string v3, ""

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 283
    new-instance v2, Ljava/lang/Thread;

    new-instance v3, Lcom/hltz/classreminder/ScoreActivity$1;

    invoke-direct {v3, p0, v0, v1}, Lcom/hltz/classreminder/ScoreActivity$1;-><init>(Lcom/hltz/classreminder/ScoreActivity;Ljava/lang/String;Ljava/lang/String;)V

    invoke-direct {v2, v3}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 327
    invoke-virtual {v2}, Ljava/lang/Thread;->start()V

    .line 328
    return-void

    .line 274
    :cond_1
    :goto_0
    const-string v0, "\u8bf7\u5148\u5728\u8bfe\u8868\u9875\u586b\u597d\u8d26\u53f7\u5bc6\u7801\u5e76\u540c\u6b65\u4e00\u6b21"

    invoke-direct {p0, v0}, Lcom/hltz/classreminder/ScoreActivity;->toast(Ljava/lang/String;)V

    .line 275
    return-void
.end method

.method private dp(I)I
    .locals 1

    .line 46
    int-to-float p1, p1

    invoke-virtual {p0}, Lcom/hltz/classreminder/ScoreActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr p1, v0

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    return p1
.end method

.method private exportCsv()V
    .locals 6

    .line 342
    iget-object v0, p0, Lcom/hltz/classreminder/ScoreActivity;->scores:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 343
    const-string v0, "\u8fd8\u6ca1\u6709\u6210\u7ee9\uff0c\u5148\u70b9\u300c\u4e00\u952e\u67e5\u6210\u7ee9\u300d"

    invoke-direct {p0, v0}, Lcom/hltz/classreminder/ScoreActivity;->toast(Ljava/lang/String;)V

    .line 344
    return-void

    .line 347
    :cond_0
    :try_start_0
    new-instance v0, Ljava/text/SimpleDateFormat;

    const-string v1, "yyyyMMdd_HHmm"

    sget-object v2, Ljava/util/Locale;->CHINA:Ljava/util/Locale;

    invoke-direct {v0, v1, v2}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    new-instance v1, Ljava/util/Date;

    invoke-direct {v1}, Ljava/util/Date;-><init>()V

    invoke-virtual {v0, v1}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v0

    .line 348
    const/4 v1, 0x0

    invoke-virtual {p0, v1}, Lcom/hltz/classreminder/ScoreActivity;->getExternalFilesDir(Ljava/lang/String;)Ljava/io/File;

    move-result-object v2

    .line 349
    if-nez v2, :cond_1

    invoke-virtual {p0}, Lcom/hltz/classreminder/ScoreActivity;->getFilesDir()Ljava/io/File;

    move-result-object v2

    .line 350
    :cond_1
    new-instance v3, Ljava/io/File;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "\u6210\u7ee9_"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v4, ".csv"

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v3, v2, v0}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 352
    new-instance v0, Ljava/io/FileWriter;

    invoke-direct {v0, v3}, Ljava/io/FileWriter;-><init>(Ljava/io/File;)V

    .line 353
    const v2, 0xfeff

    invoke-virtual {v0, v2}, Ljava/io/FileWriter;->write(I)V

    .line 354
    const-string v2, "\u8bfe\u7a0b\u540d\u79f0,\u8bfe\u7a0b\u6027\u8d28,\u5b66\u5206,\u6210\u7ee9,\u8003\u8bd5\u7c7b\u578b,\u5f00\u8bfe\u5b66\u671f,\u7ee9\u70b9\n"

    invoke-virtual {v0, v2}, Ljava/io/FileWriter;->write(Ljava/lang/String;)V

    .line 355
    iget-object v2, p0, Lcom/hltz/classreminder/ScoreActivity;->scores:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_2

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/hltz/classreminder/Score;

    .line 356
    invoke-virtual {v4}, Lcom/hltz/classreminder/Score;->toCsv()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/io/FileWriter;->write(Ljava/lang/String;)V

    .line 357
    const-string v4, "\n"

    invoke-virtual {v0, v4}, Ljava/io/FileWriter;->write(Ljava/lang/String;)V

    .line 358
    goto :goto_0

    .line 359
    :cond_2
    invoke-virtual {v0}, Ljava/io/FileWriter;->close()V

    .line 361
    invoke-virtual {v3}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    .line 362
    new-instance v2, Landroid/app/AlertDialog$Builder;

    invoke-direct {v2, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string v3, "\u5bfc\u51fa\u6210\u529f"

    .line 363
    invoke-virtual {v2, v3}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "\u5df2\u4fdd\u5b58\u5230\uff1a\n"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, "\n\n\u5171 "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v3, p0, Lcom/hltz/classreminder/ScoreActivity;->scores:Ljava/util/List;

    .line 364
    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, " \u6761\u6210\u7ee9\u3002"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const-string v2, "\u597d"

    .line 365
    invoke-virtual {v0, v2, v1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 366
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 369
    goto :goto_1

    .line 367
    :catch_0
    move-exception v0

    .line 368
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u5bfc\u51fa\u5931\u8d25\uff1a"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/hltz/classreminder/ScoreActivity;->toast(Ljava/lang/String;)V

    .line 370
    :goto_1
    return-void
.end method

.method private gradient(III)Landroid/graphics/drawable/GradientDrawable;
    .locals 2

    .line 61
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    sget-object v1, Landroid/graphics/drawable/GradientDrawable$Orientation;->LEFT_RIGHT:Landroid/graphics/drawable/GradientDrawable$Orientation;

    filled-new-array {p1, p2}, [I

    move-result-object p1

    invoke-direct {v0, v1, p1}, Landroid/graphics/drawable/GradientDrawable;-><init>(Landroid/graphics/drawable/GradientDrawable$Orientation;[I)V

    .line 63
    int-to-float p1, p3

    invoke-virtual {v0, p1}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 64
    return-object v0
.end method

.method private headText(Ljava/lang/String;F)Landroid/view/View;
    .locals 0

    .line 234
    new-instance p2, Landroid/widget/TextView;

    invoke-direct {p2, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 235
    invoke-virtual {p2, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 236
    const/high16 p1, 0x41300000    # 11.0f

    invoke-virtual {p2, p1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 237
    const-string p1, "#9CA3AF"

    invoke-direct {p0, p1}, Lcom/hltz/classreminder/ScoreActivity;->color(Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p2, p1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 238
    return-object p2
.end method

.method final renderList()V
    .locals 13

    .line 174
    iget-object v0, p0, Lcom/hltz/classreminder/ScoreActivity;->listContainer:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 175
    iget-object v0, p0, Lcom/hltz/classreminder/ScoreActivity;->scores:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    const/high16 v1, 0x41400000    # 12.0f

    const/16 v2, 0x10

    if-eqz v0, :cond_0

    .line 176
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 177
    const-string v3, "\u6682\u65e0\u6210\u7ee9\uff0c\u70b9\u300c\u4e00\u952e\u67e5\u6210\u7ee9\u300d\u83b7\u53d6\u3002"

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 178
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 179
    const-string v1, "#9CA3AF"

    invoke-direct {p0, v1}, Lcom/hltz/classreminder/ScoreActivity;->color(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 180
    const/4 v1, 0x4

    invoke-direct {p0, v1}, Lcom/hltz/classreminder/ScoreActivity;->dp(I)I

    move-result v3

    invoke-direct {p0, v2}, Lcom/hltz/classreminder/ScoreActivity;->dp(I)I

    move-result v4

    invoke-direct {p0, v1}, Lcom/hltz/classreminder/ScoreActivity;->dp(I)I

    move-result v1

    invoke-direct {p0, v2}, Lcom/hltz/classreminder/ScoreActivity;->dp(I)I

    move-result v2

    invoke-virtual {v0, v3, v4, v1, v2}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 181
    iget-object v1, p0, Lcom/hltz/classreminder/ScoreActivity;->listContainer:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 182
    return-void

    .line 186
    :cond_0
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 187
    const/4 v3, 0x0

    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 188
    const/16 v4, 0xc

    invoke-direct {p0, v4}, Lcom/hltz/classreminder/ScoreActivity;->dp(I)I

    move-result v5

    const/4 v6, 0x6

    invoke-direct {p0, v6}, Lcom/hltz/classreminder/ScoreActivity;->dp(I)I

    move-result v7

    invoke-direct {p0, v4}, Lcom/hltz/classreminder/ScoreActivity;->dp(I)I

    move-result v8

    invoke-direct {p0, v6}, Lcom/hltz/classreminder/ScoreActivity;->dp(I)I

    move-result v6

    invoke-virtual {v0, v5, v7, v8, v6}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 189
    const-string v5, "课程名称"

    const/high16 v6, 0x40000000    # 2.0f

    invoke-direct {p0, v5, v6}, Lcom/hltz/classreminder/ScoreActivity;->headText(Ljava/lang/String;F)Landroid/view/View;

    move-result-object v5

    invoke-direct {p0, v6}, Lcom/hltz/classreminder/ScoreActivity;->weightLp(F)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v7

    invoke-virtual {v0, v5, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 190
    const-string v5, "\u5b66\u5206"

    const v7, 0x3f4ccccd    # 0.8f

    invoke-direct {p0, v5, v7}, Lcom/hltz/classreminder/ScoreActivity;->headText(Ljava/lang/String;F)Landroid/view/View;

    move-result-object v5

    invoke-direct {p0, v7}, Lcom/hltz/classreminder/ScoreActivity;->weightLp(F)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v8

    invoke-virtual {v0, v5, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 191
    const-string v5, "\u6210\u7ee9"

    invoke-direct {p0, v5, v7}, Lcom/hltz/classreminder/ScoreActivity;->headText(Ljava/lang/String;F)Landroid/view/View;

    move-result-object v5

    invoke-direct {p0, v7}, Lcom/hltz/classreminder/ScoreActivity;->weightLp(F)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v8

    invoke-virtual {v0, v5, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 192
    iget-object v5, p0, Lcom/hltz/classreminder/ScoreActivity;->listContainer:Landroid/widget/LinearLayout;

    invoke-virtual {v5, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 194
    iget-object v0, p0, Lcom/hltz/classreminder/ScoreActivity;->scores:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/hltz/classreminder/Score;

    .line 195
    new-instance v8, Landroid/widget/LinearLayout;

    invoke-direct {v8, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 196
    invoke-virtual {v8, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 197
    invoke-virtual {v8, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 198
    const-string v9, "#FFFFFF"

    const/16 v10, 0xa

    invoke-direct {p0, v10}, Lcom/hltz/classreminder/ScoreActivity;->dp(I)I

    move-result v11

    invoke-direct {p0, v9, v11}, Lcom/hltz/classreminder/ScoreActivity;->roundRect(Ljava/lang/String;I)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v9

    invoke-virtual {v8, v9}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 199
    invoke-direct {p0, v4}, Lcom/hltz/classreminder/ScoreActivity;->dp(I)I

    move-result v9

    invoke-direct {p0, v10}, Lcom/hltz/classreminder/ScoreActivity;->dp(I)I

    move-result v11

    invoke-direct {p0, v4}, Lcom/hltz/classreminder/ScoreActivity;->dp(I)I

    move-result v12

    invoke-direct {p0, v10}, Lcom/hltz/classreminder/ScoreActivity;->dp(I)I

    move-result v10

    invoke-virtual {v8, v9, v11, v12, v10}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 200
    new-instance v9, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v10, -0x1

    const/4 v11, -0x2

    invoke-direct {v9, v10, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 201
    const/4 v10, 0x5

    invoke-direct {p0, v10}, Lcom/hltz/classreminder/ScoreActivity;->dp(I)I

    move-result v10

    iput v10, v9, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 202
    invoke-virtual {v8, v9}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 203
    new-instance v9, Lcom/hltz/classreminder/ScoreActivity$$ExternalSyntheticLambda3;

    invoke-direct {v9, p0, v5}, Lcom/hltz/classreminder/ScoreActivity$$ExternalSyntheticLambda3;-><init>(Lcom/hltz/classreminder/ScoreActivity;Lcom/hltz/classreminder/Score;)V

    invoke-virtual {v8, v9}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 205
    new-instance v9, Landroid/widget/TextView;

    invoke-direct {v9, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 206
    iget-object v10, v5, Lcom/hltz/classreminder/Score;->name:Ljava/lang/String;

    invoke-virtual {v9, v10}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 207
    const/high16 v10, 0x41500000    # 13.0f

    invoke-virtual {v9, v10}, Landroid/widget/TextView;->setTextSize(F)V

    .line 208
    const-string v10, "#111827"

    invoke-direct {p0, v10}, Lcom/hltz/classreminder/ScoreActivity;->color(Ljava/lang/String;)I

    move-result v10

    invoke-virtual {v9, v10}, Landroid/widget/TextView;->setTextColor(I)V

    .line 209
    const/4 v10,  0x4

    invoke-virtual {v9, v10}, Landroid/widget/TextView;->setMaxLines(I)V

    .line 210
    invoke-direct {p0, v6}, Lcom/hltz/classreminder/ScoreActivity;->weightLp(F)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v10

    invoke-virtual {v8, v9, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 212
    new-instance v9, Landroid/widget/TextView;

    invoke-direct {v9, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 213
    iget-object v10, v5, Lcom/hltz/classreminder/Score;->credit:Ljava/lang/String;

    invoke-virtual {v9, v10}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 214
    invoke-virtual {v9, v1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 215
    const-string v10, "#625B71"

    invoke-direct {p0, v10}, Lcom/hltz/classreminder/ScoreActivity;->color(Ljava/lang/String;)I

    move-result v10

    invoke-virtual {v9, v10}, Landroid/widget/TextView;->setTextColor(I)V

    .line 216
    invoke-direct {p0, v7}, Lcom/hltz/classreminder/ScoreActivity;->weightLp(F)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v10

    invoke-virtual {v8, v9, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 218
    new-instance v9, Landroid/widget/TextView;

    invoke-direct {v9, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 219
    iget-object v10, v5, Lcom/hltz/classreminder/Score;->score:Ljava/lang/String;

    invoke-virtual {v9, v10}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 220
    const/high16 v10, 0x41880000    # 17.0f

    invoke-virtual {v9, v10}, Landroid/widget/TextView;->setTextSize(F)V

    .line 221
    const/16 v10, 0x11

    invoke-virtual {v9, v10}, Landroid/widget/TextView;->setGravity(I)V

    .line 222
    iget-object v5, v5, Lcom/hltz/classreminder/Score;->score:Ljava/lang/String;

    invoke-direct {p0, v5}, Lcom/hltz/classreminder/ScoreActivity;->scoreColor(Ljava/lang/String;)I

    move-result v5

    invoke-virtual {v9, v5}, Landroid/widget/TextView;->setTextColor(I)V

    .line 223
    invoke-direct {p0, v7}, Lcom/hltz/classreminder/ScoreActivity;->weightLp(F)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v5

    invoke-virtual {v8, v9, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 225
    iget-object v5, p0, Lcom/hltz/classreminder/ScoreActivity;->listContainer:Landroid/widget/LinearLayout;

    invoke-virtual {v5, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 226
    goto/16 :goto_0

    .line 227
    :cond_1
    return-void
.end method

.method private roundRect(Ljava/lang/String;I)Landroid/graphics/drawable/GradientDrawable;
    .locals 1

    .line 54
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 55
    invoke-direct {p0, p1}, Lcom/hltz/classreminder/ScoreActivity;->color(Ljava/lang/String;)I

    move-result p1

    invoke-virtual {v0, p1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 56
    int-to-float p1, p2

    invoke-virtual {v0, p1}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 57
    return-object v0
.end method

.method private scoreColor(Ljava/lang/String;)I
    .locals 6

    .line 243
    const-string v0, "#DC2626"

    const-string v1, "#16A34A"

    :try_start_0
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/Double;->parseDouble(Ljava/lang/String;)D

    move-result-wide v2

    .line 244
    const-wide v4, 0x4056800000000000L    # 90.0

    cmpl-double v4, v2, v4

    if-ltz v4, :cond_0

    invoke-direct {p0, v1}, Lcom/hltz/classreminder/ScoreActivity;->color(Ljava/lang/String;)I

    move-result p1

    return p1

    .line 245
    :cond_0
    const-wide/high16 v4, 0x404e000000000000L    # 60.0

    cmpl-double v2, v2, v4

    if-ltz v2, :cond_1

    const-string v2, "scoreAccent"

    invoke-direct {p0, v2}, Lcom/hltz/classreminder/ScoreActivity;->color(Ljava/lang/String;)I

    move-result p1

    return p1

    .line 246
    :cond_1
    invoke-direct {p0, v0}, Lcom/hltz/classreminder/ScoreActivity;->color(Ljava/lang/String;)I

    move-result p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return p1

    .line 247
    :catch_0
    move-exception v2

    .line 248
    const-string v2, "\u4f18\u79c0"

    invoke-virtual {p1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-direct {p0, v1}, Lcom/hltz/classreminder/ScoreActivity;->color(Ljava/lang/String;)I

    move-result p1

    return p1

    .line 249
    :cond_2
    const-string v1, "\u4e0d\u53ca\u683c"

    invoke-virtual {p1, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_4

    const-string v1, "\u672a\u901a\u8fc7"

    invoke-virtual {p1, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_3

    goto :goto_0

    .line 250
    :cond_3
    const-string p1, "#625B71"

    invoke-direct {p0, p1}, Lcom/hltz/classreminder/ScoreActivity;->color(Ljava/lang/String;)I

    move-result p1

    return p1

    .line 249
    :cond_4
    :goto_0
    invoke-direct {p0, v0}, Lcom/hltz/classreminder/ScoreActivity;->color(Ljava/lang/String;)I

    move-result p1

    return p1
.end method

.method private setStatus(Ljava/lang/String;)V
    .locals 2

    .line 331
    iget-object v0, p0, Lcom/hltz/classreminder/ScoreActivity;->ui:Landroid/os/Handler;

    new-instance v1, Lcom/hltz/classreminder/ScoreActivity$2;

    invoke-direct {v1, p0, p1}, Lcom/hltz/classreminder/ScoreActivity$2;-><init>(Lcom/hltz/classreminder/ScoreActivity;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 337
    return-void
.end method

.method private showDetail(Lcom/hltz/classreminder/Score;)V
    .locals 5

    .line 255
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 256
    const-string v1, "\u8bfe\u7a0b\u6027\u8d28\uff1a"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p1, Lcom/hltz/classreminder/Score;->nature:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    const-string v3, "-"

    if-eqz v2, :cond_0

    move-object v2, v3

    goto :goto_0

    :cond_0
    iget-object v2, p1, Lcom/hltz/classreminder/Score;->nature:Ljava/lang/String;

    :goto_0
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "\n"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 257
    const-string v1, "\u5b66\u5206\uff1a"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v4, p1, Lcom/hltz/classreminder/Score;->credit:Ljava/lang/String;

    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_1

    move-object v4, v3

    goto :goto_1

    :cond_1
    iget-object v4, p1, Lcom/hltz/classreminder/Score;->credit:Ljava/lang/String;

    :goto_1
    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 258
    const-string v1, "\u8003\u8bd5\u7c7b\u578b\uff1a"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v4, p1, Lcom/hltz/classreminder/Score;->examType:Ljava/lang/String;

    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_2

    move-object v4, v3

    goto :goto_2

    :cond_2
    iget-object v4, p1, Lcom/hltz/classreminder/Score;->examType:Ljava/lang/String;

    :goto_2
    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 259
    const-string v1, "\u5f00\u8bfe\u5b66\u671f\uff1a"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v4, p1, Lcom/hltz/classreminder/Score;->term:Ljava/lang/String;

    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_3

    move-object v4, v3

    goto :goto_3

    :cond_3
    iget-object v4, p1, Lcom/hltz/classreminder/Score;->term:Ljava/lang/String;

    :goto_3
    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 260
    const-string v1, "\u7ee9\u70b9\uff1a"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p1, Lcom/hltz/classreminder/Score;->gpa:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_4

    goto :goto_4

    :cond_4
    iget-object v3, p1, Lcom/hltz/classreminder/Score;->gpa:Ljava/lang/String;

    :goto_4
    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 261
    new-instance v1, Landroid/app/AlertDialog$Builder;

    invoke-direct {v1, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v3, p1, Lcom/hltz/classreminder/Score;->name:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "  "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object p1, p1, Lcom/hltz/classreminder/Score;->score:Ljava/lang/String;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 262
    invoke-virtual {v1, p1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 263
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 264
    const-string v0, "\u597d"

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 265
    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 266
    return-void
.end method

.method private toast(Ljava/lang/String;)V
    .locals 1

    .line 373
    const/4 v0, 0x1

    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 374
    return-void
.end method

.method private weightLp(F)Landroid/widget/LinearLayout$LayoutParams;
    .locals 3

    .line 230
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, 0x0

    const/4 v2, -0x2

    invoke-direct {v0, v1, v2, p1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    return-object v0
.end method


# virtual methods
.method synthetic lambda$buildUi$0$com-hltz-classreminder-ScoreActivity(Landroid/view/View;)V
    .locals 0

    .line 105
    invoke-virtual {p0}, Lcom/hltz/classreminder/ScoreActivity;->finish()V

    return-void
.end method

.method synthetic lambda$buildUi$1$com-hltz-classreminder-ScoreActivity(Landroid/view/View;)V
    .locals 0

    .line 131
    invoke-direct {p0}, Lcom/hltz/classreminder/ScoreActivity;->doQuery()V

    return-void
.end method

.method synthetic lambda$buildUi$2$com-hltz-classreminder-ScoreActivity(Landroid/view/View;)V
    .locals 0

    .line 160
    invoke-direct {p0}, Lcom/hltz/classreminder/ScoreActivity;->exportCsv()V

    return-void
.end method

.method synthetic lambda$renderList$3$com-hltz-classreminder-ScoreActivity(Lcom/hltz/classreminder/Score;Landroid/view/View;)V
    .locals 0

    .line 203
    invoke-direct {p0, p1}, Lcom/hltz/classreminder/ScoreActivity;->showDetail(Lcom/hltz/classreminder/Score;)V

    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 0

    .line 39
    invoke-static {p0}, Lcom/hltz/classreminder/Shell;->applyTheme(Landroid/app/Activity;)V
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 40
    new-instance p1, Lcom/hltz/classreminder/Store;

    invoke-direct {p1, p0}, Lcom/hltz/classreminder/Store;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Lcom/hltz/classreminder/ScoreActivity;->store:Lcom/hltz/classreminder/Store;

    .line 41
    invoke-direct {p0}, Lcom/hltz/classreminder/ScoreActivity;->buildUi()Landroid/view/View;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/hltz/classreminder/Shell;->queryPage(Landroid/app/Activity;Landroid/view/View;)V
    invoke-virtual {p0, p1}, Lcom/hltz/classreminder/ScoreActivity;->setContentView(Landroid/view/View;)V

    .line 42
    invoke-virtual {p0}, Lcom/hltz/classreminder/ScoreActivity;->renderList()V

    .line 43
    return-void
.end method




