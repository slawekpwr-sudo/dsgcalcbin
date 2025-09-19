.class public Lcom/yanhua/femv2/activity/FAQActivity;
.super Landroid/app/Activity;
.source "FAQActivity.java"


# static fields
.field public static final FAQ_FILE_RELATION_PATH:Ljava/lang/String; = "FAQ/FAQ.txt"

.field public static final FAQ_LINK:Ljava/lang/String; = "link"

.field public static final FAQ_Q_KEY:Ljava/lang/String; = "question_key"

.field public static final FAQ_TITLE:Ljava/lang/String; = "title"

.field public static final FAQ_URL_KEY:Ljava/lang/String; = "url_key"

.field private static final TAG:Ljava/lang/String;


# instance fields
.field cnArr:Lorg/json/JSONArray;

.field enArr:Lorg/json/JSONArray;

.field private faqAdapter:Lcom/yanhua/femv2/adapter/FaqAdapter;

.field private index:I


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 29
    const-class v0, Lcom/yanhua/femv2/activity/FAQActivity;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/yanhua/femv2/activity/FAQActivity;->TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 28
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    const/4 v0, 0x0

    .line 40
    iput v0, p0, Lcom/yanhua/femv2/activity/FAQActivity;->index:I

    return-void
.end method

.method static synthetic access$000(Lcom/yanhua/femv2/activity/FAQActivity;)Lorg/json/JSONArray;
    .locals 0

    .line 28
    invoke-direct {p0}, Lcom/yanhua/femv2/activity/FAQActivity;->getCurrentArr()Lorg/json/JSONArray;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$102(Lcom/yanhua/femv2/activity/FAQActivity;I)I
    .locals 0

    .line 28
    iput p1, p0, Lcom/yanhua/femv2/activity/FAQActivity;->index:I

    return p1
.end method

.method static synthetic access$200(Lcom/yanhua/femv2/activity/FAQActivity;)Lcom/yanhua/femv2/adapter/FaqAdapter;
    .locals 0

    .line 28
    iget-object p0, p0, Lcom/yanhua/femv2/activity/FAQActivity;->faqAdapter:Lcom/yanhua/femv2/adapter/FaqAdapter;

    return-object p0
.end method

.method private getCurrentArr()Lorg/json/JSONArray;
    .locals 1

    .line 127
    iget v0, p0, Lcom/yanhua/femv2/activity/FAQActivity;->index:I

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/yanhua/femv2/activity/FAQActivity;->cnArr:Lorg/json/JSONArray;

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/yanhua/femv2/activity/FAQActivity;->enArr:Lorg/json/JSONArray;

    :goto_0
    return-object v0
.end method

.method private initView()V
    .locals 3

    const/4 v0, 0x4

    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    const-string v2, ".using"

    aput-object v2, v0, v1

    const/4 v1, 0x1

    const-string v2, "CCDP_Web"

    aput-object v2, v0, v1

    .line 91
    invoke-static {}, Lcom/yanhua/femv2/support/LanguageChange;->getLanguage()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/yanhua/femv2/utils/LanguageUtil;->getServerInitZipLang(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x2

    aput-object v1, v0, v2

    const/4 v1, 0x3

    const-string v2, "FAQ/FAQ.txt"

    aput-object v2, v0, v1

    .line 90
    invoke-static {v0}, Lcom/yanhua/femv2/utils/FileUtils;->combinePath([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 92
    invoke-static {}, Lcom/yanhua/femv2/support/LocalResManager;->getInstance()Lcom/yanhua/femv2/support/LocalResManager;

    move-result-object v1

    new-instance v2, Lcom/yanhua/femv2/activity/FAQActivity$4;

    invoke-direct {v2, p0}, Lcom/yanhua/femv2/activity/FAQActivity$4;-><init>(Lcom/yanhua/femv2/activity/FAQActivity;)V

    invoke-virtual {v1, v0, v2}, Lcom/yanhua/femv2/support/LocalResManager;->checkLocalResource(Ljava/lang/String;Lcom/yanhua/femv2/support/LocalResManager$Handler;)V

    return-void
.end method


# virtual methods
.method protected attachBaseContext(Landroid/content/Context;)V
    .locals 1

    .line 132
    invoke-static {}, Lcom/yanhua/femv2/support/LanguageChange;->getLanguage()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/yanhua/femv2/support/YhContextWrapper;->wrap(Landroid/content/Context;Ljava/lang/String;)Landroid/content/ContextWrapper;

    move-result-object p1

    invoke-super {p0, p1}, Landroid/app/Activity;->attachBaseContext(Landroid/content/Context;)V

    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 2

    .line 43
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    const/4 p1, 0x0

    .line 44
    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/activity/FAQActivity;->setResult(I)V

    const p1, 0x7f0c0030

    .line 45
    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/activity/FAQActivity;->setContentView(I)V

    const p1, 0x7f090236

    .line 48
    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/activity/FAQActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ListView;

    .line 49
    new-instance v0, Lcom/yanhua/femv2/adapter/FaqAdapter;

    const/4 v1, 0x0

    invoke-direct {v0, v1, p0}, Lcom/yanhua/femv2/adapter/FaqAdapter;-><init>(Lorg/json/JSONArray;Landroid/content/Context;)V

    iput-object v0, p0, Lcom/yanhua/femv2/activity/FAQActivity;->faqAdapter:Lcom/yanhua/femv2/adapter/FaqAdapter;

    .line 50
    iget-object v0, p0, Lcom/yanhua/femv2/activity/FAQActivity;->faqAdapter:Lcom/yanhua/femv2/adapter/FaqAdapter;

    invoke-virtual {p1, v0}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    const v0, 0x7f09041d

    .line 51
    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/activity/FAQActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    new-instance v1, Lcom/yanhua/femv2/activity/FAQActivity$1;

    invoke-direct {v1, p0}, Lcom/yanhua/femv2/activity/FAQActivity$1;-><init>(Lcom/yanhua/femv2/activity/FAQActivity;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v0, 0x7f090047

    .line 57
    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/activity/FAQActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    const v1, 0x7f100169

    invoke-virtual {p0, v1}, Lcom/yanhua/femv2/activity/FAQActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 59
    new-instance v0, Lcom/yanhua/femv2/activity/FAQActivity$2;

    invoke-direct {v0, p0}, Lcom/yanhua/femv2/activity/FAQActivity$2;-><init>(Lcom/yanhua/femv2/activity/FAQActivity;)V

    invoke-virtual {p1, v0}, Landroid/widget/ListView;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V

    const p1, 0x7f090404

    .line 74
    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/activity/FAQActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;

    .line 75
    iget v0, p0, Lcom/yanhua/femv2/activity/FAQActivity;->index:I

    invoke-virtual {p1, v0}, Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;->setSelectedIndex(I)V

    .line 76
    iget-object v0, p0, Lcom/yanhua/femv2/activity/FAQActivity;->faqAdapter:Lcom/yanhua/femv2/adapter/FaqAdapter;

    invoke-virtual {v0}, Lcom/yanhua/femv2/adapter/FaqAdapter;->notifyDataSetChanged()V

    .line 77
    new-instance v0, Lcom/yanhua/femv2/activity/FAQActivity$3;

    invoke-direct {v0, p0}, Lcom/yanhua/femv2/activity/FAQActivity$3;-><init>(Lcom/yanhua/femv2/activity/FAQActivity;)V

    invoke-virtual {p1, v0}, Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;->setOnSegmentChangedListener(Lcn/carbs/android/segmentcontrolview/library/SegmentControlView$OnSegmentChangedListener;)V

    .line 86
    invoke-direct {p0}, Lcom/yanhua/femv2/activity/FAQActivity;->initView()V

    return-void
.end method
