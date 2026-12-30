.class public Lcom/hltz/classreminder/MainActivity;
.super Landroid/app/Activity;
.source "MainActivity.java"


# static fields
.field private static final PALETTE:[Ljava/lang/String;

.field private static final PALETTE_DARK:[Ljava/lang/String;

.field private static final WD:[Ljava/lang/String;


# instance fields
.field btnSync:Landroid/widget/Button;

.field private cbCustom:Landroid/widget/CheckBox;

.field private customAdvance:Z

.field private darkMode:Z

.field private final dayBoxes:[Landroid/widget/CheckBox;

.field private dayVisible:[Z

.field private etAccount:Landroid/widget/EditText;

.field private etAdvance:Landroid/widget/EditText;

.field private etPassword:Landroid/widget/EditText;

.field private etQweather:Landroid/widget/EditText;

.field private gridContainer:Landroid/widget/LinearLayout;

.field selectedWeek:I

.field private settingsPanel:Landroid/widget/LinearLayout;

.field private spTerm:Landroid/widget/Spinner;

.field private spWeek:Landroid/widget/Spinner;

.field private store:Lcom/hltz/classreminder/Store;

.field private tvStatus:Landroid/widget/TextView;

.field private tvWeather:Landroid/widget/TextView;

.field private tvWeekTip:Landroid/widget/TextView;

.field private final ui:Landroid/os/Handler;

.field private weatherEnabled:Z

.field private weekOnly:Z

.field private weekendAuto:Z

.field private weeks:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/hltz/classreminder/WeekInfo;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 9

    .line 47
    const-string v6, "#E5F0DC"

    const-string v7, "#FDE8E0"

    const-string v0, "#F9DEDC"

    const-string v1, "#EADDFF"

    const-string v2, "#D1E8E4"

    const-string v3, "#FCEBD5"

    const-string v4, "#E8DEF8"

    const-string v5, "#F9E0FA"

    filled-new-array/range {v0 .. v7}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/hltz/classreminder/MainActivity;->PALETTE:[Ljava/lang/String;

    .line 51
    const-string v7, "#283A2A"

    const-string v8, "#3A2E28"

    const-string v1, "#3A2A2A"

    const-string v2, "#2A3142"

    const-string v3, "#243A3E"

    const-string v4, "#3A3326"

    const-string v5, "#302A42"

    const-string v6, "#3A2A3C"

    filled-new-array/range {v1 .. v8}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/hltz/classreminder/MainActivity;->PALETTE_DARK:[Ljava/lang/String;

    .line 55
    const-string v6, "\u5468\u516d"

    const-string v7, "\u5468\u65e5"

    const-string v1, "\u5468\u4e00"

    const-string v2, "\u5468\u4e8c"

    const-string v3, "\u5468\u4e09"

    const-string v4, "\u5468\u56db"

    const-string v5, "\u5468\u4e94"

    filled-new-array/range {v1 .. v7}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/hltz/classreminder/MainActivity;->WD:[Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 3

    .line 45
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    .line 59
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/hltz/classreminder/MainActivity;->customAdvance:Z

    .line 64
    const/4 v1, 0x7

    new-array v2, v1, [Landroid/widget/CheckBox;

    iput-object v2, p0, Lcom/hltz/classreminder/MainActivity;->dayBoxes:[Landroid/widget/CheckBox;

    .line 65
    new-array v1, v1, [Z

    fill-array-data v1, :array_0

    iput-object v1, p0, Lcom/hltz/classreminder/MainActivity;->dayVisible:[Z

    .line 66
    iput-boolean v0, p0, Lcom/hltz/classreminder/MainActivity;->weekOnly:Z

    .line 67
    iput-boolean v0, p0, Lcom/hltz/classreminder/MainActivity;->weekendAuto:Z

    .line 68
    iput-boolean v0, p0, Lcom/hltz/classreminder/MainActivity;->darkMode:Z

    .line 69
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/hltz/classreminder/MainActivity;->weatherEnabled:Z

    .line 70
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/hltz/classreminder/MainActivity;->weeks:Ljava/util/List;

    .line 71
    const/4 v0, -0x2

    iput v0, p0, Lcom/hltz/classreminder/MainActivity;->selectedWeek:I

    .line 73
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/hltz/classreminder/MainActivity;->ui:Landroid/os/Handler;

    return-void

    nop

    :array_0
    .array-data 1
        0x1t
        0x1t
        0x1t
        0x1t
        0x1t
        0x1t
        0x1t
    .end array-data
.end method

.method static synthetic access$000(Lcom/hltz/classreminder/MainActivity;Ljava/lang/String;Ljava/lang/String;)I
    .locals 0

    .line 45
    invoke-direct {p0, p1, p2}, Lcom/hltz/classreminder/MainActivity;->c(Ljava/lang/String;Ljava/lang/String;)I

    move-result p0

    return p0
.end method

.method static synthetic access$1000(Lcom/hltz/classreminder/Course;)Ljava/lang/String;
    .locals 0

    .line 45
    invoke-static {p0}, Lcom/hltz/classreminder/MainActivity;->courseKey(Lcom/hltz/classreminder/Course;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$102(Lcom/hltz/classreminder/MainActivity;I)I
    .locals 0

    .line 45
    iput p1, p0, Lcom/hltz/classreminder/MainActivity;->selectedWeek:I

    return p1
.end method

.method static synthetic access$1100(Lcom/hltz/classreminder/MainActivity;)Landroid/widget/Button;
    .locals 0

    .line 45
    iget-object p0, p0, Lcom/hltz/classreminder/MainActivity;->btnSync:Landroid/widget/Button;

    return-object p0
.end method

.method static synthetic access$1200(Lcom/hltz/classreminder/MainActivity;)V
    .locals 0

    .line 45
    invoke-direct {p0}, Lcom/hltz/classreminder/MainActivity;->setupSpinners()V

    return-void
.end method

.method static synthetic access$1300(Lcom/hltz/classreminder/MainActivity;)Landroid/widget/TextView;
    .locals 0

    .line 45
    iget-object p0, p0, Lcom/hltz/classreminder/MainActivity;->tvStatus:Landroid/widget/TextView;

    return-object p0
.end method

.method static synthetic access$1400(Lcom/hltz/classreminder/MainActivity;)Landroid/widget/LinearLayout;
    .locals 0

    .line 45
    iget-object p0, p0, Lcom/hltz/classreminder/MainActivity;->settingsPanel:Landroid/widget/LinearLayout;

    return-object p0
.end method

.method static synthetic access$200(Lcom/hltz/classreminder/MainActivity;)Landroid/widget/TextView;
    .locals 0

    .line 45
    iget-object p0, p0, Lcom/hltz/classreminder/MainActivity;->tvWeekTip:Landroid/widget/TextView;

    return-object p0
.end method

.method static synthetic access$300(Lcom/hltz/classreminder/MainActivity;)Ljava/util/List;
    .locals 0

    .line 45
    iget-object p0, p0, Lcom/hltz/classreminder/MainActivity;->weeks:Ljava/util/List;

    return-object p0
.end method

.method static synthetic access$302(Lcom/hltz/classreminder/MainActivity;Ljava/util/List;)Ljava/util/List;
    .locals 0

    .line 45
    iput-object p1, p0, Lcom/hltz/classreminder/MainActivity;->weeks:Ljava/util/List;

    return-object p1
.end method

.method static synthetic access$400(Lcom/hltz/classreminder/MainActivity;)V
    .locals 0

    .line 45
    invoke-direct {p0}, Lcom/hltz/classreminder/MainActivity;->renderGrid()V

    return-void
.end method

.method static synthetic access$500(Lcom/hltz/classreminder/MainActivity;)Lcom/hltz/classreminder/Store;
    .locals 0

    .line 45
    iget-object p0, p0, Lcom/hltz/classreminder/MainActivity;->store:Lcom/hltz/classreminder/Store;

    return-object p0
.end method

.method static synthetic access$600(Ljava/lang/String;I)Ljava/lang/String;
    .locals 0

    .line 45
    invoke-static {p0, p1}, Lcom/hltz/classreminder/MainActivity;->dateAdd(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$700()[Ljava/lang/String;
    .locals 1

    .line 45
    sget-object v0, Lcom/hltz/classreminder/MainActivity;->WD:[Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$800(Lcom/hltz/classreminder/MainActivity;)Landroid/widget/TextView;
    .locals 0

    .line 45
    iget-object p0, p0, Lcom/hltz/classreminder/MainActivity;->tvWeather:Landroid/widget/TextView;

    return-object p0
.end method

.method static synthetic access$900(Lcom/hltz/classreminder/MainActivity;Ljava/lang/String;)V
    .locals 0

    .line 45
    invoke-direct {p0, p1}, Lcom/hltz/classreminder/MainActivity;->setStatus(Ljava/lang/String;)V

    return-void
.end method

.method private addEmptyText(Ljava/lang/String;)V
    .locals 4

    .line 894
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 895
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 896
    const/high16 p1, 0x41400000    # 12.0f

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 897
    const-string p1, "#9CA3AF"

    const-string v1, "#625B71"

    invoke-direct {p0, p1, v1}, Lcom/hltz/classreminder/MainActivity;->c(Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 898
    const/16 p1, 0x8

    invoke-direct {p0, p1}, Lcom/hltz/classreminder/MainActivity;->dp(I)I

    move-result v1

    const/16 v2, 0xe

    invoke-direct {p0, v2}, Lcom/hltz/classreminder/MainActivity;->dp(I)I

    move-result v3

    invoke-direct {p0, p1}, Lcom/hltz/classreminder/MainActivity;->dp(I)I

    move-result p1

    invoke-direct {p0, v2}, Lcom/hltz/classreminder/MainActivity;->dp(I)I

    move-result v2

    invoke-virtual {v0, v1, v3, p1, v2}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 899
    iget-object p1, p0, Lcom/hltz/classreminder/MainActivity;->gridContainer:Landroid/widget/LinearLayout;

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 900
    return-void
.end method

.method private addField(Landroid/widget/LinearLayout;Ljava/lang/String;I)Landroid/widget/EditText;
    .locals 3

    .line 472
    new-instance v0, Landroid/widget/EditText;

    invoke-direct {v0, p0}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    .line 473
    invoke-virtual {v0, p2}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    .line 474
    invoke-virtual {v0, p3}, Landroid/widget/EditText;->setInputType(I)V

    .line 475
    const/high16 p2, 0x41600000    # 14.0f

    invoke-virtual {v0, p2}, Landroid/widget/EditText;->setTextSize(F)V

    .line 476
    const/4 p2, 0x1

    invoke-virtual {v0, p2}, Landroid/widget/EditText;->setSingleLine(Z)V

    .line 477
    iget-boolean p2, p0, Lcom/hltz/classreminder/MainActivity;->darkMode:Z

    if-eqz p2, :cond_0

    const-string p2, "#2B2930"

    goto :goto_0

    :cond_0
    const-string p2, "#FFFFFF"

    :goto_0
    const/16 p3, 0xa

    invoke-direct {p0, p3}, Lcom/hltz/classreminder/MainActivity;->dp(I)I

    move-result v1

    invoke-direct {p0, p2, v1}, Lcom/hltz/classreminder/MainActivity;->roundRect(Ljava/lang/String;I)Landroid/graphics/drawable/GradientDrawable;

    move-result-object p2

    invoke-virtual {v0, p2}, Landroid/widget/EditText;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 478
    const/16 p2, 0xc

    invoke-direct {p0, p2}, Lcom/hltz/classreminder/MainActivity;->dp(I)I

    move-result v1

    invoke-direct {p0, p3}, Lcom/hltz/classreminder/MainActivity;->dp(I)I

    move-result v2

    invoke-direct {p0, p2}, Lcom/hltz/classreminder/MainActivity;->dp(I)I

    move-result p2

    invoke-direct {p0, p3}, Lcom/hltz/classreminder/MainActivity;->dp(I)I

    move-result p3

    invoke-virtual {v0, v1, v2, p2, p3}, Landroid/widget/EditText;->setPadding(IIII)V

    .line 479
    const-string p2, "#111827"

    const-string p3, "#E5E7EB"

    invoke-direct {p0, p2, p3}, Lcom/hltz/classreminder/MainActivity;->c(Ljava/lang/String;Ljava/lang/String;)I

    move-result p2

    invoke-virtual {v0, p2}, Landroid/widget/EditText;->setTextColor(I)V

    .line 480
    const-string p2, "#9CA3AF"

    const-string p3, "#625B71"

    invoke-direct {p0, p2, p3}, Lcom/hltz/classreminder/MainActivity;->c(Ljava/lang/String;Ljava/lang/String;)I

    move-result p2

    invoke-virtual {v0, p2}, Landroid/widget/EditText;->setHintTextColor(I)V

    .line 481
    new-instance p2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 p3, -0x1

    const/4 v1, -0x2

    invoke-direct {p2, p3, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 482
    const/4 p3, 0x6

    invoke-direct {p0, p3}, Lcom/hltz/classreminder/MainActivity;->dp(I)I

    move-result p3

    iput p3, p2, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 483
    invoke-virtual {p1, v0, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 484
    return-object v0
.end method

.method private addLabel(Landroid/widget/LinearLayout;Ljava/lang/String;I)V
    .locals 3

    .line 461
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 462
    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 463
    const/high16 p2, 0x41400000    # 12.0f

    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setTextSize(F)V

    .line 464
    const-string p2, "#49454F"

    const-string v1, "#9CA3AF"

    invoke-direct {p0, p2, v1}, Lcom/hltz/classreminder/MainActivity;->c(Ljava/lang/String;Ljava/lang/String;)I

    move-result p2

    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 465
    new-instance p2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x1

    const/4 v2, -0x2

    invoke-direct {p2, v1, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 466
    iput p3, p2, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 467
    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 468
    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 469
    return-void
.end method

.method private appVersion()Ljava/lang/String;
    .locals 3

    .line 127
    :try_start_0
    invoke-virtual {p0}, Lcom/hltz/classreminder/MainActivity;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    invoke-virtual {p0}, Lcom/hltz/classreminder/MainActivity;->getPackageName()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object v0

    iget-object v0, v0, Landroid/content/pm/PackageInfo;->versionName:Ljava/lang/String;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    .line 128
    :catch_0
    move-exception v0

    .line 129
    const-string v0, "3.6"

    return-object v0
.end method

.method private borderRect(Ljava/lang/String;Ljava/lang/String;)Landroid/graphics/drawable/GradientDrawable;
    .locals 1

    .line 503
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 504
    invoke-static {p1}, Lcom/hltz/classreminder/Shell$Palette;->color(Ljava/lang/String;)I

    move-result p1

    invoke-virtual {v0, p1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 505
    const/4 p1, 0x5

    invoke-direct {p0, p1}, Lcom/hltz/classreminder/MainActivity;->dp(I)I

    move-result p1

    int-to-float p1, p1

    invoke-virtual {v0, p1}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 506
    const/4 p1, 0x1

    invoke-direct {p0, p1}, Lcom/hltz/classreminder/MainActivity;->dp(I)I

    move-result p1

    invoke-static {p2}, Lcom/hltz/classreminder/Shell$Palette;->color(Ljava/lang/String;)I

    move-result p2

    invoke-virtual {v0, p1, p2}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 507
    return-object v0
.end method

.method private buildUi()Landroid/view/View;
    .locals 17

    .line 136
    move-object/from16 v0, p0

    new-instance v1, Landroid/widget/ScrollView;

    invoke-direct {v1, v0}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 137
    const-string v2, "#FFF8FF"

    const-string v3, "#141218"

    invoke-direct {v0, v2, v3}, Lcom/hltz/classreminder/MainActivity;->c(Ljava/lang/String;Ljava/lang/String;)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/widget/ScrollView;->setBackgroundColor(I)V

    .line 139
    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 140
    const/4 v3, 0x1

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 141
    const/16 v4, 0xe

    invoke-direct {v0, v4}, Lcom/hltz/classreminder/MainActivity;->dp(I)I

    move-result v5

    invoke-direct {v0, v4}, Lcom/hltz/classreminder/MainActivity;->dp(I)I

    move-result v6

    invoke-direct {v0, v4}, Lcom/hltz/classreminder/MainActivity;->dp(I)I

    move-result v7

    const/16 v8, 0x12

    invoke-direct {v0, v8}, Lcom/hltz/classreminder/MainActivity;->dp(I)I

    move-result v8

    invoke-virtual {v2, v5, v6, v7, v8}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 142
    new-instance v5, Landroid/view/ViewGroup$LayoutParams;

    const/4 v6, -0x1

    const/4 v7, -0x2

    invoke-direct {v5, v6, v7}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v2, v5}, Landroid/widget/ScrollView;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 145
    new-instance v5, Landroid/widget/LinearLayout;

    invoke-direct {v5, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 146
    invoke-virtual {v5, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 147
    const/16 v8, 0x14

    invoke-direct {v0, v8}, Lcom/hltz/classreminder/MainActivity;->dp(I)I

    move-result v8

    const-string v9, "#6750A4"

    const-string v10, "#6750A4"

    invoke-direct {v0, v9, v10, v8}, Lcom/hltz/classreminder/MainActivity;->gradientCards(Ljava/lang/String;Ljava/lang/String;I)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v8

    invoke-virtual {v5, v8}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 148
    const/16 v8, 0x10

    invoke-direct {v0, v8}, Lcom/hltz/classreminder/MainActivity;->dp(I)I

    move-result v9

    invoke-direct {v0, v4}, Lcom/hltz/classreminder/MainActivity;->dp(I)I

    move-result v10

    invoke-direct {v0, v4}, Lcom/hltz/classreminder/MainActivity;->dp(I)I

    move-result v11

    const/16 v12, 0xc

    invoke-direct {v0, v12}, Lcom/hltz/classreminder/MainActivity;->dp(I)I

    move-result v13

    invoke-virtual {v5, v9, v10, v11, v13}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 149
    const/4 v9, 0x6

    invoke-direct {v0, v9}, Lcom/hltz/classreminder/MainActivity;->dp(I)I

    move-result v10

    int-to-float v10, v10

    invoke-virtual {v5, v10}, Landroid/widget/LinearLayout;->setElevation(F)V

    .line 150
    new-instance v10, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v10, v6, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 151
    const/16 v11, 0xa

    invoke-direct {v0, v11}, Lcom/hltz/classreminder/MainActivity;->dp(I)I

    move-result v13

    iput v13, v10, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 152
    invoke-virtual {v2, v5, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 154
    new-instance v10, Landroid/widget/TextView;

    invoke-direct {v10, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v10, v0, Lcom/hltz/classreminder/MainActivity;->tvWeather:Landroid/widget/TextView;

    .line 155
    iget-object v10, v0, Lcom/hltz/classreminder/MainActivity;->tvWeather:Landroid/widget/TextView;

    const/high16 v13, 0x41400000    # 12.0f

    invoke-virtual {v10, v13}, Landroid/widget/TextView;->setTextSize(F)V

    .line 156
    iget-object v10, v0, Lcom/hltz/classreminder/MainActivity;->tvWeather:Landroid/widget/TextView;

    const-string v14, "#92400E"

    invoke-static {v14}, Lcom/hltz/classreminder/Shell$Palette;->color(Ljava/lang/String;)I

    move-result v14

    invoke-virtual {v10, v14}, Landroid/widget/TextView;->setTextColor(I)V

    .line 157
    iget-object v10, v0, Lcom/hltz/classreminder/MainActivity;->tvWeather:Landroid/widget/TextView;

    const-string v14, "#FEF3C7"

    invoke-direct {v0, v11}, Lcom/hltz/classreminder/MainActivity;->dp(I)I

    move-result v15

    invoke-direct {v0, v14, v15}, Lcom/hltz/classreminder/MainActivity;->roundRect(Ljava/lang/String;I)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v14

    invoke-virtual {v10, v14}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 158
    iget-object v10, v0, Lcom/hltz/classreminder/MainActivity;->tvWeather:Landroid/widget/TextView;

    invoke-direct {v0, v12}, Lcom/hltz/classreminder/MainActivity;->dp(I)I

    move-result v14

    const/16 v15, 0x8

    invoke-direct {v0, v15}, Lcom/hltz/classreminder/MainActivity;->dp(I)I

    move-result v11

    invoke-direct {v0, v12}, Lcom/hltz/classreminder/MainActivity;->dp(I)I

    move-result v9

    invoke-direct {v0, v15}, Lcom/hltz/classreminder/MainActivity;->dp(I)I

    move-result v12

    invoke-virtual {v10, v14, v11, v9, v12}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 159
    iget-object v9, v0, Lcom/hltz/classreminder/MainActivity;->tvWeather:Landroid/widget/TextView;

    invoke-virtual {v9, v15}, Landroid/widget/TextView;->setVisibility(I)V

    .line 160
    new-instance v9, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v9, v6, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 161
    invoke-direct {v0, v15}, Lcom/hltz/classreminder/MainActivity;->dp(I)I

    move-result v10

    iput v10, v9, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 162
    iget-object v10, v0, Lcom/hltz/classreminder/MainActivity;->tvWeather:Landroid/widget/TextView;

    invoke-virtual {v2, v10, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 164
    new-instance v9, Landroid/widget/LinearLayout;

    invoke-direct {v9, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 165
    const/4 v10, 0x0

    invoke-virtual {v9, v10}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 166
    invoke-virtual {v9, v8}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 167
    new-instance v11, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v11, v6, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v5, v9, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 169
    new-instance v11, Landroid/widget/TextView;

    invoke-direct {v11, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 170
    const-string v12, "课表通"

    invoke-virtual {v11, v12}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 171
    const/high16 v12, 0x41a00000    # 20.0f

    invoke-virtual {v11, v12}, Landroid/widget/TextView;->setTextSize(F)V

    .line 172
    const/4 v12, 0x0

    invoke-virtual {v11, v12, v3}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    .line 173
    invoke-virtual {v11, v6}, Landroid/widget/TextView;->setTextColor(I)V

    .line 174
    new-instance v12, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v14, 0x3f800000    # 1.0f

    invoke-direct {v12, v10, v7, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v9, v11, v12}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 176
    new-instance v11, Landroid/widget/TextView;

    invoke-direct {v11, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 177
    const-string v12, "\ud83d\udcca \u6210\u7ee9"

    invoke-virtual {v11, v12}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 178
    invoke-virtual {v11, v13}, Landroid/widget/TextView;->setTextSize(F)V

    .line 179
    invoke-virtual {v11, v6}, Landroid/widget/TextView;->setTextColor(I)V

    .line 180
    invoke-direct {v0, v15}, Lcom/hltz/classreminder/MainActivity;->dp(I)I

    move-result v12

    const/4 v8, 0x4

    invoke-direct {v0, v8}, Lcom/hltz/classreminder/MainActivity;->dp(I)I

    move-result v14

    invoke-direct {v0, v15}, Lcom/hltz/classreminder/MainActivity;->dp(I)I

    move-result v7

    invoke-direct {v0, v8}, Lcom/hltz/classreminder/MainActivity;->dp(I)I

    move-result v4

    invoke-virtual {v11, v12, v14, v7, v4}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 181
    new-instance v4, Lcom/hltz/classreminder/MainActivity$$ExternalSyntheticLambda2;

    invoke-direct {v4, v0}, Lcom/hltz/classreminder/MainActivity$$ExternalSyntheticLambda2;-><init>(Lcom/hltz/classreminder/MainActivity;)V

    invoke-virtual {v11, v4}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 182
    invoke-virtual {v9, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 184
    new-instance v4, Landroid/widget/TextView;

    invoke-direct {v4, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 185
    const-string v7, "\ud83d\udcda \u5b66\u4e60\u901a"

    invoke-virtual {v4, v7}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 186
    invoke-virtual {v4, v13}, Landroid/widget/TextView;->setTextSize(F)V

    .line 187
    invoke-virtual {v4, v6}, Landroid/widget/TextView;->setTextColor(I)V

    .line 188
    invoke-direct {v0, v15}, Lcom/hltz/classreminder/MainActivity;->dp(I)I

    move-result v7

    invoke-direct {v0, v8}, Lcom/hltz/classreminder/MainActivity;->dp(I)I

    move-result v11

    invoke-direct {v0, v15}, Lcom/hltz/classreminder/MainActivity;->dp(I)I

    move-result v12

    invoke-direct {v0, v8}, Lcom/hltz/classreminder/MainActivity;->dp(I)I

    move-result v14

    invoke-virtual {v4, v7, v11, v12, v14}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 189
    new-instance v7, Lcom/hltz/classreminder/MainActivity$$ExternalSyntheticLambda4;

    invoke-direct {v7, v0}, Lcom/hltz/classreminder/MainActivity$$ExternalSyntheticLambda4;-><init>(Lcom/hltz/classreminder/MainActivity;)V

    invoke-virtual {v4, v7}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 190
    invoke-virtual {v9, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 192
    new-instance v4, Landroid/widget/TextView;

    invoke-direct {v4, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 193
    const-string v7, "\u2699 \u8bbe\u7f6e"

    invoke-virtual {v4, v7}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 194
    invoke-virtual {v4, v13}, Landroid/widget/TextView;->setTextSize(F)V

    .line 195
    invoke-virtual {v4, v6}, Landroid/widget/TextView;->setTextColor(I)V

    .line 196
    invoke-direct {v0, v15}, Lcom/hltz/classreminder/MainActivity;->dp(I)I

    move-result v7

    invoke-direct {v0, v8}, Lcom/hltz/classreminder/MainActivity;->dp(I)I

    move-result v11

    invoke-direct {v0, v15}, Lcom/hltz/classreminder/MainActivity;->dp(I)I

    move-result v12

    invoke-direct {v0, v8}, Lcom/hltz/classreminder/MainActivity;->dp(I)I

    move-result v14

    invoke-virtual {v4, v7, v11, v12, v14}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 197
    invoke-virtual {v9, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 199
    new-instance v7, Landroid/widget/TextView;

    invoke-direct {v7, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 200
    const-string v11, "\ud83d\udd04 \u5237\u65b0"

    invoke-virtual {v7, v11}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 201
    invoke-virtual {v7, v13}, Landroid/widget/TextView;->setTextSize(F)V

    .line 202
    invoke-virtual {v7, v6}, Landroid/widget/TextView;->setTextColor(I)V

    .line 203
    invoke-direct {v0, v15}, Lcom/hltz/classreminder/MainActivity;->dp(I)I

    move-result v11

    invoke-direct {v0, v8}, Lcom/hltz/classreminder/MainActivity;->dp(I)I

    move-result v12

    const/4 v14, 0x2

    invoke-direct {v0, v14}, Lcom/hltz/classreminder/MainActivity;->dp(I)I

    move-result v6

    invoke-direct {v0, v8}, Lcom/hltz/classreminder/MainActivity;->dp(I)I

    move-result v14

    invoke-virtual {v7, v11, v12, v6, v14}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 204
    new-instance v6, Lcom/hltz/classreminder/MainActivity$$ExternalSyntheticLambda5;

    invoke-direct {v6, v0}, Lcom/hltz/classreminder/MainActivity$$ExternalSyntheticLambda5;-><init>(Lcom/hltz/classreminder/MainActivity;)V

    invoke-virtual {v7, v6}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 205
    invoke-virtual {v9, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 207
    new-instance v6, Landroid/widget/TextView;

    invoke-direct {v6, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 208
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "v"

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-direct/range {p0 .. p0}, Lcom/hltz/classreminder/MainActivity;->appVersion()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v9, " \u00b7 \u8bfe\u8868 \u00b7 \u63d0\u9192 \u00b7 \u6210\u7ee9 \u00b7 \u5b66\u4e60\u901a"

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 209
    const/high16 v7, 0x41300000    # 11.0f

    invoke-virtual {v6, v7}, Landroid/widget/TextView;->setTextSize(F)V

    .line 210
    const-string v9, "#E0E7FF"

    invoke-static {v9}, Lcom/hltz/classreminder/Shell$Palette;->color(Ljava/lang/String;)I

    move-result v9

    invoke-virtual {v6, v9}, Landroid/widget/TextView;->setTextColor(I)V

    .line 211
    invoke-direct {v0, v8}, Lcom/hltz/classreminder/MainActivity;->dp(I)I

    move-result v9

    invoke-virtual {v6, v10, v9, v10, v10}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 212
    invoke-virtual {v5, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 215
    new-instance v5, Landroid/widget/LinearLayout;

    invoke-direct {v5, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v5, v0, Lcom/hltz/classreminder/MainActivity;->settingsPanel:Landroid/widget/LinearLayout;

    .line 216
    iget-object v5, v0, Lcom/hltz/classreminder/MainActivity;->settingsPanel:Landroid/widget/LinearLayout;

    invoke-virtual {v5, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 217
    iget-object v5, v0, Lcom/hltz/classreminder/MainActivity;->settingsPanel:Landroid/widget/LinearLayout;

    invoke-virtual {v5, v15}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 218
    iget-object v5, v0, Lcom/hltz/classreminder/MainActivity;->settingsPanel:Landroid/widget/LinearLayout;

    iget-boolean v6, v0, Lcom/hltz/classreminder/MainActivity;->darkMode:Z

    if-eqz v6, :cond_0

    const-string v6, "#2B2930"

    goto :goto_0

    :cond_0
    const-string v6, "#FFFFFF"

    :goto_0
    const/16 v9, 0xe

    invoke-direct {v0, v9}, Lcom/hltz/classreminder/MainActivity;->dp(I)I

    move-result v11

    invoke-direct {v0, v6, v11}, Lcom/hltz/classreminder/MainActivity;->roundRect(Ljava/lang/String;I)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v6

    invoke-virtual {v5, v6}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 219
    iget-object v5, v0, Lcom/hltz/classreminder/MainActivity;->settingsPanel:Landroid/widget/LinearLayout;

    const/16 v6, 0xc

    invoke-direct {v0, v6}, Lcom/hltz/classreminder/MainActivity;->dp(I)I

    move-result v9

    const/4 v11, 0x6

    invoke-direct {v0, v11}, Lcom/hltz/classreminder/MainActivity;->dp(I)I

    move-result v12

    invoke-direct {v0, v6}, Lcom/hltz/classreminder/MainActivity;->dp(I)I

    move-result v11

    const/16 v6, 0xa

    invoke-direct {v0, v6}, Lcom/hltz/classreminder/MainActivity;->dp(I)I

    move-result v14

    invoke-virtual {v5, v9, v12, v11, v14}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 220
    iget-object v5, v0, Lcom/hltz/classreminder/MainActivity;->settingsPanel:Landroid/widget/LinearLayout;

    const/4 v6, 0x3

    invoke-direct {v0, v6}, Lcom/hltz/classreminder/MainActivity;->dp(I)I

    move-result v6

    int-to-float v6, v6

    invoke-virtual {v5, v6}, Landroid/widget/LinearLayout;->setElevation(F)V

    .line 222
    new-instance v5, Landroid/widget/CheckBox;

    invoke-direct {v5, v0}, Landroid/widget/CheckBox;-><init>(Landroid/content/Context;)V

    .line 223
    const-string v6, "\u6df1\u8272\u6a21\u5f0f\uff08\u53ef\u9009\uff09"

    invoke-virtual {v5, v6}, Landroid/widget/CheckBox;->setText(Ljava/lang/CharSequence;)V

    .line 224
    invoke-virtual {v5, v13}, Landroid/widget/CheckBox;->setTextSize(F)V

    .line 225
    const-string v6, "#49454F"

    const-string v9, "#9CA3AF"

    invoke-direct {v0, v6, v9}, Lcom/hltz/classreminder/MainActivity;->c(Ljava/lang/String;Ljava/lang/String;)I

    move-result v11

    invoke-virtual {v5, v11}, Landroid/widget/CheckBox;->setTextColor(I)V

    .line 226
    iget-boolean v11, v0, Lcom/hltz/classreminder/MainActivity;->darkMode:Z

    invoke-virtual {v5, v11}, Landroid/widget/CheckBox;->setChecked(Z)V

    .line 227
    new-instance v11, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v12, -0x1

    const/4 v14, -0x2

    invoke-direct {v11, v12, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 228
    const/4 v12, 0x6

    invoke-direct {v0, v12}, Lcom/hltz/classreminder/MainActivity;->dp(I)I

    move-result v14

    iput v14, v11, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 229
    iget-object v12, v0, Lcom/hltz/classreminder/MainActivity;->settingsPanel:Landroid/widget/LinearLayout;

    invoke-virtual {v12, v5, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 230
    new-instance v11, Lcom/hltz/classreminder/MainActivity$$ExternalSyntheticLambda6;

    invoke-direct {v11, v0}, Lcom/hltz/classreminder/MainActivity$$ExternalSyntheticLambda6;-><init>(Lcom/hltz/classreminder/MainActivity;)V

    invoke-virtual {v5, v11}, Landroid/widget/CheckBox;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 238
    new-instance v5, Landroid/widget/CheckBox;

    invoke-direct {v5, v0}, Landroid/widget/CheckBox;-><init>(Landroid/content/Context;)V

    .line 239
    const-string v11, "\u4e0b\u96e8\u63d0\u9192\uff08\u53ef\u9009\uff09"

    invoke-virtual {v5, v11}, Landroid/widget/CheckBox;->setText(Ljava/lang/CharSequence;)V

    .line 240
    invoke-virtual {v5, v13}, Landroid/widget/CheckBox;->setTextSize(F)V

    .line 241
    invoke-direct {v0, v6, v9}, Lcom/hltz/classreminder/MainActivity;->c(Ljava/lang/String;Ljava/lang/String;)I

    move-result v11

    invoke-virtual {v5, v11}, Landroid/widget/CheckBox;->setTextColor(I)V

    .line 242
    iget-boolean v11, v0, Lcom/hltz/classreminder/MainActivity;->weatherEnabled:Z

    invoke-virtual {v5, v11}, Landroid/widget/CheckBox;->setChecked(Z)V

    .line 243
    new-instance v11, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v12, -0x1

    const/4 v14, -0x2

    invoke-direct {v11, v12, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 244
    const/4 v12, 0x2

    invoke-direct {v0, v12}, Lcom/hltz/classreminder/MainActivity;->dp(I)I

    move-result v14

    iput v14, v11, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 245
    iget-object v12, v0, Lcom/hltz/classreminder/MainActivity;->settingsPanel:Landroid/widget/LinearLayout;

    invoke-virtual {v12, v5, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 246
    new-instance v11, Lcom/hltz/classreminder/MainActivity$$ExternalSyntheticLambda7;

    invoke-direct {v11, v0}, Lcom/hltz/classreminder/MainActivity$$ExternalSyntheticLambda7;-><init>(Lcom/hltz/classreminder/MainActivity;)V

    invoke-virtual {v5, v11}, Landroid/widget/CheckBox;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 256
    iget-object v5, v0, Lcom/hltz/classreminder/MainActivity;->settingsPanel:Landroid/widget/LinearLayout;

    const-string v11, "\u5b66\u53f7 / \u8d26\u53f7"

    const/16 v12, 0xa

    invoke-direct {v0, v12}, Lcom/hltz/classreminder/MainActivity;->dp(I)I

    move-result v14

    invoke-direct {v0, v5, v11, v14}, Lcom/hltz/classreminder/MainActivity;->addLabel(Landroid/widget/LinearLayout;Ljava/lang/String;I)V

    .line 257
    iget-object v5, v0, Lcom/hltz/classreminder/MainActivity;->settingsPanel:Landroid/widget/LinearLayout;

    const-string v11, "\u8bf7\u8f93\u5165\u5b66\u53f7"

    invoke-direct {v0, v5, v11, v3}, Lcom/hltz/classreminder/MainActivity;->addField(Landroid/widget/LinearLayout;Ljava/lang/String;I)Landroid/widget/EditText;

    move-result-object v5

    iput-object v5, v0, Lcom/hltz/classreminder/MainActivity;->etAccount:Landroid/widget/EditText;

    .line 259
    iget-object v5, v0, Lcom/hltz/classreminder/MainActivity;->settingsPanel:Landroid/widget/LinearLayout;

    const-string v11, "\u5bc6\u7801"

    invoke-direct {v0, v12}, Lcom/hltz/classreminder/MainActivity;->dp(I)I

    move-result v14

    invoke-direct {v0, v5, v11, v14}, Lcom/hltz/classreminder/MainActivity;->addLabel(Landroid/widget/LinearLayout;Ljava/lang/String;I)V

    .line 260
    iget-object v5, v0, Lcom/hltz/classreminder/MainActivity;->settingsPanel:Landroid/widget/LinearLayout;

    const-string v11, "\u8bf7\u8f93\u5165\u5bc6\u7801"

    const/16 v14, 0x81

    invoke-direct {v0, v5, v11, v14}, Lcom/hltz/classreminder/MainActivity;->addField(Landroid/widget/LinearLayout;Ljava/lang/String;I)Landroid/widget/EditText;

    move-result-object v5

    iput-object v5, v0, Lcom/hltz/classreminder/MainActivity;->etPassword:Landroid/widget/EditText;

    .line 263
    iget-object v5, v0, Lcom/hltz/classreminder/MainActivity;->settingsPanel:Landroid/widget/LinearLayout;

    const-string v11, "\u548c\u98ce\u5929\u6c14 Key\uff08\u53ef\u9009\uff0c\u7cbe\u786e\u5230\u5c0f\u65f6\u7684\u4e0b\u96e8\u63d0\u9192\uff09"

    invoke-direct {v0, v12}, Lcom/hltz/classreminder/MainActivity;->dp(I)I

    move-result v14

    invoke-direct {v0, v5, v11, v14}, Lcom/hltz/classreminder/MainActivity;->addLabel(Landroid/widget/LinearLayout;Ljava/lang/String;I)V

    .line 264
    iget-object v5, v0, Lcom/hltz/classreminder/MainActivity;->settingsPanel:Landroid/widget/LinearLayout;

    const-string v11, "\u5728 console.qweather.com \u514d\u8d39\u7533\u8bf7\u540e\u586b\u5165"

    invoke-direct {v0, v5, v11, v3}, Lcom/hltz/classreminder/MainActivity;->addField(Landroid/widget/LinearLayout;Ljava/lang/String;I)Landroid/widget/EditText;

    move-result-object v5

    iput-object v5, v0, Lcom/hltz/classreminder/MainActivity;->etQweather:Landroid/widget/EditText;

    .line 265
    iget-object v5, v0, Lcom/hltz/classreminder/MainActivity;->etQweather:Landroid/widget/EditText;

    iget-object v11, v0, Lcom/hltz/classreminder/MainActivity;->store:Lcom/hltz/classreminder/Store;

    invoke-virtual {v11}, Lcom/hltz/classreminder/Store;->qweatherKey()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v5, v11}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 267
    iget-object v5, v0, Lcom/hltz/classreminder/MainActivity;->settingsPanel:Landroid/widget/LinearLayout;

    const-string v11, "\u63d0\u524d\u591a\u5c11\u5206\u949f\u63d0\u9192"

    const/16 v12, 0xa

    invoke-direct {v0, v12}, Lcom/hltz/classreminder/MainActivity;->dp(I)I

    move-result v14

    invoke-direct {v0, v5, v11, v14}, Lcom/hltz/classreminder/MainActivity;->addLabel(Landroid/widget/LinearLayout;Ljava/lang/String;I)V

    .line 269
    new-instance v5, Landroid/widget/CheckBox;

    invoke-direct {v5, v0}, Landroid/widget/CheckBox;-><init>(Landroid/content/Context;)V

    iput-object v5, v0, Lcom/hltz/classreminder/MainActivity;->cbCustom:Landroid/widget/CheckBox;

    .line 270
    iget-object v5, v0, Lcom/hltz/classreminder/MainActivity;->cbCustom:Landroid/widget/CheckBox;

    const-string v11, "\u81ea\u5b9a\u4e49\u63d0\u524d\u65f6\u95f4\uff08\u9ed8\u8ba4\u5173\u95ed\uff0c\u56fa\u5b9a\u63d0\u524d 20 \u5206\u949f\uff09"

    invoke-virtual {v5, v11}, Landroid/widget/CheckBox;->setText(Ljava/lang/CharSequence;)V

    .line 271
    iget-object v5, v0, Lcom/hltz/classreminder/MainActivity;->cbCustom:Landroid/widget/CheckBox;

    invoke-virtual {v5, v7}, Landroid/widget/CheckBox;->setTextSize(F)V

    .line 272
    iget-object v5, v0, Lcom/hltz/classreminder/MainActivity;->cbCustom:Landroid/widget/CheckBox;

    invoke-direct {v0, v6, v9}, Lcom/hltz/classreminder/MainActivity;->c(Ljava/lang/String;Ljava/lang/String;)I

    move-result v11

    invoke-virtual {v5, v11}, Landroid/widget/CheckBox;->setTextColor(I)V

    .line 273
    iget-object v5, v0, Lcom/hltz/classreminder/MainActivity;->cbCustom:Landroid/widget/CheckBox;

    iget-boolean v11, v0, Lcom/hltz/classreminder/MainActivity;->customAdvance:Z

    invoke-virtual {v5, v11}, Landroid/widget/CheckBox;->setChecked(Z)V

    .line 274
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v11, -0x1

    const/4 v12, -0x2

    invoke-direct {v5, v11, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 275
    invoke-direct {v0, v8}, Lcom/hltz/classreminder/MainActivity;->dp(I)I

    move-result v8

    iput v8, v5, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 276
    iget-object v8, v0, Lcom/hltz/classreminder/MainActivity;->settingsPanel:Landroid/widget/LinearLayout;

    iget-object v11, v0, Lcom/hltz/classreminder/MainActivity;->cbCustom:Landroid/widget/CheckBox;

    invoke-virtual {v8, v11, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 278
    iget-object v5, v0, Lcom/hltz/classreminder/MainActivity;->settingsPanel:Landroid/widget/LinearLayout;

    const-string v8, "\u9ed8\u8ba4 20"

    const/4 v11, 0x2

    invoke-direct {v0, v5, v8, v11}, Lcom/hltz/classreminder/MainActivity;->addField(Landroid/widget/LinearLayout;Ljava/lang/String;I)Landroid/widget/EditText;

    move-result-object v5

    iput-object v5, v0, Lcom/hltz/classreminder/MainActivity;->etAdvance:Landroid/widget/EditText;

    .line 279
    iget-object v5, v0, Lcom/hltz/classreminder/MainActivity;->store:Lcom/hltz/classreminder/Store;

    invoke-virtual {v5}, Lcom/hltz/classreminder/Store;->advanceMinutes()I

    move-result v5

    if-lez v5, :cond_1

    iget-object v5, v0, Lcom/hltz/classreminder/MainActivity;->store:Lcom/hltz/classreminder/Store;

    invoke-virtual {v5}, Lcom/hltz/classreminder/Store;->advanceMinutes()I

    move-result v5

    goto :goto_1

    :cond_1
    const/16 v5, 0x14

    .line 280
    :goto_1
    iget-object v8, v0, Lcom/hltz/classreminder/MainActivity;->etAdvance:Landroid/widget/EditText;

    invoke-static {v5}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v8, v5}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 281
    iget-object v5, v0, Lcom/hltz/classreminder/MainActivity;->etAdvance:Landroid/widget/EditText;

    iget-boolean v8, v0, Lcom/hltz/classreminder/MainActivity;->customAdvance:Z

    if-eqz v8, :cond_2

    move v15, v10

    :cond_2
    invoke-virtual {v5, v15}, Landroid/widget/EditText;->setVisibility(I)V

    .line 283
    iget-object v5, v0, Lcom/hltz/classreminder/MainActivity;->cbCustom:Landroid/widget/CheckBox;

    new-instance v8, Lcom/hltz/classreminder/MainActivity$$ExternalSyntheticLambda8;

    invoke-direct {v8, v0}, Lcom/hltz/classreminder/MainActivity$$ExternalSyntheticLambda8;-><init>(Lcom/hltz/classreminder/MainActivity;)V

    invoke-virtual {v5, v8}, Landroid/widget/CheckBox;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 297
    new-instance v5, Landroid/widget/Button;

    invoke-direct {v5, v0}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    iput-object v5, v0, Lcom/hltz/classreminder/MainActivity;->btnSync:Landroid/widget/Button;

    .line 298
    iget-object v5, v0, Lcom/hltz/classreminder/MainActivity;->btnSync:Landroid/widget/Button;

    const-string v8, "\u4fdd\u5b58\u5e76\u540c\u6b65\u8bfe\u8868"

    invoke-virtual {v5, v8}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 299
    iget-object v5, v0, Lcom/hltz/classreminder/MainActivity;->btnSync:Landroid/widget/Button;

    invoke-virtual {v5, v10}, Landroid/widget/Button;->setAllCaps(Z)V

    .line 300
    iget-object v5, v0, Lcom/hltz/classreminder/MainActivity;->btnSync:Landroid/widget/Button;

    const/high16 v8, 0x41700000    # 15.0f

    invoke-virtual {v5, v8}, Landroid/widget/Button;->setTextSize(F)V

    .line 301
    iget-object v5, v0, Lcom/hltz/classreminder/MainActivity;->btnSync:Landroid/widget/Button;

    const/4 v8, -0x1

    invoke-virtual {v5, v8}, Landroid/widget/Button;->setTextColor(I)V

    .line 302
    iget-object v5, v0, Lcom/hltz/classreminder/MainActivity;->btnSync:Landroid/widget/Button;

    const-string v8, "#6750A4"

    const/16 v11, 0xc

    invoke-direct {v0, v11}, Lcom/hltz/classreminder/MainActivity;->dp(I)I

    move-result v12

    const-string v11, "#6750A4"

    invoke-direct {v0, v11, v8, v12}, Lcom/hltz/classreminder/MainActivity;->gradientCards(Ljava/lang/String;Ljava/lang/String;I)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v8

    invoke-virtual {v5, v8}, Landroid/widget/Button;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 303
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v8, 0x2e

    invoke-direct {v0, v8}, Lcom/hltz/classreminder/MainActivity;->dp(I)I

    move-result v8

    const/4 v11, -0x1

    invoke-direct {v5, v11, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 304
    const/16 v8, 0xe

    invoke-direct {v0, v8}, Lcom/hltz/classreminder/MainActivity;->dp(I)I

    move-result v11

    iput v11, v5, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 305
    iget-object v8, v0, Lcom/hltz/classreminder/MainActivity;->btnSync:Landroid/widget/Button;

    invoke-virtual {v8, v5}, Landroid/widget/Button;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 306
    iget-object v5, v0, Lcom/hltz/classreminder/MainActivity;->btnSync:Landroid/widget/Button;

    new-instance v8, Lcom/hltz/classreminder/MainActivity$$ExternalSyntheticLambda9;

    invoke-direct {v8, v0}, Lcom/hltz/classreminder/MainActivity$$ExternalSyntheticLambda9;-><init>(Lcom/hltz/classreminder/MainActivity;)V

    invoke-virtual {v5, v8}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 307
    iget-object v5, v0, Lcom/hltz/classreminder/MainActivity;->settingsPanel:Landroid/widget/LinearLayout;

    iget-object v8, v0, Lcom/hltz/classreminder/MainActivity;->btnSync:Landroid/widget/Button;

    invoke-virtual {v5, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 309
    new-instance v5, Landroid/widget/TextView;

    invoke-direct {v5, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v5, v0, Lcom/hltz/classreminder/MainActivity;->tvStatus:Landroid/widget/TextView;

    .line 310
    iget-object v5, v0, Lcom/hltz/classreminder/MainActivity;->tvStatus:Landroid/widget/TextView;

    invoke-virtual {v5, v13}, Landroid/widget/TextView;->setTextSize(F)V

    .line 311
    iget-object v5, v0, Lcom/hltz/classreminder/MainActivity;->tvStatus:Landroid/widget/TextView;

    const-string v8, "#49454F"

    const-string v11, "#D1D5DB"

    invoke-direct {v0, v8, v11}, Lcom/hltz/classreminder/MainActivity;->c(Ljava/lang/String;Ljava/lang/String;)I

    move-result v12

    invoke-virtual {v5, v12}, Landroid/widget/TextView;->setTextColor(I)V

    .line 312
    iget-object v5, v0, Lcom/hltz/classreminder/MainActivity;->tvStatus:Landroid/widget/TextView;

    const/4 v12, 0x2

    invoke-direct {v0, v12}, Lcom/hltz/classreminder/MainActivity;->dp(I)I

    move-result v14

    int-to-float v12, v14

    const/high16 v14, 0x3f800000    # 1.0f

    invoke-virtual {v5, v12, v14}, Landroid/widget/TextView;->setLineSpacing(FF)V

    .line 313
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v12, -0x1

    const/4 v14, -0x2

    invoke-direct {v5, v12, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 314
    const/16 v12, 0xa

    invoke-direct {v0, v12}, Lcom/hltz/classreminder/MainActivity;->dp(I)I

    move-result v14

    iput v14, v5, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 315
    iget-object v12, v0, Lcom/hltz/classreminder/MainActivity;->settingsPanel:Landroid/widget/LinearLayout;

    iget-object v14, v0, Lcom/hltz/classreminder/MainActivity;->tvStatus:Landroid/widget/TextView;

    invoke-virtual {v12, v14, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 317
    new-instance v5, Lcom/hltz/classreminder/MainActivity$$ExternalSyntheticLambda10;

    invoke-direct {v5, v0}, Lcom/hltz/classreminder/MainActivity$$ExternalSyntheticLambda10;-><init>(Lcom/hltz/classreminder/MainActivity;)V

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 323
    new-instance v4, Landroid/widget/LinearLayout;

    invoke-direct {v4, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 324
    invoke-virtual {v4, v10}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 325
    const/16 v5, 0x10

    invoke-virtual {v4, v5}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 326
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v12, -0x1

    const/4 v14, -0x2

    invoke-direct {v5, v12, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 327
    const/4 v12, 0x6

    invoke-direct {v0, v12}, Lcom/hltz/classreminder/MainActivity;->dp(I)I

    move-result v14

    iput v14, v5, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 328
    invoke-virtual {v2, v4, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 330
    new-instance v5, Landroid/widget/TextView;

    invoke-direct {v5, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 331
    const-string v12, "\u5b66\u671f"

    invoke-virtual {v5, v12}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 332
    invoke-virtual {v5, v13}, Landroid/widget/TextView;->setTextSize(F)V

    .line 333
    const-string v12, "#625B71"

    invoke-direct {v0, v12, v9}, Lcom/hltz/classreminder/MainActivity;->c(Ljava/lang/String;Ljava/lang/String;)I

    move-result v14

    invoke-virtual {v5, v14}, Landroid/widget/TextView;->setTextColor(I)V

    .line 334
    invoke-virtual {v4, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 336
    new-instance v5, Landroid/widget/Spinner;

    invoke-direct {v5, v0}, Landroid/widget/Spinner;-><init>(Landroid/content/Context;)V

    iput-object v5, v0, Lcom/hltz/classreminder/MainActivity;->spTerm:Landroid/widget/Spinner;

    .line 337
    iget-object v5, v0, Lcom/hltz/classreminder/MainActivity;->spTerm:Landroid/widget/Spinner;

    new-instance v14, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v3, 0x3f800000    # 1.0f

    const/4 v15, -0x2

    invoke-direct {v14, v10, v15, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v4, v5, v14}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 339
    new-instance v3, Landroid/widget/TextView;

    invoke-direct {v3, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 340
    const-string v5, "\u5468\u6b21"

    invoke-virtual {v3, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 341
    invoke-virtual {v3, v13}, Landroid/widget/TextView;->setTextSize(F)V

    .line 342
    invoke-direct {v0, v12, v9}, Lcom/hltz/classreminder/MainActivity;->c(Ljava/lang/String;Ljava/lang/String;)I

    move-result v5

    invoke-virtual {v3, v5}, Landroid/widget/TextView;->setTextColor(I)V

    .line 343
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v13, -0x2

    invoke-direct {v5, v13, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 344
    const/16 v13, 0xa

    invoke-direct {v0, v13}, Lcom/hltz/classreminder/MainActivity;->dp(I)I

    move-result v13

    iput v13, v5, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 345
    invoke-virtual {v4, v3, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 347
    new-instance v3, Landroid/widget/Spinner;

    invoke-direct {v3, v0}, Landroid/widget/Spinner;-><init>(Landroid/content/Context;)V

    iput-object v3, v0, Lcom/hltz/classreminder/MainActivity;->spWeek:Landroid/widget/Spinner;

    .line 348
    iget-object v3, v0, Lcom/hltz/classreminder/MainActivity;->spWeek:Landroid/widget/Spinner;

    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v13, -0x2

    const/high16 v14, 0x3f800000    # 1.0f

    invoke-direct {v5, v10, v13, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v4, v3, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 350
    new-instance v3, Landroid/widget/TextView;

    invoke-direct {v3, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v3, v0, Lcom/hltz/classreminder/MainActivity;->tvWeekTip:Landroid/widget/TextView;

    .line 351
    iget-object v3, v0, Lcom/hltz/classreminder/MainActivity;->tvWeekTip:Landroid/widget/TextView;

    invoke-virtual {v3, v7}, Landroid/widget/TextView;->setTextSize(F)V

    .line 352
    iget-object v3, v0, Lcom/hltz/classreminder/MainActivity;->tvWeekTip:Landroid/widget/TextView;

    const-string v4, "#6750A4"

    const-string v5, "#D0BCFF"

    invoke-direct {v0, v4, v5}, Lcom/hltz/classreminder/MainActivity;->c(Ljava/lang/String;Ljava/lang/String;)I

    move-result v4

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setTextColor(I)V

    .line 353
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v4, -0x1

    const/4 v5, -0x2

    invoke-direct {v3, v4, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 354
    const/4 v4, 0x2

    invoke-direct {v0, v4}, Lcom/hltz/classreminder/MainActivity;->dp(I)I

    move-result v5

    iput v5, v3, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 355
    iget-object v4, v0, Lcom/hltz/classreminder/MainActivity;->tvWeekTip:Landroid/widget/TextView;

    invoke-virtual {v2, v4, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 358
    new-instance v3, Landroid/widget/CheckBox;

    invoke-direct {v3, v0}, Landroid/widget/CheckBox;-><init>(Landroid/content/Context;)V

    .line 359
    const-string v4, "\u5468\u672b\u81ea\u52a8\u5207\u6362\u5230\u4e0b\u4e00\u5468"

    invoke-virtual {v3, v4}, Landroid/widget/CheckBox;->setText(Ljava/lang/CharSequence;)V

    .line 360
    invoke-virtual {v3, v7}, Landroid/widget/CheckBox;->setTextSize(F)V

    .line 361
    invoke-direct {v0, v6, v9}, Lcom/hltz/classreminder/MainActivity;->c(Ljava/lang/String;Ljava/lang/String;)I

    move-result v4

    invoke-virtual {v3, v4}, Landroid/widget/CheckBox;->setTextColor(I)V

    .line 362
    iget-boolean v4, v0, Lcom/hltz/classreminder/MainActivity;->weekendAuto:Z

    invoke-virtual {v3, v4}, Landroid/widget/CheckBox;->setChecked(Z)V

    .line 363
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v5, -0x1

    const/4 v6, -0x2

    invoke-direct {v4, v5, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 364
    invoke-direct {v0, v10}, Lcom/hltz/classreminder/MainActivity;->dp(I)I

    move-result v5

    iput v5, v4, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 365
    invoke-virtual {v2, v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 366
    new-instance v4, Lcom/hltz/classreminder/MainActivity$$ExternalSyntheticLambda11;

    invoke-direct {v4, v0}, Lcom/hltz/classreminder/MainActivity$$ExternalSyntheticLambda11;-><init>(Lcom/hltz/classreminder/MainActivity;)V

    invoke-virtual {v3, v4}, Landroid/widget/CheckBox;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 375
    new-instance v3, Landroid/widget/LinearLayout;

    invoke-direct {v3, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 376
    const/4 v4, 0x1

    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 377
    move v4, v10

    :goto_2
    const/high16 v5, 0x41200000    # 10.0f

    const/4 v6, 0x2

    if-ge v4, v6, :cond_4

    .line 378
    new-instance v6, Landroid/widget/LinearLayout;

    invoke-direct {v6, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 379
    invoke-virtual {v6, v10}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 380
    mul-int/lit8 v13, v4, 0x4

    move v14, v13

    :goto_3
    const/4 v15, 0x7

    if-ge v14, v15, :cond_3

    add-int/lit8 v15, v13, 0x4

    if-ge v14, v15, :cond_3

    .line 381
    new-instance v15, Landroid/widget/CheckBox;

    invoke-direct {v15, v0}, Landroid/widget/CheckBox;-><init>(Landroid/content/Context;)V

    .line 382
    sget-object v16, Lcom/hltz/classreminder/MainActivity;->WD:[Ljava/lang/String;

    aget-object v7, v16, v14

    invoke-virtual {v15, v7}, Landroid/widget/CheckBox;->setText(Ljava/lang/CharSequence;)V

    .line 383
    invoke-virtual {v15, v5}, Landroid/widget/CheckBox;->setTextSize(F)V

    .line 384
    invoke-direct {v0, v8, v11}, Lcom/hltz/classreminder/MainActivity;->c(Ljava/lang/String;Ljava/lang/String;)I

    move-result v7

    invoke-virtual {v15, v7}, Landroid/widget/CheckBox;->setTextColor(I)V

    .line 385
    iget-object v7, v0, Lcom/hltz/classreminder/MainActivity;->dayVisible:[Z

    aget-boolean v7, v7, v14

    invoke-virtual {v15, v7}, Landroid/widget/CheckBox;->setChecked(Z)V

    .line 386
    nop

    .line 387
    new-instance v7, Lcom/hltz/classreminder/MainActivity$$ExternalSyntheticLambda12;

    invoke-direct {v7, v0, v14}, Lcom/hltz/classreminder/MainActivity$$ExternalSyntheticLambda12;-><init>(Lcom/hltz/classreminder/MainActivity;I)V

    invoke-virtual {v15, v7}, Landroid/widget/CheckBox;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 391
    iget-object v7, v0, Lcom/hltz/classreminder/MainActivity;->dayBoxes:[Landroid/widget/CheckBox;

    aput-object v15, v7, v14

    .line 392
    invoke-virtual {v6, v15}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 380
    add-int/lit8 v14, v14, 0x1

    const/high16 v7, 0x41300000    # 11.0f

    goto :goto_3

    .line 394
    :cond_3
    invoke-virtual {v3, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 377
    add-int/lit8 v4, v4, 0x1

    const/high16 v7, 0x41300000    # 11.0f

    goto :goto_2

    .line 396
    :cond_4
    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 399
    new-instance v3, Landroid/widget/LinearLayout;

    invoke-direct {v3, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 400
    invoke-virtual {v3, v10}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 401
    const/16 v4, 0x10

    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 402
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v6, -0x1

    const/4 v7, -0x2

    invoke-direct {v4, v6, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 403
    invoke-virtual {v2, v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 405
    new-instance v4, Landroid/widget/CheckBox;

    invoke-direct {v4, v0}, Landroid/widget/CheckBox;-><init>(Landroid/content/Context;)V

    .line 406
    const-string v6, "\u5468\u4e00\u81f3\u5468\u4e94"

    invoke-virtual {v4, v6}, Landroid/widget/CheckBox;->setText(Ljava/lang/CharSequence;)V

    .line 407
    const/high16 v6, 0x41300000    # 11.0f

    invoke-virtual {v4, v6}, Landroid/widget/CheckBox;->setTextSize(F)V

    .line 408
    invoke-direct {v0, v8, v11}, Lcom/hltz/classreminder/MainActivity;->c(Ljava/lang/String;Ljava/lang/String;)I

    move-result v6

    invoke-virtual {v4, v6}, Landroid/widget/CheckBox;->setTextColor(I)V

    .line 409
    iget-boolean v6, v0, Lcom/hltz/classreminder/MainActivity;->weekOnly:Z

    invoke-virtual {v4, v6}, Landroid/widget/CheckBox;->setChecked(Z)V

    .line 410
    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 412
    new-instance v6, Landroid/widget/TextView;

    invoke-direct {v6, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 413
    const-string v7, "\u9ed8\u8ba4\u5173\u95ed\uff0c\u5f00\u542f\u65f6\u5c55\u5f00"

    invoke-virtual {v6, v7}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 414
    invoke-virtual {v6, v5}, Landroid/widget/TextView;->setTextSize(F)V

    .line 415
    invoke-direct {v0, v9, v12}, Lcom/hltz/classreminder/MainActivity;->c(Ljava/lang/String;Ljava/lang/String;)I

    move-result v7

    invoke-virtual {v6, v7}, Landroid/widget/TextView;->setTextColor(I)V

    .line 416
    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v8, -0x2

    invoke-direct {v7, v8, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 417
    const/4 v8, 0x6

    invoke-direct {v0, v8}, Lcom/hltz/classreminder/MainActivity;->dp(I)I

    move-result v11

    iput v11, v7, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 418
    invoke-virtual {v3, v6, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 420
    new-instance v3, Lcom/hltz/classreminder/MainActivity$$ExternalSyntheticLambda3;

    invoke-direct {v3, v0}, Lcom/hltz/classreminder/MainActivity$$ExternalSyntheticLambda3;-><init>(Lcom/hltz/classreminder/MainActivity;)V

    invoke-virtual {v4, v3}, Landroid/widget/CheckBox;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 431
    iget-boolean v3, v0, Lcom/hltz/classreminder/MainActivity;->weekOnly:Z

    const/4 v4, 0x5

    if-eqz v3, :cond_5

    .line 432
    move v3, v4

    :goto_4
    const/4 v6, 0x7

    if-ge v3, v6, :cond_5

    iget-object v6, v0, Lcom/hltz/classreminder/MainActivity;->dayBoxes:[Landroid/widget/CheckBox;

    aget-object v6, v6, v3

    invoke-virtual {v6, v10}, Landroid/widget/CheckBox;->setEnabled(Z)V

    add-int/lit8 v3, v3, 0x1

    goto :goto_4

    .line 435
    :cond_5
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v6, -0x1

    const/4 v7, -0x2

    invoke-direct {v3, v6, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 436
    const/4 v6, 0x6

    invoke-direct {v0, v6}, Lcom/hltz/classreminder/MainActivity;->dp(I)I

    move-result v6

    iput v6, v3, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 437
    new-instance v6, Landroid/widget/LinearLayout;

    invoke-direct {v6, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v6, v0, Lcom/hltz/classreminder/MainActivity;->gridContainer:Landroid/widget/LinearLayout;

    .line 438
    iget-object v6, v0, Lcom/hltz/classreminder/MainActivity;->gridContainer:Landroid/widget/LinearLayout;

    const/4 v7, 0x1

    invoke-virtual {v6, v7}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 439
    iget-object v6, v0, Lcom/hltz/classreminder/MainActivity;->gridContainer:Landroid/widget/LinearLayout;

    iget-boolean v7, v0, Lcom/hltz/classreminder/MainActivity;->darkMode:Z

    if-eqz v7, :cond_6

    const-string v7, "#211F26"

    goto :goto_5

    :cond_6
    const-string v7, "#FFFFFF"

    :goto_5
    const/16 v8, 0xc

    invoke-direct {v0, v8}, Lcom/hltz/classreminder/MainActivity;->dp(I)I

    move-result v8

    invoke-direct {v0, v7, v8}, Lcom/hltz/classreminder/MainActivity;->roundRect(Ljava/lang/String;I)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v7

    invoke-virtual {v6, v7}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 440
    iget-object v6, v0, Lcom/hltz/classreminder/MainActivity;->gridContainer:Landroid/widget/LinearLayout;

    invoke-direct {v0, v4}, Lcom/hltz/classreminder/MainActivity;->dp(I)I

    move-result v7

    invoke-direct {v0, v4}, Lcom/hltz/classreminder/MainActivity;->dp(I)I

    move-result v8

    invoke-direct {v0, v4}, Lcom/hltz/classreminder/MainActivity;->dp(I)I

    move-result v10

    invoke-direct {v0, v4}, Lcom/hltz/classreminder/MainActivity;->dp(I)I

    move-result v4

    invoke-virtual {v6, v7, v8, v10, v4}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 441
    iget-object v4, v0, Lcom/hltz/classreminder/MainActivity;->gridContainer:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v4, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 444
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v4, -0x1

    const/4 v6, -0x2

    invoke-direct {v3, v4, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 445
    const/16 v4, 0xe

    invoke-direct {v0, v4}, Lcom/hltz/classreminder/MainActivity;->dp(I)I

    move-result v6

    iput v6, v3, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 446
    iget-object v4, v0, Lcom/hltz/classreminder/MainActivity;->settingsPanel:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v4, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 448
    new-instance v3, Landroid/widget/TextView;

    invoke-direct {v3, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 449
    const-string v4, "\u63d0\u793a\uff1a\u8bbe\u7f6e\u300c\u81ea\u542f\u52a8\u300d\u5e76\u628a\u7535\u6c60\u7b56\u7565\u8bbe\u4e3a\u300c\u4e0d\u9650\u5236\u300d\uff0c\u63d0\u9192\u624d\u4e0d\u4f1a\u88ab\u7cfb\u7edf\u6740\u6389\u3002\u70b9\u8bfe\u7a0b\u683c\u5b50\u53ef\u770b\u5b8c\u6574\u4fe1\u606f\u3002"

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 450
    invoke-virtual {v3, v5}, Landroid/widget/TextView;->setTextSize(F)V

    .line 451
    invoke-direct {v0, v9, v12}, Lcom/hltz/classreminder/MainActivity;->c(Ljava/lang/String;Ljava/lang/String;)I

    move-result v4

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setTextColor(I)V

    .line 452
    const/4 v4, 0x2

    invoke-direct {v0, v4}, Lcom/hltz/classreminder/MainActivity;->dp(I)I

    move-result v4

    int-to-float v4, v4

    const/high16 v5, 0x3f800000    # 1.0f

    invoke-virtual {v3, v4, v5}, Landroid/widget/TextView;->setLineSpacing(FF)V

    .line 453
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v5, -0x1

    const/4 v6, -0x2

    invoke-direct {v4, v5, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 454
    const/16 v5, 0xe

    invoke-direct {v0, v5}, Lcom/hltz/classreminder/MainActivity;->dp(I)I

    move-result v5

    iput v5, v4, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 455
    invoke-virtual {v2, v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 457
    iget-boolean v2, v0, Lcom/hltz/classreminder/MainActivity;->darkMode:Z
    invoke-static {v0, v1, v2}, Lcom/hltz/classreminder/Shell;->wrap(Landroid/app/Activity;Landroid/widget/ScrollView;Z)Landroid/view/View;
    move-result-object v1
    return-object v1
.end method

.method private c(Ljava/lang/String;Ljava/lang/String;)I
    .locals 1

    .line 121
    iget-boolean v0, p0, Lcom/hltz/classreminder/MainActivity;->darkMode:Z

    if-eqz v0, :cond_0

    move-object p1, p2

    :cond_0
    invoke-static {p1}, Lcom/hltz/classreminder/Shell$Palette;->color(Ljava/lang/String;)I

    move-result p1

    return p1
.end method

.method private courseCell(Ljava/util/List;)Landroid/view/View;
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/hltz/classreminder/Course;",
            ">;)",
            "Landroid/view/View;"
        }
    .end annotation

    .line 942
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 943
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 944
    const/4 v2, 0x2

    invoke-direct {p0, v2}, Lcom/hltz/classreminder/MainActivity;->dp(I)I

    move-result v3

    invoke-direct {p0, v2}, Lcom/hltz/classreminder/MainActivity;->dp(I)I

    move-result v4

    invoke-direct {p0, v2}, Lcom/hltz/classreminder/MainActivity;->dp(I)I

    move-result v5

    invoke-direct {p0, v2}, Lcom/hltz/classreminder/MainActivity;->dp(I)I

    move-result v6

    invoke-virtual {v0, v3, v4, v5, v6}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 946
    const-string v3, "#FFFFFF"

    if-eqz p1, :cond_4

    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_0

    goto/16 :goto_1

    .line 952
    :cond_0
    const/4 v4, 0x0

    invoke-interface {p1, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/hltz/classreminder/Course;

    .line 953
    iget-boolean v5, p0, Lcom/hltz/classreminder/MainActivity;->darkMode:Z

    if-eqz v5, :cond_1

    sget-object v5, Lcom/hltz/classreminder/MainActivity;->PALETTE_DARK:[Ljava/lang/String;

    goto :goto_0

    :cond_1
    sget-object v5, Lcom/hltz/classreminder/MainActivity;->PALETTE:[Ljava/lang/String;

    :goto_0
    iget-object v6, v4, Lcom/hltz/classreminder/Course;->name:Ljava/lang/String;

    invoke-virtual {v6}, Ljava/lang/String;->hashCode()I

    move-result v6

    invoke-static {v6}, Ljava/lang/Math;->abs(I)I

    move-result v6

    sget-object v7, Lcom/hltz/classreminder/MainActivity;->PALETTE:[Ljava/lang/String;

    array-length v7, v7

    rem-int/2addr v6, v7

    aget-object v5, v5, v6

    .line 954
    iget-boolean v6, p0, Lcom/hltz/classreminder/MainActivity;->darkMode:Z

    if-eqz v6, :cond_2

    const-string v3, "#2A2F38"

    :cond_2
    invoke-direct {p0, v5, v3}, Lcom/hltz/classreminder/MainActivity;->borderRect(Ljava/lang/String;Ljava/lang/String;)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v3

    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 955
    new-instance v3, Lcom/hltz/classreminder/MainActivity$$ExternalSyntheticLambda0;

    invoke-direct {v3, p0, v4}, Lcom/hltz/classreminder/MainActivity$$ExternalSyntheticLambda0;-><init>(Lcom/hltz/classreminder/MainActivity;Lcom/hltz/classreminder/Course;)V

    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 957
    new-instance v3, Landroid/widget/TextView;

    invoke-direct {v3, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 958
    iget-object v5, v4, Lcom/hltz/classreminder/Course;->name:Ljava/lang/String;

    invoke-virtual {v3, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 959
    const/high16 v5, 0x41000000    # 8.0f

    invoke-virtual {v3, v5}, Landroid/widget/TextView;->setTextSize(F)V

    .line 960
    const-string v5, "#1F2937"

    const-string v6, "#E5E7EB"

    invoke-direct {p0, v5, v6}, Lcom/hltz/classreminder/MainActivity;->c(Ljava/lang/String;Ljava/lang/String;)I

    move-result v5

    invoke-virtual {v3, v5}, Landroid/widget/TextView;->setTextColor(I)V

    .line 961
    invoke-virtual {v3, v2}, Landroid/widget/TextView;->setMaxLines(I)V

    .line 962
    sget-object v2, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v3, v2}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 964
    new-instance v2, Landroid/widget/TextView;

    invoke-direct {v2, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 965
    iget-object v4, v4, Lcom/hltz/classreminder/Course;->room:Ljava/lang/String;

    invoke-direct {p0, v4}, Lcom/hltz/classreminder/MainActivity;->shortRoom(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 966
    const/high16 v4, 0x40e00000    # 7.0f

    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setTextSize(F)V

    .line 967
    const-string v5, "#625B71"

    const-string v6, "#9CA3AF"

    invoke-direct {p0, v5, v6}, Lcom/hltz/classreminder/MainActivity;->c(Ljava/lang/String;Ljava/lang/String;)I

    move-result v7

    invoke-virtual {v2, v7}, Landroid/widget/TextView;->setTextColor(I)V

    .line 968
    invoke-virtual {v2, v1}, Landroid/widget/TextView;->setMaxLines(I)V

    .line 969
    sget-object v7, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v2, v7}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 971
    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 972
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 974
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v2

    if-le v2, v1, :cond_3

    .line 975
    new-instance v2, Landroid/widget/TextView;

    invoke-direct {v2, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 976
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "+"

    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    sub-int/2addr p1, v1

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v2, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 977
    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setTextSize(F)V

    .line 978
    invoke-direct {p0, v6, v5}, Lcom/hltz/classreminder/MainActivity;->c(Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {v2, p1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 979
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 981
    :cond_3
    return-object v0

    .line 947
    :cond_4
    :goto_1
    iget-boolean p1, p0, Lcom/hltz/classreminder/MainActivity;->darkMode:Z

    if-eqz p1, :cond_5

    const-string v3, "#211F26"

    .line 948
    :cond_5
    iget-boolean p1, p0, Lcom/hltz/classreminder/MainActivity;->darkMode:Z

    if-eqz p1, :cond_6

    const-string p1, "#1F242B"

    goto :goto_2

    :cond_6
    const-string p1, "#F3EDF7"

    .line 947
    :goto_2
    invoke-direct {p0, v3, p1}, Lcom/hltz/classreminder/MainActivity;->borderRect(Ljava/lang/String;Ljava/lang/String;)Landroid/graphics/drawable/GradientDrawable;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 949
    return-object v0
.end method

.method private static courseKey(Lcom/hltz/classreminder/Course;)Ljava/lang/String;
    .locals 3

    .line 985
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lcom/hltz/classreminder/Course;->name:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "|"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v2, p0, Lcom/hltz/classreminder/Course;->dayOfWeek:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v2, p0, Lcom/hltz/classreminder/Course;->startSection:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v2, p0, Lcom/hltz/classreminder/Course;->endSection:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object p0, p0, Lcom/hltz/classreminder/Course;->weeks:Ljava/lang/String;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private createChannel()V
    .locals 5

    .line 1172
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1a

    if-lt v0, v1, :cond_0

    .line 1173
    const-string v0, "notification"

    invoke-virtual {p0, v0}, Lcom/hltz/classreminder/MainActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/NotificationManager;

    .line 1174
    if-eqz v0, :cond_0

    .line 1175
    new-instance v1, Landroid/app/NotificationChannel;

    const-string v2, "\u4e0a\u8bfe\u63d0\u9192"

    const/4 v3, 0x4

    const-string v4, "class_reminder"

    invoke-direct {v1, v4, v2, v3}, Landroid/app/NotificationChannel;-><init>(Ljava/lang/String;Ljava/lang/CharSequence;I)V

    .line 1177
    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Landroid/app/NotificationChannel;->enableVibration(Z)V

    .line 1178
    invoke-virtual {v0, v1}, Landroid/app/NotificationManager;->createNotificationChannel(Landroid/app/NotificationChannel;)V

    .line 1181
    :cond_0
    return-void
.end method

.method private static dateAdd(Ljava/lang/String;I)Ljava/lang/String;
    .locals 3

    .line 720
    :try_start_0
    new-instance v0, Ljava/text/SimpleDateFormat;

    const-string v1, "yyyy-MM-dd"

    sget-object v2, Ljava/util/Locale;->CHINA:Ljava/util/Locale;

    invoke-direct {v0, v1, v2}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    .line 721
    invoke-virtual {v0, p0}, Ljava/text/SimpleDateFormat;->parse(Ljava/lang/String;)Ljava/util/Date;

    move-result-object p0

    .line 722
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v1

    .line 723
    invoke-virtual {v1, p0}, Ljava/util/Calendar;->setTime(Ljava/util/Date;)V

    .line 724
    const/4 p0, 0x5

    invoke-virtual {v1, p0, p1}, Ljava/util/Calendar;->add(II)V

    .line 725
    invoke-virtual {v1}, Ljava/util/Calendar;->getTime()Ljava/util/Date;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    .line 726
    :catch_0
    move-exception p0

    .line 727
    const-string p0, ""

    return-object p0
.end method

.method private deriveRows(Ljava/util/List;)Ljava/util/List;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/hltz/classreminder/Course;",
            ">;)",
            "Ljava/util/List<",
            "Lcom/hltz/classreminder/ScheduleParser$KbRow;",
            ">;"
        }
    .end annotation

    .line 878
    new-instance v0, Ljava/util/TreeSet;

    invoke-direct {v0}, Ljava/util/TreeSet;-><init>()V

    .line 879
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/hltz/classreminder/Course;

    .line 880
    iget v2, v1, Lcom/hltz/classreminder/Course;->startSection:I

    if-lez v2, :cond_0

    iget v1, v1, Lcom/hltz/classreminder/Course;->startSection:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/TreeSet;->add(Ljava/lang/Object;)Z

    .line 881
    :cond_0
    goto :goto_0

    .line 882
    :cond_1
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    .line 883
    invoke-virtual {v0}, Ljava/util/TreeSet;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    .line 884
    new-instance v2, Lcom/hltz/classreminder/ScheduleParser$KbRow;

    invoke-direct {v2}, Lcom/hltz/classreminder/ScheduleParser$KbRow;-><init>()V

    .line 885
    iput v1, v2, Lcom/hltz/classreminder/ScheduleParser$KbRow;->startSection:I

    .line 886
    add-int/lit8 v3, v1, 0x1

    iput v3, v2, Lcom/hltz/classreminder/ScheduleParser$KbRow;->endSection:I

    .line 887
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v4, "-"

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, "\u8282"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    iput-object v1, v2, Lcom/hltz/classreminder/ScheduleParser$KbRow;->label:Ljava/lang/String;

    .line 888
    invoke-interface {p1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 889
    goto :goto_1

    .line 890
    :cond_2
    return-object p1
.end method

.method final redrawWeek()V
    .locals 0
    invoke-direct {p0}, Lcom/hltz/classreminder/MainActivity;->renderGrid()V
    return-void
.end method

.method private doSync()V
    .locals 5
    invoke-static {}, Lcom/hltz/classreminder/WeekRefresh;->fullSyncStarted()V

    .line 1041
    iget-object v0, p0, Lcom/hltz/classreminder/MainActivity;->etAccount:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    .line 1042
    iget-object v1, p0, Lcom/hltz/classreminder/MainActivity;->etPassword:Landroid/widget/EditText;

    invoke-virtual {v1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    .line 1043
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_0

    iget-object v0, p0, Lcom/hltz/classreminder/MainActivity;->store:Lcom/hltz/classreminder/Store;

    invoke-virtual {v0}, Lcom/hltz/classreminder/Store;->account()Ljava/lang/String;

    move-result-object v0

    .line 1044
    :cond_0
    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_1

    iget-object v1, p0, Lcom/hltz/classreminder/MainActivity;->store:Lcom/hltz/classreminder/Store;

    invoke-virtual {v1}, Lcom/hltz/classreminder/Store;->password()Ljava/lang/String;

    move-result-object v1

    .line 1045
    :cond_1
    nop

    .line 1046
    nop

    .line 1047
    iget-boolean v2, p0, Lcom/hltz/classreminder/MainActivity;->customAdvance:Z

    if-eqz v2, :cond_2

    invoke-direct {p0}, Lcom/hltz/classreminder/MainActivity;->parseAdvance()I

    move-result v2

    goto :goto_0

    :cond_2
    const/16 v2, 0x14

    .line 1049
    :goto_0
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_5

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_3

    goto :goto_1

    .line 1053
    :cond_3
    iget-object v3, p0, Lcom/hltz/classreminder/MainActivity;->store:Lcom/hltz/classreminder/Store;

    invoke-virtual {v3, v0}, Lcom/hltz/classreminder/Store;->setAccount(Ljava/lang/String;)V

    .line 1054
    iget-object v3, p0, Lcom/hltz/classreminder/MainActivity;->store:Lcom/hltz/classreminder/Store;

    invoke-virtual {v3, v1}, Lcom/hltz/classreminder/Store;->setPassword(Ljava/lang/String;)V

    .line 1055
    iget-object v3, p0, Lcom/hltz/classreminder/MainActivity;->store:Lcom/hltz/classreminder/Store;

    invoke-virtual {v3, v2}, Lcom/hltz/classreminder/Store;->setAdvanceMinutes(I)V

    .line 1056
    iget-object v3, p0, Lcom/hltz/classreminder/MainActivity;->etQweather:Landroid/widget/EditText;

    if-eqz v3, :cond_4

    .line 1057
    iget-object v3, p0, Lcom/hltz/classreminder/MainActivity;->store:Lcom/hltz/classreminder/Store;

    iget-object v4, p0, Lcom/hltz/classreminder/MainActivity;->etQweather:Landroid/widget/EditText;

    invoke-virtual {v4}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Lcom/hltz/classreminder/Store;->setQweatherKey(Ljava/lang/String;)V

    .line 1060
    :cond_4
    iget-object v3, p0, Lcom/hltz/classreminder/MainActivity;->btnSync:Landroid/widget/Button;

    const/4 v4, 0x0

    invoke-virtual {v3, v4}, Landroid/widget/Button;->setEnabled(Z)V

    .line 1061
    iget-object v3, p0, Lcom/hltz/classreminder/MainActivity;->tvStatus:Landroid/widget/TextView;

    const-string v4, "\u6b63\u5728\u767b\u5f55\u6559\u52a1\u7cfb\u7edf\u2026"

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1063
    new-instance v3, Ljava/lang/Thread;

    new-instance v4, Lcom/hltz/classreminder/MainActivity$6;

    invoke-direct {v4, p0, v0, v1, v2}, Lcom/hltz/classreminder/MainActivity$6;-><init>(Lcom/hltz/classreminder/MainActivity;Ljava/lang/String;Ljava/lang/String;I)V

    invoke-direct {v3, v4}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 1157
    invoke-virtual {v3}, Ljava/lang/Thread;->start()V

    .line 1158
    return-void

    .line 1050
    :cond_5
    :goto_1
    const-string v0, "\u8bf7\u5148\u586b\u5199\u8d26\u53f7\u548c\u5bc6\u7801"

    invoke-direct {p0, v0}, Lcom/hltz/classreminder/MainActivity;->toast(Ljava/lang/String;)V

    .line 1051
    return-void
.end method

.method private dp(I)I
    .locals 1

    .line 511
    int-to-float p1, p1

    invoke-virtual {p0}, Lcom/hltz/classreminder/MainActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr p1, v0

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    return p1
.end method

.method private ensureExactAlarm()V
    .locals 4

    .line 1192
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1f

    if-lt v0, v1, :cond_0

    .line 1193
    const-string v0, "alarm"

    invoke-virtual {p0, v0}, Lcom/hltz/classreminder/MainActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/AlarmManager;

    .line 1194
    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/app/AlarmManager;->canScheduleExactAlarms()Z

    move-result v0

    if-nez v0, :cond_0

    .line 1196
    :try_start_0
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.settings.REQUEST_SCHEDULE_EXACT_ALARM"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "package:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    .line 1197
    invoke-virtual {p0}, Lcom/hltz/classreminder/MainActivity;->getPackageName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    .line 1196
    invoke-virtual {p0, v0}, Lcom/hltz/classreminder/MainActivity;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 1198
    :catch_0
    move-exception v0

    :goto_0
    nop

    .line 1201
    :cond_0
    return-void
.end method

.method private findCourses(Ljava/util/List;II)Ljava/util/List;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/hltz/classreminder/Course;",
            ">;II)",
            "Ljava/util/List<",
            "Lcom/hltz/classreminder/Course;",
            ">;"
        }
    .end annotation

    .line 990
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 991
    add-int/lit8 v1, p3, 0x1

    .line 992
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_3

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/hltz/classreminder/Course;

    .line 993
    iget v3, v2, Lcom/hltz/classreminder/Course;->dayOfWeek:I

    if-eq v3, p2, :cond_0

    goto :goto_0

    .line 994
    :cond_0
    iget v3, v2, Lcom/hltz/classreminder/Course;->startSection:I

    .line 995
    iget v4, v2, Lcom/hltz/classreminder/Course;->endSection:I

    if-lez v4, :cond_1

    iget v4, v2, Lcom/hltz/classreminder/Course;->endSection:I

    goto :goto_1

    :cond_1
    move v4, v3

    .line 996
    :goto_1
    if-gt v3, v1, :cond_2

    if-lt v4, p3, :cond_2

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 997
    :cond_2
    goto :goto_0

    .line 998
    :cond_3
    return-object v0
.end method

.method private gradientCards(Ljava/lang/String;Ljava/lang/String;I)Landroid/graphics/drawable/GradientDrawable;
    .locals 2

    .line 495
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    sget-object v1, Landroid/graphics/drawable/GradientDrawable$Orientation;->LEFT_RIGHT:Landroid/graphics/drawable/GradientDrawable$Orientation;

    .line 497
    invoke-static {p1}, Lcom/hltz/classreminder/Shell$Palette;->color(Ljava/lang/String;)I

    move-result p1

    invoke-static {p2}, Lcom/hltz/classreminder/Shell$Palette;->color(Ljava/lang/String;)I

    move-result p2

    filled-new-array {p1, p2}, [I

    move-result-object p1

    invoke-direct {v0, v1, p1}, Landroid/graphics/drawable/GradientDrawable;-><init>(Landroid/graphics/drawable/GradientDrawable$Orientation;[I)V

    .line 498
    int-to-float p1, p3

    invoke-virtual {v0, p1}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 499
    return-object v0
.end method

.method private headCell(Ljava/lang/String;)Landroid/view/View;
    .locals 2

    .line 907
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 908
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 909
    const/high16 p1, 0x41200000    # 10.0f

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 910
    const/16 p1, 0x11

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setGravity(I)V

    .line 911
    const-string p1, "#625B71"

    const-string v1, "#9CA3AF"

    invoke-direct {p0, p1, v1}, Lcom/hltz/classreminder/MainActivity;->c(Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 912
    return-object v0
.end method

.method private headCellDay(Ljava/lang/String;Ljava/lang/String;)Landroid/view/View;
    .locals 5

    .line 738
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 739
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 740
    const/16 v1, 0x11

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 742
    new-instance v2, Landroid/widget/TextView;

    invoke-direct {v2, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 743
    invoke-virtual {v2, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 744
    const/high16 p1, 0x41200000    # 10.0f

    invoke-virtual {v2, p1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 745
    invoke-virtual {v2, v1}, Landroid/widget/TextView;->setGravity(I)V

    .line 746
    const-string p1, "#625B71"

    const-string v3, "#9CA3AF"

    invoke-direct {p0, p1, v3}, Lcom/hltz/classreminder/MainActivity;->c(Ljava/lang/String;Ljava/lang/String;)I

    move-result v4

    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setTextColor(I)V

    .line 747
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 749
    if-eqz p2, :cond_0

    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_0

    .line 750
    new-instance v2, Landroid/widget/TextView;

    invoke-direct {v2, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 751
    invoke-virtual {v2, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 752
    const/high16 p2, 0x41000000    # 8.0f

    invoke-virtual {v2, p2}, Landroid/widget/TextView;->setTextSize(F)V

    .line 753
    invoke-virtual {v2, v1}, Landroid/widget/TextView;->setGravity(I)V

    .line 754
    invoke-direct {p0, v3, p1}, Lcom/hltz/classreminder/MainActivity;->c(Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {v2, p1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 755
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 757
    :cond_0
    return-object v0
.end method

.method private initUi()V
    .locals 3

    .line 104
    iget-object v0, p0, Lcom/hltz/classreminder/MainActivity;->etAccount:Landroid/widget/EditText;

    iget-object v1, p0, Lcom/hltz/classreminder/MainActivity;->store:Lcom/hltz/classreminder/Store;

    invoke-virtual {v1}, Lcom/hltz/classreminder/Store;->account()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 105
    iget-object v0, p0, Lcom/hltz/classreminder/MainActivity;->etPassword:Landroid/widget/EditText;

    iget-object v1, p0, Lcom/hltz/classreminder/MainActivity;->store:Lcom/hltz/classreminder/Store;

    invoke-virtual {v1}, Lcom/hltz/classreminder/Store;->password()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 106
    iget-object v0, p0, Lcom/hltz/classreminder/MainActivity;->tvStatus:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/hltz/classreminder/MainActivity;->store:Lcom/hltz/classreminder/Store;

    invoke-virtual {v1}, Lcom/hltz/classreminder/Store;->lastSync()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 107
    const-string v1, "\u5c1a\u672a\u540c\u6b65\u3002\u586b\u597d\u8d26\u53f7\u5bc6\u7801\u540e\u70b9\u4e0b\u65b9\u6309\u94ae\u3002"

    goto :goto_0

    .line 108
    :cond_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u4e0a\u6b21\u540c\u6b65\uff1a"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/hltz/classreminder/MainActivity;->store:Lcom/hltz/classreminder/Store;

    invoke-virtual {v2}, Lcom/hltz/classreminder/Store;->lastSync()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 106
    :goto_0
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 111
    iget-object v0, p0, Lcom/hltz/classreminder/MainActivity;->store:Lcom/hltz/classreminder/Store;

    invoke-virtual {v0}, Lcom/hltz/classreminder/Store;->loadCourses()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 112
    iget-object v0, p0, Lcom/hltz/classreminder/MainActivity;->settingsPanel:Landroid/widget/LinearLayout;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 115
    :cond_1
    iget-object v0, p0, Lcom/hltz/classreminder/MainActivity;->store:Lcom/hltz/classreminder/Store;

    invoke-virtual {v0}, Lcom/hltz/classreminder/Store;->loadWeeks()Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lcom/hltz/classreminder/MainActivity;->weeks:Ljava/util/List;

    .line 116
    invoke-direct {p0}, Lcom/hltz/classreminder/MainActivity;->setupSpinners()V

    .line 117
    invoke-direct {p0}, Lcom/hltz/classreminder/MainActivity;->renderGrid()V

    .line 118
    return-void
.end method

.method private static mmdd(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .line 732
    if-eqz p0, :cond_0

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    const/16 v1, 0xa

    if-lt v0, v1, :cond_0

    const/4 v0, 0x5

    invoke-virtual {p0, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 733
    :cond_0
    const-string p0, ""

    return-object p0
.end method

.method private parseAdvance()I
    .locals 2

    .line 518
    :try_start_0
    iget-object v0, p0, Lcom/hltz/classreminder/MainActivity;->etAdvance:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 519
    const/4 v1, 0x1

    if-ge v0, v1, :cond_0

    move v0, v1

    .line 520
    :cond_0
    const/16 v1, 0x78

    if-le v0, v1, :cond_1

    move v0, v1

    .line 521
    :cond_1
    return v0

    .line 522
    :catch_0
    move-exception v0

    .line 523
    const/16 v0, 0x14

    return v0
.end method

.method private renderGrid()V
    .locals 13

    .line 625
    iget-object v0, p0, Lcom/hltz/classreminder/MainActivity;->gridContainer:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 627
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 628
    const/4 v1, 0x0

    move v2, v1

    :goto_0
    const/4 v3, 0x7

    if-ge v2, v3, :cond_1

    .line 629
    iget-object v3, p0, Lcom/hltz/classreminder/MainActivity;->dayVisible:[Z

    aget-boolean v3, v3, v2

    if-eqz v3, :cond_0

    add-int/lit8 v3, v2, 0x1

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 628
    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 632
    :cond_1
    iget-object v2, p0, Lcom/hltz/classreminder/MainActivity;->store:Lcom/hltz/classreminder/Store;

    invoke-virtual {v2}, Lcom/hltz/classreminder/Store;->loadCourses()Ljava/util/List;

    move-result-object v2

    .line 633
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 634
    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_1
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    const/4 v6, 0x1

    if-eqz v5, :cond_3

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/hltz/classreminder/Course;

    .line 635
    iget v7, p0, Lcom/hltz/classreminder/MainActivity;->selectedWeek:I

    if-lt v7, v6, :cond_2

    iget-object v6, v5, Lcom/hltz/classreminder/Course;->weeks:Ljava/lang/String;

    iget v7, p0, Lcom/hltz/classreminder/MainActivity;->selectedWeek:I

    invoke-static {v6, v7}, Lcom/hltz/classreminder/ScheduleParser;->weekIncluded(Ljava/lang/String;I)Z

    move-result v6

    if-nez v6, :cond_2

    goto :goto_1

    .line 636
    :cond_2
    invoke-interface {v3, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 637
    goto :goto_1

    .line 639
    :cond_3
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_4

    .line 640
    const-string v0, "\u81f3\u5c11\u9009\u62e9\u4e00\u4e2a\u661f\u671f"

    invoke-direct {p0, v0}, Lcom/hltz/classreminder/MainActivity;->addEmptyText(Ljava/lang/String;)V

    .line 641
    return-void

    .line 643
    :cond_4
    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_5

    .line 644
    const-string v0, "\u6682\u65e0\u8bfe\u8868\uff0c\u540c\u6b65\u540e\u4f1a\u663e\u793a\u5728\u8fd9\u91cc\u3002"

    invoke-direct {p0, v0}, Lcom/hltz/classreminder/MainActivity;->addEmptyText(Ljava/lang/String;)V

    .line 645
    return-void

    .line 647
    :cond_5
    invoke-interface {v3}, Ljava/util/List;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_7

    .line 648
    iget v0, p0, Lcom/hltz/classreminder/MainActivity;->selectedWeek:I

    if-lt v0, v6, :cond_6

    iget v0, p0, Lcom/hltz/classreminder/MainActivity;->selectedWeek:I

    iget-object v1, p0, Lcom/hltz/classreminder/MainActivity;->weeks:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-gt v0, v1, :cond_6

    .line 649
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lcom/hltz/classreminder/MainActivity;->weeks:Ljava/util/List;

    iget v2, p0, Lcom/hltz/classreminder/MainActivity;->selectedWeek:I

    sub-int/2addr v2, v6

    invoke-interface {v1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/hltz/classreminder/WeekInfo;

    iget-object v1, v1, Lcom/hltz/classreminder/WeekInfo;->label:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\u6ca1\u6709\u8bfe"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_2

    .line 650
    :cond_6
    const-string v0, "\u6682\u65e0\u8bfe\u8868"

    .line 648
    :goto_2
    invoke-direct {p0, v0}, Lcom/hltz/classreminder/MainActivity;->addEmptyText(Ljava/lang/String;)V

    .line 651
    return-void

    .line 654
    :cond_7
    iget-object v4, p0, Lcom/hltz/classreminder/MainActivity;->store:Lcom/hltz/classreminder/Store;

    invoke-virtual {v4}, Lcom/hltz/classreminder/Store;->loadKbRows()Ljava/util/List;

    move-result-object v4

    .line 655
    invoke-interface {v4}, Ljava/util/List;->isEmpty()Z

    move-result v5

    if-eqz v5, :cond_8

    .line 656
    invoke-direct {p0, v2}, Lcom/hltz/classreminder/MainActivity;->deriveRows(Ljava/util/List;)Ljava/util/List;

    move-result-object v4

    .line 659
    :cond_8
    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 660
    invoke-virtual {v2, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 661
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v6, 0x20

    invoke-direct {p0, v6}, Lcom/hltz/classreminder/MainActivity;->dp(I)I

    move-result v6

    const/4 v7, -0x1

    invoke-direct {v5, v7, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v5}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 662
    iget-boolean v5, p0, Lcom/hltz/classreminder/MainActivity;->darkMode:Z

    if-eqz v5, :cond_9

    const-string v5, "#2B2930"

    goto :goto_3

    :cond_9
    const-string v5, "#F3EDF7"

    :goto_3
    const/16 v6, 0x8

    invoke-direct {p0, v6}, Lcom/hltz/classreminder/MainActivity;->dp(I)I

    move-result v6

    invoke-direct {p0, v5, v6}, Lcom/hltz/classreminder/MainActivity;->roundRect(Ljava/lang/String;I)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v5

    invoke-virtual {v2, v5}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 663
    invoke-direct {p0}, Lcom/hltz/classreminder/MainActivity;->weekBaseDate()Ljava/lang/String;

    move-result-object v5

    .line 664
    const-string v6, "\u8282\u6b21"

    invoke-direct {p0, v6}, Lcom/hltz/classreminder/MainActivity;->headCell(Ljava/lang/String;)Landroid/view/View;

    move-result-object v6

    const v8, 0x3f733333    # 0.95f

    invoke-direct {p0, v8}, Lcom/hltz/classreminder/MainActivity;->weightLp(F)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v9

    invoke-virtual {v2, v6, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 665
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :goto_4
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    const/high16 v10, 0x3f800000    # 1.0f

    if-eqz v9, :cond_b

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/Integer;

    invoke-virtual {v9}, Ljava/lang/Integer;->intValue()I

    move-result v9

    .line 666
    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    move-result v11

    if-eqz v11, :cond_a

    const-string v11, ""

    goto :goto_5

    :cond_a
    add-int/lit8 v11, v9, -0x1

    invoke-static {v5, v11}, Lcom/hltz/classreminder/MainActivity;->dateAdd(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v11

    invoke-static {v11}, Lcom/hltz/classreminder/MainActivity;->mmdd(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    .line 667
    :goto_5
    sget-object v12, Lcom/hltz/classreminder/MainActivity;->WD:[Ljava/lang/String;

    add-int/lit8 v9, v9, -0x1

    aget-object v9, v12, v9

    invoke-direct {p0, v9, v11}, Lcom/hltz/classreminder/MainActivity;->headCellDay(Ljava/lang/String;Ljava/lang/String;)Landroid/view/View;

    move-result-object v9

    invoke-direct {p0, v10}, Lcom/hltz/classreminder/MainActivity;->weightLp(F)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v10

    invoke-virtual {v2, v9, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 668
    goto :goto_4

    .line 669
    :cond_b
    iget-object v6, p0, Lcom/hltz/classreminder/MainActivity;->gridContainer:Landroid/widget/LinearLayout;

    invoke-virtual {v6, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 670
    new-instance v6, Lcom/hltz/classreminder/MainActivity$$ExternalSyntheticLambda1;

    invoke-direct {v6, p0, v5}, Lcom/hltz/classreminder/MainActivity$$ExternalSyntheticLambda1;-><init>(Lcom/hltz/classreminder/MainActivity;Ljava/lang/String;)V

    invoke-virtual {v2, v6}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 672
    invoke-interface {v4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_6
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    const/4 v6, 0x2

    if-eqz v4, :cond_d

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/hltz/classreminder/ScheduleParser$KbRow;

    .line 673
    new-instance v9, Landroid/widget/LinearLayout;

    invoke-direct {v9, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 674
    invoke-virtual {v9, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 675
    new-instance v11, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v12, 0x34

    invoke-direct {p0, v12}, Lcom/hltz/classreminder/MainActivity;->dp(I)I

    move-result v12

    invoke-direct {v11, v7, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 676
    invoke-direct {p0, v6}, Lcom/hltz/classreminder/MainActivity;->dp(I)I

    move-result v6

    iput v6, v11, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 677
    invoke-virtual {v9, v11}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 679
    invoke-direct {p0, v4}, Lcom/hltz/classreminder/MainActivity;->sectionCell(Lcom/hltz/classreminder/ScheduleParser$KbRow;)Landroid/view/View;

    move-result-object v6

    invoke-direct {p0, v8}, Lcom/hltz/classreminder/MainActivity;->weightLp(F)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v11

    invoke-virtual {v9, v6, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 680
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :goto_7
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v11

    if-eqz v11, :cond_c

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ljava/lang/Integer;

    invoke-virtual {v11}, Ljava/lang/Integer;->intValue()I

    move-result v11

    .line 681
    iget v12, v4, Lcom/hltz/classreminder/ScheduleParser$KbRow;->startSection:I

    invoke-direct {p0, v3, v11, v12}, Lcom/hltz/classreminder/MainActivity;->findCourses(Ljava/util/List;II)Ljava/util/List;

    move-result-object v11

    .line 682
    invoke-direct {p0, v11}, Lcom/hltz/classreminder/MainActivity;->courseCell(Ljava/util/List;)Landroid/view/View;

    move-result-object v11

    invoke-direct {p0, v10}, Lcom/hltz/classreminder/MainActivity;->weightLp(F)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v12

    invoke-virtual {v9, v11, v12}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 683
    goto :goto_7

    .line 684
    :cond_c
    iget-object v4, p0, Lcom/hltz/classreminder/MainActivity;->gridContainer:Landroid/widget/LinearLayout;

    invoke-virtual {v4, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 685
    goto :goto_6

    .line 688
    :cond_d
    iget-object v0, p0, Lcom/hltz/classreminder/MainActivity;->store:Lcom/hltz/classreminder/Store;

    invoke-virtual {v0}, Lcom/hltz/classreminder/Store;->loadRemark()Ljava/lang/String;

    move-result-object v0

    .line 689
    if-eqz v0, :cond_e

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_e

    .line 690
    new-instance v1, Landroid/widget/TextView;

    invoke-direct {v1, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 691
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "\u5907\u6ce8\uff1a"

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 692
    const/high16 v0, 0x41100000    # 9.0f

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setTextSize(F)V

    .line 693
    const-string v0, "#625B71"

    const-string v2, "#9CA3AF"

    invoke-direct {p0, v0, v2}, Lcom/hltz/classreminder/MainActivity;->c(Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 694
    const/4 v0, 0x4

    invoke-direct {p0, v0}, Lcom/hltz/classreminder/MainActivity;->dp(I)I

    move-result v2

    const/4 v4, 0x6

    invoke-direct {p0, v4}, Lcom/hltz/classreminder/MainActivity;->dp(I)I

    move-result v4

    invoke-direct {p0, v0}, Lcom/hltz/classreminder/MainActivity;->dp(I)I

    move-result v0

    invoke-direct {p0, v6}, Lcom/hltz/classreminder/MainActivity;->dp(I)I

    move-result v6

    invoke-virtual {v1, v2, v4, v0, v6}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 695
    iget-object v0, p0, Lcom/hltz/classreminder/MainActivity;->gridContainer:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 698
    :cond_e
    invoke-direct {p0, v5, v3}, Lcom/hltz/classreminder/MainActivity;->updateWeather(Ljava/lang/String;Ljava/util/List;)V

    .line 699
    return-void
.end method

.method private requestNotifPermission()V
    .locals 2

    .line 1184
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x21

    if-lt v0, v1, :cond_0

    .line 1185
    const-string v0, "android.permission.POST_NOTIFICATIONS"

    invoke-virtual {p0, v0}, Lcom/hltz/classreminder/MainActivity;->checkSelfPermission(Ljava/lang/String;)I

    move-result v1

    if-eqz v1, :cond_0

    .line 1187
    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {p0, v0, v1}, Lcom/hltz/classreminder/MainActivity;->requestPermissions([Ljava/lang/String;I)V

    .line 1189
    :cond_0
    return-void
.end method

.method private roundRect(Ljava/lang/String;I)Landroid/graphics/drawable/GradientDrawable;
    .locals 1

    .line 488
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 489
    invoke-static {p1}, Lcom/hltz/classreminder/Shell$Palette;->color(Ljava/lang/String;)I

    move-result p1

    invoke-virtual {v0, p1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 490
    int-to-float p1, p2

    invoke-virtual {v0, p1}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 491
    return-object v0
.end method

.method private sectionCell(Lcom/hltz/classreminder/ScheduleParser$KbRow;)Landroid/view/View;
    .locals 5

    .line 916
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 917
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 918
    const/16 v1, 0x11

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 919
    iget-boolean v2, p0, Lcom/hltz/classreminder/MainActivity;->darkMode:Z

    if-eqz v2, :cond_0

    const-string v2, "#2B2930"

    goto :goto_0

    :cond_0
    const-string v2, "#F3EDF7"

    .line 920
    :goto_0
    iget-boolean v3, p0, Lcom/hltz/classreminder/MainActivity;->darkMode:Z

    if-eqz v3, :cond_1

    const-string v3, "#2A2F38"

    goto :goto_1

    :cond_1
    const-string v3, "#E8DEF8"

    .line 919
    :goto_1
    invoke-direct {p0, v2, v3}, Lcom/hltz/classreminder/MainActivity;->borderRect(Ljava/lang/String;Ljava/lang/String;)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 922
    new-instance v2, Landroid/widget/TextView;

    invoke-direct {v2, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 923
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    iget v4, p1, Lcom/hltz/classreminder/ScheduleParser$KbRow;->startSection:I

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "-"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget v4, p1, Lcom/hltz/classreminder/ScheduleParser$KbRow;->endSection:I

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "\u8282"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 924
    const/high16 v3, 0x41100000    # 9.0f

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTextSize(F)V

    .line 925
    invoke-virtual {v2, v1}, Landroid/widget/TextView;->setGravity(I)V

    .line 926
    const-string v3, "#49454F"

    const-string v4, "#D1D5DB"

    invoke-direct {p0, v3, v4}, Lcom/hltz/classreminder/MainActivity;->c(Ljava/lang/String;Ljava/lang/String;)I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 928
    iget-object v3, p1, Lcom/hltz/classreminder/ScheduleParser$KbRow;->timeText:Ljava/lang/String;

    if-nez v3, :cond_2

    const-string p1, ""

    goto :goto_2

    :cond_2
    iget-object p1, p1, Lcom/hltz/classreminder/ScheduleParser$KbRow;->timeText:Ljava/lang/String;

    .line 930
    :goto_2
    new-instance v3, Landroid/widget/TextView;

    invoke-direct {v3, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 931
    invoke-virtual {v3, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 932
    const/high16 p1, 0x40e00000    # 7.0f

    invoke-virtual {v3, p1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 933
    invoke-virtual {v3, v1}, Landroid/widget/TextView;->setGravity(I)V

    .line 934
    const-string p1, "#9CA3AF"

    const-string v1, "#625B71"

    invoke-direct {p0, p1, v1}, Lcom/hltz/classreminder/MainActivity;->c(Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {v3, p1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 936
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 937
    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 938
    return-object v0
.end method

.method private setStatus(Ljava/lang/String;)V
    .locals 2

    .line 1161
    iget-object v0, p0, Lcom/hltz/classreminder/MainActivity;->ui:Landroid/os/Handler;

    new-instance v1, Lcom/hltz/classreminder/MainActivity$7;

    invoke-direct {v1, p0, p1}, Lcom/hltz/classreminder/MainActivity$7;-><init>(Lcom/hltz/classreminder/MainActivity;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 1167
    return-void
.end method

.method private setupSpinners()V
    .locals 10

    .line 528
    iget-object v0, p0, Lcom/hltz/classreminder/MainActivity;->store:Lcom/hltz/classreminder/Store;

    invoke-virtual {v0}, Lcom/hltz/classreminder/Store;->xnxq()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "2026-2027-1"

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/hltz/classreminder/MainActivity;->store:Lcom/hltz/classreminder/Store;

    invoke-virtual {v0}, Lcom/hltz/classreminder/Store;->xnxq()Ljava/lang/String;

    move-result-object v0

    .line 530
    :goto_0
    new-instance v1, Lcom/hltz/classreminder/MainActivity$2;

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    const v2, 0x1090008

    invoke-direct {v1, p0, p0, v2, v0}, Lcom/hltz/classreminder/MainActivity$2;-><init>(Lcom/hltz/classreminder/MainActivity;Landroid/content/Context;I[Ljava/lang/String;)V

    .line 547
    const v0, 0x1090009

    invoke-virtual {v1, v0}, Landroid/widget/ArrayAdapter;->setDropDownViewResource(I)V

    .line 548
    iget-object v3, p0, Lcom/hltz/classreminder/MainActivity;->spTerm:Landroid/widget/Spinner;

    invoke-virtual {v3, v1}, Landroid/widget/Spinner;->setAdapter(Landroid/widget/SpinnerAdapter;)V

    .line 550
    iget v1, p0, Lcom/hltz/classreminder/MainActivity;->selectedWeek:I

    const/4 v3, -0x2

    const/4 v4, 0x0

    const/4 v5, 0x1

    if-ne v1, v3, :cond_9

    .line 551
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v1

    .line 552
    new-instance v3, Ljava/text/SimpleDateFormat;

    const-string v6, "yyyy-MM-dd"

    sget-object v7, Ljava/util/Locale;->CHINA:Ljava/util/Locale;

    invoke-direct {v3, v6, v7}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    invoke-virtual {v1}, Ljava/util/Calendar;->getTime()Ljava/util/Date;

    move-result-object v6

    invoke-virtual {v3, v6}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v3

    .line 553
    iget-object v6, p0, Lcom/hltz/classreminder/MainActivity;->weeks:Ljava/util/List;

    invoke-static {v6, v3}, Lcom/hltz/classreminder/ScheduleParser;->currentWeekIndex(Ljava/util/List;Ljava/lang/String;)I

    move-result v3

    .line 554
    const/4 v6, 0x7

    invoke-virtual {v1, v6}, Ljava/util/Calendar;->get(I)I

    move-result v1

    .line 555
    if-eq v1, v6, :cond_2

    if-ne v1, v5, :cond_1

    goto :goto_1

    :cond_1
    move v7, v4

    goto :goto_2

    :cond_2
    :goto_1
    move v7, v5

    .line 556
    :goto_2
    nop

    .line 557
    iget-boolean v8, p0, Lcom/hltz/classreminder/MainActivity;->weekendAuto:Z

    if-eqz v8, :cond_3

    if-eqz v7, :cond_3

    if-lez v3, :cond_3

    iget-object v8, p0, Lcom/hltz/classreminder/MainActivity;->weeks:Ljava/util/List;

    invoke-interface {v8}, Ljava/util/List;->size()I

    move-result v8

    if-ge v3, v8, :cond_3

    add-int/lit8 v8, v3, 0x1

    goto :goto_3

    .line 558
    :cond_3
    move v8, v3

    :goto_3
    if-lez v8, :cond_4

    move v9, v8

    goto :goto_4

    :cond_4
    const/4 v9, -0x1

    :goto_4
    iput v9, p0, Lcom/hltz/classreminder/MainActivity;->selectedWeek:I

    .line 560
    iget-boolean v9, p0, Lcom/hltz/classreminder/MainActivity;->weekendAuto:Z

    if-eqz v9, :cond_6

    if-eqz v7, :cond_6

    if-lez v8, :cond_6

    iget-object v7, p0, Lcom/hltz/classreminder/MainActivity;->weeks:Ljava/util/List;

    invoke-interface {v7}, Ljava/util/List;->size()I

    move-result v7

    if-gt v8, v7, :cond_6

    .line 561
    iget-object v3, p0, Lcom/hltz/classreminder/MainActivity;->tvWeekTip:Landroid/widget/TextView;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "\u4eca\u5929\u662f"

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    if-ne v1, v6, :cond_5

    const-string v1, "\u5468\u516d"

    goto :goto_5

    :cond_5
    const-string v1, "\u5468\u65e5"

    :goto_5
    invoke-virtual {v7, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v6, "\uff0c\u5df2\u81ea\u52a8\u5207\u6362\u5230\u4e0b\u4e00\u5468\u8bfe\u8868\uff1a"

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v6, p0, Lcom/hltz/classreminder/MainActivity;->weeks:Ljava/util/List;

    sub-int/2addr v8, v5

    .line 562
    invoke-interface {v6, v8}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/hltz/classreminder/WeekInfo;

    iget-object v6, v6, Lcom/hltz/classreminder/WeekInfo;->label:Ljava/lang/String;

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 561
    invoke-virtual {v3, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_7

    .line 563
    :cond_6
    if-lez v3, :cond_7

    iget-object v1, p0, Lcom/hltz/classreminder/MainActivity;->weeks:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-gt v3, v1, :cond_7

    .line 564
    iget-object v1, p0, Lcom/hltz/classreminder/MainActivity;->tvWeekTip:Landroid/widget/TextView;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "\u5f53\u524d\u662f"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    iget-object v7, p0, Lcom/hltz/classreminder/MainActivity;->weeks:Ljava/util/List;

    sub-int/2addr v3, v5

    invoke-interface {v7, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/hltz/classreminder/WeekInfo;

    iget-object v3, v3, Lcom/hltz/classreminder/WeekInfo;->label:Ljava/lang/String;

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_7

    .line 566
    :cond_7
    iget-object v1, p0, Lcom/hltz/classreminder/MainActivity;->tvWeekTip:Landroid/widget/TextView;

    iget-object v3, p0, Lcom/hltz/classreminder/MainActivity;->weeks:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_8

    const-string v3, "\u540c\u6b65\u540e\u53ef\u9009\u62e9\u5468\u6b21"

    goto :goto_6

    :cond_8
    const-string v3, ""

    :goto_6
    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 568
    :goto_7
    goto :goto_9

    .line 569
    :cond_9
    iget-object v1, p0, Lcom/hltz/classreminder/MainActivity;->tvWeekTip:Landroid/widget/TextView;

    iget v3, p0, Lcom/hltz/classreminder/MainActivity;->selectedWeek:I

    if-lez v3, :cond_a

    iget v3, p0, Lcom/hltz/classreminder/MainActivity;->selectedWeek:I

    iget-object v6, p0, Lcom/hltz/classreminder/MainActivity;->weeks:Ljava/util/List;

    invoke-interface {v6}, Ljava/util/List;->size()I

    move-result v6

    if-gt v3, v6, :cond_a

    .line 570
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "\u6b63\u5728\u67e5\u770b\uff1a"

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v6, p0, Lcom/hltz/classreminder/MainActivity;->weeks:Ljava/util/List;

    iget v7, p0, Lcom/hltz/classreminder/MainActivity;->selectedWeek:I

    sub-int/2addr v7, v5

    invoke-interface {v6, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/hltz/classreminder/WeekInfo;

    iget-object v6, v6, Lcom/hltz/classreminder/WeekInfo;->label:Ljava/lang/String;

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    goto :goto_8

    .line 571
    :cond_a
    const-string v3, "\u663e\u793a\u5168\u90e8\u5468\u6b21"

    .line 569
    :goto_8
    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 574
    :goto_9
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 575
    const-string v3, "\u5168\u90e8"

    invoke-interface {v1, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 576
    iget-object v3, p0, Lcom/hltz/classreminder/MainActivity;->weeks:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_a
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_b

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/hltz/classreminder/WeekInfo;

    iget-object v6, v6, Lcom/hltz/classreminder/WeekInfo;->label:Ljava/lang/String;

    invoke-interface {v1, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_a

    .line 578
    :cond_b
    new-instance v3, Lcom/hltz/classreminder/MainActivity$3;

    invoke-direct {v3, p0, p0, v2, v1}, Lcom/hltz/classreminder/MainActivity$3;-><init>(Lcom/hltz/classreminder/MainActivity;Landroid/content/Context;ILjava/util/List;)V

    .line 595
    invoke-virtual {v3, v0}, Landroid/widget/ArrayAdapter;->setDropDownViewResource(I)V

    .line 597
    new-array v0, v5, [Z

    aput-boolean v5, v0, v4

    .line 598
    iget-object v1, p0, Lcom/hltz/classreminder/MainActivity;->spWeek:Landroid/widget/Spinner;

    invoke-virtual {v1, v3}, Landroid/widget/Spinner;->setAdapter(Landroid/widget/SpinnerAdapter;)V

    .line 599
    iget v1, p0, Lcom/hltz/classreminder/MainActivity;->selectedWeek:I

    if-lt v1, v5, :cond_c

    iget v1, p0, Lcom/hltz/classreminder/MainActivity;->selectedWeek:I

    iget-object v2, p0, Lcom/hltz/classreminder/MainActivity;->weeks:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-gt v1, v2, :cond_c

    iget v1, p0, Lcom/hltz/classreminder/MainActivity;->selectedWeek:I

    goto :goto_b

    :cond_c
    move v1, v4

    .line 600
    :goto_b
    iget-object v2, p0, Lcom/hltz/classreminder/MainActivity;->spWeek:Landroid/widget/Spinner;

    invoke-virtual {v2, v1, v4}, Landroid/widget/Spinner;->setSelection(IZ)V

    .line 601
    iget-object v1, p0, Lcom/hltz/classreminder/MainActivity;->spWeek:Landroid/widget/Spinner;

    new-instance v2, Lcom/hltz/classreminder/MainActivity$4;

    invoke-direct {v2, p0, v0}, Lcom/hltz/classreminder/MainActivity$4;-><init>(Lcom/hltz/classreminder/MainActivity;[Z)V

    invoke-virtual {v1, v2}, Landroid/widget/Spinner;->setOnItemSelectedListener(Landroid/widget/AdapterView$OnItemSelectedListener;)V

    .line 620
    return-void
.end method

.method private shortRoom(Ljava/lang/String;)Ljava/lang/String;
    .locals 5

    .line 1003
    if-eqz p1, :cond_6

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto/16 :goto_0

    .line 1004
    :cond_0
    const-string v0, "\uff08"

    const-string v1, "("

    invoke-virtual {p1, v0, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p1

    const-string v0, "\uff09"

    const-string v1, ")"

    invoke-virtual {p1, v0, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    .line 1006
    nop

    .line 1007
    const-string v0, "(\\d+\u6559)\\s*[-\uff0d]\\s*(\\d+[A-Za-z]?)"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v0

    .line 1008
    invoke-virtual {v0}, Ljava/util/regex/Matcher;->find()Z

    move-result v1

    const/4 v2, 0x2

    const-string v3, "-"

    const/4 v4, 0x1

    if-eqz v1, :cond_1

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v4}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {v0, v2}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 1010
    :cond_1
    nop

    .line 1011
    const-string v0, "(\\d+\u5b9e)\\s*[-\uff0d]\\s*(\\d+[A-Za-z]?)"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v0

    .line 1012
    invoke-virtual {v0}, Ljava/util/regex/Matcher;->find()Z

    move-result v1

    if-eqz v1, :cond_2

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v4}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {v0, v2}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 1014
    :cond_2
    const-string v0, "(\\d+\u6559)"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v0

    .line 1015
    invoke-virtual {v0}, Ljava/util/regex/Matcher;->find()Z

    move-result v1

    if-eqz v1, :cond_3

    invoke-virtual {v0, v4}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 1017
    :cond_3
    const-string v0, "(\\d+\u5b9e)"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v0

    .line 1018
    invoke-virtual {v0}, Ljava/util/regex/Matcher;->find()Z

    move-result v1

    if-eqz v1, :cond_4

    invoke-virtual {v0, v4}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 1020
    :cond_4
    const/16 v0, 0x2d

    invoke-virtual {p1, v0}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v0

    .line 1021
    if-lez v0, :cond_5

    add-int/2addr v0, v4

    invoke-virtual {p1, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    .line 1022
    :cond_5
    return-object p1

    .line 1003
    :cond_6
    :goto_0
    const-string p1, ""

    return-object p1
.end method

.method private showDetail(Lcom/hltz/classreminder/Course;)V
    .locals 5

    .line 1026
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 1027
    const-string v1, "\u6559\u5e08\uff1a"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p1, Lcom/hltz/classreminder/Course;->teacher:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    const-string v3, "-"

    if-eqz v2, :cond_0

    move-object v2, v3

    goto :goto_0

    :cond_0
    iget-object v2, p1, Lcom/hltz/classreminder/Course;->teacher:Ljava/lang/String;

    :goto_0
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "\n"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1028
    const-string v1, "\u6559\u5ba4\uff1a"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v4, p1, Lcom/hltz/classreminder/Course;->room:Ljava/lang/String;

    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_1

    move-object v4, v3

    goto :goto_1

    :cond_1
    iget-object v4, p1, Lcom/hltz/classreminder/Course;->room:Ljava/lang/String;

    :goto_1
    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1029
    const-string v1, "\u8282\u6b21\uff1a\u7b2c "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, p1, Lcom/hltz/classreminder/Course;->startSection:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, p1, Lcom/hltz/classreminder/Course;->endSection:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " \u8282\n"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1030
    const-string v1, "\u5468\u6b21\uff1a"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p1, Lcom/hltz/classreminder/Course;->weeks:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_2

    goto :goto_2

    :cond_2
    iget-object v3, p1, Lcom/hltz/classreminder/Course;->weeks:Ljava/lang/String;

    :goto_2
    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1031
    new-instance v1, Landroid/app/AlertDialog$Builder;

    invoke-direct {v1, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    iget-object p1, p1, Lcom/hltz/classreminder/Course;->name:Ljava/lang/String;

    .line 1032
    invoke-virtual {v1, p1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 1033
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 1034
    const-string v0, "\u77e5\u9053\u4e86"

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 1035
    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 1036
    return-void
.end method

.method private showWeekDateDialog(Ljava/lang/String;)V
    .locals 4

    .line 761
    if-eqz p1, :cond_2

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_1

    .line 762
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 763
    const/4 v1, 0x0

    :goto_0
    const/4 v2, 0x7

    if-ge v1, v2, :cond_1

    .line 764
    sget-object v2, Lcom/hltz/classreminder/MainActivity;->WD:[Ljava/lang/String;

    aget-object v2, v2, v1

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "\uff1a"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-static {p1, v1}, Lcom/hltz/classreminder/MainActivity;->dateAdd(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "\n"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 763
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 766
    :cond_1
    new-instance p1, Landroid/app/AlertDialog$Builder;

    invoke-direct {p1, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 767
    const-string v1, "\u672c\u5468\u65e5\u671f"

    invoke-virtual {p1, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 768
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 769
    const-string v0, "\u597d"

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 770
    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 771
    return-void

    .line 761
    :cond_2
    :goto_1
    return-void
.end method

.method private toast(Ljava/lang/String;)V
    .locals 1

    .line 1204
    const/4 v0, 0x0

    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 1205
    return-void
.end method

.method private updateWeather(Ljava/lang/String;Ljava/util/List;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Lcom/hltz/classreminder/Course;",
            ">;)V"
        }
    .end annotation

    .line 775
    iget-object v0, p0, Lcom/hltz/classreminder/MainActivity;->tvWeather:Landroid/widget/TextView;

    if-nez v0, :cond_0

    return-void

    .line 776
    :cond_0
    iget-boolean v0, p0, Lcom/hltz/classreminder/MainActivity;->weatherEnabled:Z

    if-nez v0, :cond_1

    .line 777
    iget-object p1, p0, Lcom/hltz/classreminder/MainActivity;->tvWeather:Landroid/widget/TextView;

    const/16 p2, 0x8

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setVisibility(I)V

    .line 778
    return-void

    .line 780
    :cond_1
    if-eqz p1, :cond_3

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_2

    goto :goto_0

    .line 781
    :cond_2
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/hltz/classreminder/MainActivity$5;

    invoke-direct {v1, p0, p2, p1}, Lcom/hltz/classreminder/MainActivity$5;-><init>(Lcom/hltz/classreminder/MainActivity;Ljava/util/List;Ljava/lang/String;)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 873
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 874
    return-void

    .line 780
    :cond_3
    :goto_0
    return-void
.end method

.method private weekBaseDate()Ljava/lang/String;
    .locals 8

    .line 703
    iget-object v0, p0, Lcom/hltz/classreminder/MainActivity;->store:Lcom/hltz/classreminder/Store;

    invoke-virtual {v0}, Lcom/hltz/classreminder/Store;->semesterStart()Ljava/lang/String;

    move-result-object v0

    .line 704
    if-eqz v0, :cond_2

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_1

    .line 705
    :cond_0
    iget v1, p0, Lcom/hltz/classreminder/MainActivity;->selectedWeek:I

    .line 706
    const/4 v2, 0x1

    if-ge v1, v2, :cond_1

    .line 708
    :try_start_0
    new-instance v3, Ljava/text/SimpleDateFormat;

    const-string v4, "yyyy-MM-dd"

    sget-object v5, Ljava/util/Locale;->CHINA:Ljava/util/Locale;

    invoke-direct {v3, v4, v5}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    .line 709
    invoke-virtual {v3, v0}, Ljava/text/SimpleDateFormat;->parse(Ljava/lang/String;)Ljava/util/Date;

    move-result-object v3

    .line 710
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    invoke-virtual {v3}, Ljava/util/Date;->getTime()J

    move-result-wide v6

    sub-long/2addr v4, v6

    const-wide/32 v6, 0x240c8400

    div-long/2addr v4, v6
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 711
    long-to-int v1, v4

    add-int/2addr v1, v2

    goto :goto_0

    .line 712
    :catch_0
    move-exception v3

    :goto_0
    nop

    .line 713
    if-ge v1, v2, :cond_1

    move v1, v2

    .line 715
    :cond_1
    sub-int/2addr v1, v2

    mul-int/lit8 v1, v1, 0x7

    invoke-static {v0, v1}, Lcom/hltz/classreminder/MainActivity;->dateAdd(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 704
    :cond_2
    :goto_1
    const-string v0, ""

    return-object v0
.end method

.method private weightLp(F)Landroid/widget/LinearLayout$LayoutParams;
    .locals 3

    .line 903
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, 0x0

    const/4 v2, -0x1

    invoke-direct {v0, v1, v2, p1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    return-object v0
.end method


# virtual methods
.method synthetic lambda$buildUi$0$com-hltz-classreminder-MainActivity(Landroid/view/View;)V
    .locals 1

    .line 181
    new-instance p1, Landroid/content/Intent;

    const-class v0, Lcom/hltz/classreminder/ScoreActivity;

    invoke-direct {p1, p0, v0}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {p0, p1}, Lcom/hltz/classreminder/MainActivity;->startActivity(Landroid/content/Intent;)V

    return-void
.end method

.method synthetic lambda$buildUi$1$com-hltz-classreminder-MainActivity(Landroid/view/View;)V
    .locals 1

    .line 189
    new-instance p1, Landroid/content/Intent;

    const-class v0, Lcom/hltz/classreminder/ChaoxingActivity;

    invoke-direct {p1, p0, v0}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {p0, p1}, Lcom/hltz/classreminder/MainActivity;->startActivity(Landroid/content/Intent;)V

    return-void
.end method

.method synthetic lambda$buildUi$10$com-hltz-classreminder-MainActivity(Landroid/widget/CompoundButton;Z)V
    .locals 5

    .line 421
    iput-boolean p2, p0, Lcom/hltz/classreminder/MainActivity;->weekOnly:Z

    .line 422
    const/4 p1, 0x0

    move v0, p1

    :goto_0
    const/4 v1, 0x7

    if-ge v0, v1, :cond_4

    .line 423
    const/4 v1, 0x5

    const/4 v2, 0x1

    if-eqz p2, :cond_1

    if-ge v0, v1, :cond_0

    goto :goto_1

    :cond_0
    move v3, p1

    goto :goto_2

    :cond_1
    :goto_1
    move v3, v2

    .line 424
    :goto_2
    iget-object v4, p0, Lcom/hltz/classreminder/MainActivity;->dayVisible:[Z

    aput-boolean v3, v4, v0

    .line 425
    iget-object v4, p0, Lcom/hltz/classreminder/MainActivity;->dayBoxes:[Landroid/widget/CheckBox;

    aget-object v4, v4, v0

    invoke-virtual {v4, v3}, Landroid/widget/CheckBox;->setChecked(Z)V

    .line 426
    iget-object v3, p0, Lcom/hltz/classreminder/MainActivity;->dayBoxes:[Landroid/widget/CheckBox;

    aget-object v3, v3, v0

    if-eqz p2, :cond_3

    if-ge v0, v1, :cond_2

    goto :goto_3

    :cond_2
    move v2, p1

    :cond_3
    :goto_3
    invoke-virtual {v3, v2}, Landroid/widget/CheckBox;->setEnabled(Z)V

    .line 422
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 428
    :cond_4
    invoke-direct {p0}, Lcom/hltz/classreminder/MainActivity;->renderGrid()V

    .line 429
    return-void
.end method

.method synthetic lambda$buildUi$2$com-hltz-classreminder-MainActivity(Landroid/view/View;)V
    .locals 0

    .line 204
    invoke-direct {p0}, Lcom/hltz/classreminder/MainActivity;->doSync()V

    return-void
.end method

.method synthetic lambda$buildUi$3$com-hltz-classreminder-MainActivity(Landroid/widget/CompoundButton;Z)V
    .locals 0

    .line 231
    iput-boolean p2, p0, Lcom/hltz/classreminder/MainActivity;->darkMode:Z

    .line 232
    iget-object p1, p0, Lcom/hltz/classreminder/MainActivity;->store:Lcom/hltz/classreminder/Store;

    invoke-virtual {p1, p2}, Lcom/hltz/classreminder/Store;->setDarkMode(Z)V

    .line 233
    invoke-direct {p0}, Lcom/hltz/classreminder/MainActivity;->buildUi()Landroid/view/View;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/hltz/classreminder/MainActivity;->setContentView(Landroid/view/View;)V

    .line 234
    invoke-direct {p0}, Lcom/hltz/classreminder/MainActivity;->initUi()V

    .line 235
    iget-object p1, p0, Lcom/hltz/classreminder/MainActivity;->settingsPanel:Landroid/widget/LinearLayout;

    const/4 p2, 0x0

    invoke-virtual {p1, p2}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 236
    return-void
.end method

.method synthetic lambda$buildUi$4$com-hltz-classreminder-MainActivity(Landroid/widget/CompoundButton;Z)V
    .locals 0

    .line 247
    iput-boolean p2, p0, Lcom/hltz/classreminder/MainActivity;->weatherEnabled:Z

    .line 248
    iget-object p1, p0, Lcom/hltz/classreminder/MainActivity;->store:Lcom/hltz/classreminder/Store;

    invoke-virtual {p1, p2}, Lcom/hltz/classreminder/Store;->setWeatherEnabled(Z)V

    .line 249
    if-nez p2, :cond_0

    iget-object p1, p0, Lcom/hltz/classreminder/MainActivity;->tvWeather:Landroid/widget/TextView;

    if-eqz p1, :cond_0

    .line 250
    iget-object p1, p0, Lcom/hltz/classreminder/MainActivity;->tvWeather:Landroid/widget/TextView;

    const/16 p2, 0x8

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setVisibility(I)V

    goto :goto_0

    .line 252
    :cond_0
    invoke-direct {p0}, Lcom/hltz/classreminder/MainActivity;->renderGrid()V

    .line 254
    :goto_0
    return-void
.end method

.method synthetic lambda$buildUi$5$com-hltz-classreminder-MainActivity(Landroid/widget/CompoundButton;Z)V
    .locals 1

    .line 284
    iput-boolean p2, p0, Lcom/hltz/classreminder/MainActivity;->customAdvance:Z

    .line 285
    iget-object p1, p0, Lcom/hltz/classreminder/MainActivity;->store:Lcom/hltz/classreminder/Store;

    invoke-virtual {p1, p2}, Lcom/hltz/classreminder/Store;->setCustomAdvance(Z)V

    .line 286
    iget-object p1, p0, Lcom/hltz/classreminder/MainActivity;->etAdvance:Landroid/widget/EditText;

    if-eqz p2, :cond_0

    const/4 v0, 0x0

    goto :goto_0

    :cond_0
    const/16 v0, 0x8

    :goto_0
    invoke-virtual {p1, v0}, Landroid/widget/EditText;->setVisibility(I)V

    .line 287
    if-eqz p2, :cond_2

    .line 288
    iget-object p1, p0, Lcom/hltz/classreminder/MainActivity;->etAdvance:Landroid/widget/EditText;

    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_1

    .line 289
    iget-object p1, p0, Lcom/hltz/classreminder/MainActivity;->etAdvance:Landroid/widget/EditText;

    const-string p2, "20"

    invoke-virtual {p1, p2}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 291
    :cond_1
    iget-object p1, p0, Lcom/hltz/classreminder/MainActivity;->store:Lcom/hltz/classreminder/Store;

    invoke-direct {p0}, Lcom/hltz/classreminder/MainActivity;->parseAdvance()I

    move-result p2

    invoke-virtual {p1, p2}, Lcom/hltz/classreminder/Store;->setAdvanceMinutes(I)V

    goto :goto_1

    .line 293
    :cond_2
    iget-object p1, p0, Lcom/hltz/classreminder/MainActivity;->store:Lcom/hltz/classreminder/Store;

    const/16 p2, 0x14

    invoke-virtual {p1, p2}, Lcom/hltz/classreminder/Store;->setAdvanceMinutes(I)V

    .line 295
    :goto_1
    return-void
.end method

.method synthetic lambda$buildUi$6$com-hltz-classreminder-MainActivity(Landroid/view/View;)V
    .locals 0

    .line 306
    invoke-direct {p0}, Lcom/hltz/classreminder/MainActivity;->doSync()V

    return-void
.end method

.method synthetic lambda$buildUi$7$com-hltz-classreminder-MainActivity(Landroid/view/View;)V
    .locals 1

    .line 318
    iget-object p1, p0, Lcom/hltz/classreminder/MainActivity;->settingsPanel:Landroid/widget/LinearLayout;

    iget-object v0, p0, Lcom/hltz/classreminder/MainActivity;->settingsPanel:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getVisibility()I

    move-result v0

    if-nez v0, :cond_0

    .line 319
    const/16 v0, 0x8

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 318
    :goto_0
    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 320
    return-void
.end method

.method synthetic lambda$buildUi$8$com-hltz-classreminder-MainActivity(Landroid/widget/CompoundButton;Z)V
    .locals 0

    .line 367
    iput-boolean p2, p0, Lcom/hltz/classreminder/MainActivity;->weekendAuto:Z

    .line 368
    iget-object p1, p0, Lcom/hltz/classreminder/MainActivity;->store:Lcom/hltz/classreminder/Store;

    invoke-virtual {p1, p2}, Lcom/hltz/classreminder/Store;->setWeekendAuto(Z)V

    .line 369
    const/4 p1, -0x2

    iput p1, p0, Lcom/hltz/classreminder/MainActivity;->selectedWeek:I

    .line 370
    invoke-direct {p0}, Lcom/hltz/classreminder/MainActivity;->setupSpinners()V

    .line 371
    invoke-direct {p0}, Lcom/hltz/classreminder/MainActivity;->renderGrid()V

    .line 372
    return-void
.end method

.method synthetic lambda$buildUi$9$com-hltz-classreminder-MainActivity(ILandroid/widget/CompoundButton;Z)V
    .locals 0

    .line 388
    iget-object p2, p0, Lcom/hltz/classreminder/MainActivity;->dayVisible:[Z

    aput-boolean p3, p2, p1

    .line 389
    invoke-direct {p0}, Lcom/hltz/classreminder/MainActivity;->renderGrid()V

    .line 390
    return-void
.end method

.method synthetic lambda$courseCell$12$com-hltz-classreminder-MainActivity(Lcom/hltz/classreminder/Course;Landroid/view/View;)V
    .locals 0

    .line 955
    invoke-direct {p0, p1}, Lcom/hltz/classreminder/MainActivity;->showDetail(Lcom/hltz/classreminder/Course;)V

    return-void
.end method

.method synthetic lambda$renderGrid$11$com-hltz-classreminder-MainActivity(Ljava/lang/String;Landroid/view/View;)V
    .locals 0

    .line 670
    invoke-direct {p0, p1}, Lcom/hltz/classreminder/MainActivity;->showWeekDateDialog(Ljava/lang/String;)V

    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 1

    .line 77
    invoke-static {p0}, Lcom/hltz/classreminder/Shell;->applyTheme(Landroid/app/Activity;)V
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 78
    new-instance p1, Lcom/hltz/classreminder/Store;

    invoke-direct {p1, p0}, Lcom/hltz/classreminder/Store;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Lcom/hltz/classreminder/MainActivity;->store:Lcom/hltz/classreminder/Store;

    .line 79
    iget-object p1, p0, Lcom/hltz/classreminder/MainActivity;->store:Lcom/hltz/classreminder/Store;

    invoke-virtual {p1}, Lcom/hltz/classreminder/Store;->weekendAuto()Z

    move-result p1

    iput-boolean p1, p0, Lcom/hltz/classreminder/MainActivity;->weekendAuto:Z

    .line 80
    iget-object p1, p0, Lcom/hltz/classreminder/MainActivity;->store:Lcom/hltz/classreminder/Store;

    invoke-virtual {p1}, Lcom/hltz/classreminder/Store;->customAdvance()Z

    move-result p1

    iput-boolean p1, p0, Lcom/hltz/classreminder/MainActivity;->customAdvance:Z

    .line 81
    iget-object p1, p0, Lcom/hltz/classreminder/MainActivity;->store:Lcom/hltz/classreminder/Store;

    invoke-static {p0}, Lcom/hltz/classreminder/Shell;->isDark(Landroid/app/Activity;)Z

    move-result p1

    iput-boolean p1, p0, Lcom/hltz/classreminder/MainActivity;->darkMode:Z

    .line 82
    iget-object p1, p0, Lcom/hltz/classreminder/MainActivity;->store:Lcom/hltz/classreminder/Store;

    invoke-virtual {p1}, Lcom/hltz/classreminder/Store;->weatherEnabled()Z

    move-result p1

    iput-boolean p1, p0, Lcom/hltz/classreminder/MainActivity;->weatherEnabled:Z

    .line 83
    invoke-direct {p0}, Lcom/hltz/classreminder/MainActivity;->buildUi()Landroid/view/View;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/hltz/classreminder/MainActivity;->setContentView(Landroid/view/View;)V

    .line 84
    invoke-direct {p0}, Lcom/hltz/classreminder/MainActivity;->initUi()V

    .line 86
    invoke-direct {p0}, Lcom/hltz/classreminder/MainActivity;->createChannel()V

    .line 87
    invoke-direct {p0}, Lcom/hltz/classreminder/MainActivity;->requestNotifPermission()V

    .line 88
    invoke-direct {p0}, Lcom/hltz/classreminder/MainActivity;->ensureExactAlarm()V

    .line 89
    invoke-static {p0}, Lcom/hltz/classreminder/ReminderScheduler;->scheduleAll(Landroid/content/Context;)I

    .line 92
    new-instance p1, Ljava/lang/Thread;

    new-instance v0, Lcom/hltz/classreminder/MainActivity$1;

    invoke-direct {v0, p0}, Lcom/hltz/classreminder/MainActivity$1;-><init>(Lcom/hltz/classreminder/MainActivity;)V

    invoke-direct {p1, v0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 100
    invoke-virtual {p1}, Ljava/lang/Thread;->start()V

    .line 101
    return-void
.end method



