.class public Lcom/yanhua/femv2/activity/tech/UpdateBrandListActivity;
.super Landroid/app/Activity;
.source "UpdateBrandListActivity.java"


# static fields
.field private static TAG:Ljava/lang/String;


# instance fields
.field allBrands:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/yanhua/femv2/model/tech/TechInfo$Brand;",
            ">;"
        }
    .end annotation
.end field

.field mBrandAdapter:Lcom/yanhua/femv2/presenter/BrandAdapter;

.field mBrandLV:Landroid/widget/ListView;

.field mBtnSubmit:Landroid/widget/Button;

.field mContext:Landroid/content/Context;

.field selectedBrands:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/yanhua/femv2/model/tech/TechInfo$Brand;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 37
    const-class v0, Lcom/yanhua/femv2/activity/tech/UpdateBrandListActivity;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/yanhua/femv2/activity/tech/UpdateBrandListActivity;->TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 36
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    .line 45
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/yanhua/femv2/activity/tech/UpdateBrandListActivity;->selectedBrands:Ljava/util/List;

    return-void
.end method


# virtual methods
.method protected attachBaseContext(Landroid/content/Context;)V
    .locals 1

    .line 126
    invoke-static {}, Lcom/yanhua/femv2/support/LanguageChange;->getLanguage()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/yanhua/femv2/support/YhContextWrapper;->wrap(Landroid/content/Context;Ljava/lang/String;)Landroid/content/ContextWrapper;

    move-result-object p1

    invoke-super {p0, p1}, Landroid/app/Activity;->attachBaseContext(Landroid/content/Context;)V

    return-void
.end method

.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 104
    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result p1

    const v0, 0x7f09041e

    if-eq p1, v0, :cond_2

    const v0, 0x7f09046e

    if-eq p1, v0, :cond_0

    goto :goto_0

    .line 109
    :cond_0
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/UpdateBrandListActivity;->mBtnSubmit:Landroid/widget/Button;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/widget/Button;->setEnabled(Z)V

    .line 110
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/UpdateBrandListActivity;->mBrandAdapter:Lcom/yanhua/femv2/presenter/BrandAdapter;

    invoke-virtual {p1}, Lcom/yanhua/femv2/presenter/BrandAdapter;->getSelectedIds()Ljava/util/List;

    move-result-object p1

    .line 111
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    const/4 v1, 0x1

    if-ge v0, v1, :cond_1

    .line 112
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/UpdateBrandListActivity;->mContext:Landroid/content/Context;

    const v0, 0x7f100406

    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/activity/tech/UpdateBrandListActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/yanhua/femv2/utils/ToastUtil;->showTipMessage(Landroid/content/Context;Ljava/lang/String;)V

    return-void

    .line 115
    :cond_1
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    .line 116
    check-cast p1, Ljava/util/ArrayList;

    const-string v1, "selected_list"

    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putIntegerArrayListExtra(Ljava/lang/String;Ljava/util/ArrayList;)Landroid/content/Intent;

    const/4 p1, -0x1

    .line 117
    invoke-virtual {p0, p1, v0}, Lcom/yanhua/femv2/activity/tech/UpdateBrandListActivity;->setResult(ILandroid/content/Intent;)V

    .line 118
    invoke-virtual {p0}, Lcom/yanhua/femv2/activity/tech/UpdateBrandListActivity;->finish()V

    goto :goto_0

    .line 106
    :cond_2
    invoke-virtual {p0}, Lcom/yanhua/femv2/activity/tech/UpdateBrandListActivity;->finish()V

    :goto_0
    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 6

    .line 48
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    const/4 p1, 0x0

    .line 49
    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/activity/tech/UpdateBrandListActivity;->setResult(I)V

    .line 50
    iput-object p0, p0, Lcom/yanhua/femv2/activity/tech/UpdateBrandListActivity;->mContext:Landroid/content/Context;

    const v0, 0x7f0c005f

    .line 51
    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/activity/tech/UpdateBrandListActivity;->setContentView(I)V

    .line 52
    invoke-static {p0}, Lbutterknife/ButterKnife;->bind(Landroid/app/Activity;)Lbutterknife/Unbinder;

    .line 54
    new-instance v0, Lcom/yanhua/femv2/presenter/BrandAdapter;

    iget-object v1, p0, Lcom/yanhua/femv2/activity/tech/UpdateBrandListActivity;->mContext:Landroid/content/Context;

    invoke-direct {v0, v1}, Lcom/yanhua/femv2/presenter/BrandAdapter;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/yanhua/femv2/activity/tech/UpdateBrandListActivity;->mBrandAdapter:Lcom/yanhua/femv2/presenter/BrandAdapter;

    .line 55
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/UpdateBrandListActivity;->mBrandLV:Landroid/widget/ListView;

    iget-object v1, p0, Lcom/yanhua/femv2/activity/tech/UpdateBrandListActivity;->mBrandAdapter:Lcom/yanhua/femv2/presenter/BrandAdapter;

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    .line 57
    invoke-virtual {p0}, Lcom/yanhua/femv2/activity/tech/UpdateBrandListActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const-string v1, "selected_list"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->getParcelableArrayExtra(Ljava/lang/String;)[Landroid/os/Parcelable;

    move-result-object v0

    .line 58
    invoke-virtual {p0}, Lcom/yanhua/femv2/activity/tech/UpdateBrandListActivity;->getIntent()Landroid/content/Intent;

    move-result-object v1

    const-string v2, "all_list"

    invoke-virtual {v1, v2}, Landroid/content/Intent;->getParcelableArrayExtra(Ljava/lang/String;)[Landroid/os/Parcelable;

    move-result-object v1

    if-eqz v0, :cond_0

    .line 60
    array-length v2, v0

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v2, :cond_0

    aget-object v4, v0, v3

    .line 61
    iget-object v5, p0, Lcom/yanhua/femv2/activity/tech/UpdateBrandListActivity;->selectedBrands:Ljava/util/List;

    check-cast v4, Lcom/yanhua/femv2/model/tech/TechInfo$Brand;

    invoke-interface {v5, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_0
    if-eqz v1, :cond_2

    .line 65
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/yanhua/femv2/activity/tech/UpdateBrandListActivity;->allBrands:Ljava/util/List;

    .line 66
    array-length v0, v1

    :goto_1
    if-ge p1, v0, :cond_1

    aget-object v2, v1, p1

    .line 67
    iget-object v3, p0, Lcom/yanhua/femv2/activity/tech/UpdateBrandListActivity;->allBrands:Ljava/util/List;

    check-cast v2, Lcom/yanhua/femv2/model/tech/TechInfo$Brand;

    invoke-interface {v3, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 p1, p1, 0x1

    goto :goto_1

    .line 69
    :cond_1
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/UpdateBrandListActivity;->mBrandAdapter:Lcom/yanhua/femv2/presenter/BrandAdapter;

    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/UpdateBrandListActivity;->allBrands:Ljava/util/List;

    iget-object v1, p0, Lcom/yanhua/femv2/activity/tech/UpdateBrandListActivity;->selectedBrands:Ljava/util/List;

    invoke-virtual {p1, v0, v1}, Lcom/yanhua/femv2/presenter/BrandAdapter;->setData(Ljava/util/List;Ljava/util/List;)V

    :cond_2
    return-void
.end method

.method protected onResume()V
    .locals 2

    .line 75
    invoke-super {p0}, Landroid/app/Activity;->onResume()V

    .line 76
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/UpdateBrandListActivity;->allBrands:Ljava/util/List;

    if-nez v0, :cond_0

    .line 77
    invoke-static {}, Lcom/yanhua/rong_yun_server/RongYunServer;->getInstance()Lcom/yanhua/rong_yun_server/RongYunServer;

    move-result-object v0

    new-instance v1, Lcom/yanhua/femv2/activity/tech/UpdateBrandListActivity$1;

    invoke-direct {v1, p0}, Lcom/yanhua/femv2/activity/tech/UpdateBrandListActivity$1;-><init>(Lcom/yanhua/femv2/activity/tech/UpdateBrandListActivity;)V

    invoke-virtual {v0, v1}, Lcom/yanhua/rong_yun_server/RongYunServer;->getBrandList(Lcom/yanhua/rong_yun_server/IRSHttpReqCallback;)V

    :cond_0
    return-void
.end method
