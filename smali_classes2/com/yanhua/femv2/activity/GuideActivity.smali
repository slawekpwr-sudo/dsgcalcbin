.class public Lcom/yanhua/femv2/activity/GuideActivity;
.super Landroid/app/Activity;
.source "GuideActivity.java"


# static fields
.field private static final layouts:[I


# instance fields
.field private isFirstIn:Z

.field private views:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroid/view/View;",
            ">;"
        }
    .end annotation
.end field

.field private vp:Landroid/support/v4/view/ViewPager;

.field private vpAdapter:Lcom/yanhua/femv2/adapter/ViewPagerAdapter;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const/4 v0, 0x2

    new-array v0, v0, [I

    .line 41
    fill-array-data v0, :array_0

    sput-object v0, Lcom/yanhua/femv2/activity/GuideActivity;->layouts:[I

    return-void

    nop

    :array_0
    .array-data 4
        0x7f0c006a
        0x7f0c0179
    .end array-data
.end method

.method public constructor <init>()V
    .locals 1

    .line 28
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    const/4 v0, 0x0

    .line 34
    iput-boolean v0, p0, Lcom/yanhua/femv2/activity/GuideActivity;->isFirstIn:Z

    return-void
.end method


# virtual methods
.method protected attachBaseContext(Landroid/content/Context;)V
    .locals 1

    .line 77
    invoke-static {}, Lcom/yanhua/femv2/support/LanguageChange;->getLanguage()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/yanhua/femv2/support/YhContextWrapper;->wrap(Landroid/content/Context;Ljava/lang/String;)Landroid/content/ContextWrapper;

    move-result-object p1

    invoke-super {p0, p1}, Landroid/app/Activity;->attachBaseContext(Landroid/content/Context;)V

    return-void
.end method

.method public isFirstIn()Z
    .locals 1

    .line 38
    iget-boolean v0, p0, Lcom/yanhua/femv2/activity/GuideActivity;->isFirstIn:Z

    return v0
.end method

.method public onBackPressed()V
    .locals 0

    return-void
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .locals 4

    .line 50
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    const p1, 0x7f0c003d

    .line 51
    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/activity/GuideActivity;->setContentView(I)V

    .line 52
    invoke-virtual {p0}, Lcom/yanhua/femv2/activity/GuideActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    const/4 v0, 0x0

    if-eqz p1, :cond_0

    .line 53
    invoke-virtual {p0}, Lcom/yanhua/femv2/activity/GuideActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    const-string v1, "FIRST_IN"

    invoke-virtual {p1, v1, v0}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result p1

    iput-boolean p1, p0, Lcom/yanhua/femv2/activity/GuideActivity;->isFirstIn:Z

    .line 54
    :cond_0
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lcom/yanhua/femv2/activity/GuideActivity;->views:Ljava/util/List;

    .line 55
    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x2

    invoke-direct {p1, v1, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 57
    invoke-virtual {p0}, Lcom/yanhua/femv2/activity/GuideActivity;->getLayoutInflater()Landroid/view/LayoutInflater;

    move-result-object p1

    .line 59
    :goto_0
    sget-object v1, Lcom/yanhua/femv2/activity/GuideActivity;->layouts:[I

    array-length v2, v1

    if-ge v0, v2, :cond_1

    .line 60
    iget-object v2, p0, Lcom/yanhua/femv2/activity/GuideActivity;->views:Ljava/util/List;

    aget v1, v1, v0

    const/4 v3, 0x0

    invoke-virtual {p1, v1, v3}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v1

    invoke-interface {v2, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    const p1, 0x7f09050d

    .line 62
    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/activity/GuideActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/support/v4/view/ViewPager;

    iput-object p1, p0, Lcom/yanhua/femv2/activity/GuideActivity;->vp:Landroid/support/v4/view/ViewPager;

    .line 64
    new-instance p1, Lcom/yanhua/femv2/adapter/ViewPagerAdapter;

    iget-object v0, p0, Lcom/yanhua/femv2/activity/GuideActivity;->views:Ljava/util/List;

    invoke-direct {p1, p0, v0}, Lcom/yanhua/femv2/adapter/ViewPagerAdapter;-><init>(Landroid/content/Context;Ljava/util/List;)V

    iput-object p1, p0, Lcom/yanhua/femv2/activity/GuideActivity;->vpAdapter:Lcom/yanhua/femv2/adapter/ViewPagerAdapter;

    .line 65
    iget-object p1, p0, Lcom/yanhua/femv2/activity/GuideActivity;->vp:Landroid/support/v4/view/ViewPager;

    iget-object v0, p0, Lcom/yanhua/femv2/activity/GuideActivity;->vpAdapter:Lcom/yanhua/femv2/adapter/ViewPagerAdapter;

    invoke-virtual {p1, v0}, Landroid/support/v4/view/ViewPager;->setAdapter(Landroid/support/v4/view/PagerAdapter;)V

    .line 66
    invoke-static {}, Lcom/yanhua/femv2/common/AppContext;->getInstance()Lcom/yanhua/femv2/common/AppContext;

    move-result-object p1

    invoke-virtual {p1}, Lcom/yanhua/femv2/common/AppContext;->closeActivitis()V

    .line 67
    invoke-static {}, Lcom/yanhua/femv2/common/AppContext;->getInstance()Lcom/yanhua/femv2/common/AppContext;

    move-result-object p1

    invoke-virtual {p1}, Lcom/yanhua/femv2/common/AppContext;->clear()V

    .line 68
    invoke-static {}, Lcom/yanhua/femv2/common/AppContext;->getInstance()Lcom/yanhua/femv2/common/AppContext;

    move-result-object p1

    invoke-virtual {p1, p0}, Lcom/yanhua/femv2/common/AppContext;->put(Landroid/app/Activity;)V

    return-void
.end method
