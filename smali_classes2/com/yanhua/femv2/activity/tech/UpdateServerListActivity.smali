.class public Lcom/yanhua/femv2/activity/tech/UpdateServerListActivity;
.super Landroid/app/Activity;
.source "UpdateServerListActivity.java"


# instance fields
.field allServices:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/yanhua/femv2/model/tech/TechInfo$Service;",
            ">;"
        }
    .end annotation
.end field

.field mBackImg:Landroid/widget/ImageView;

.field mContext:Landroid/content/Context;

.field mServerLV:Landroid/widget/ListView;

.field mServerListAdapter:Lcom/yanhua/femv2/adapter/UpdataServerListAdapter;

.field mSubmitBtn:Landroid/widget/Button;

.field selectedServices:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/yanhua/femv2/model/tech/TechInfo$Service;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 36
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    .line 48
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/yanhua/femv2/activity/tech/UpdateServerListActivity;->selectedServices:Ljava/util/List;

    return-void
.end method

.method static synthetic access$000(Lcom/yanhua/femv2/activity/tech/UpdateServerListActivity;)V
    .locals 0

    .line 36
    invoke-direct {p0}, Lcom/yanhua/femv2/activity/tech/UpdateServerListActivity;->dismissLoadingProgress()V

    return-void
.end method

.method private dismissLoadingProgress()V
    .locals 0

    return-void
.end method

.method private showLoadingProgress()V
    .locals 0

    return-void
.end method


# virtual methods
.method protected attachBaseContext(Landroid/content/Context;)V
    .locals 1

    .line 127
    invoke-static {}, Lcom/yanhua/femv2/support/LanguageChange;->getLanguage()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/yanhua/femv2/support/YhContextWrapper;->wrap(Landroid/content/Context;Ljava/lang/String;)Landroid/content/ContextWrapper;

    move-result-object p1

    invoke-super {p0, p1}, Landroid/app/Activity;->attachBaseContext(Landroid/content/Context;)V

    return-void
.end method

.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 108
    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result p1

    const v0, 0x7f09041e

    if-eq p1, v0, :cond_1

    const v0, 0x7f09046f

    if-eq p1, v0, :cond_0

    goto :goto_0

    .line 113
    :cond_0
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/UpdateServerListActivity;->mServerListAdapter:Lcom/yanhua/femv2/adapter/UpdataServerListAdapter;

    invoke-virtual {p1}, Lcom/yanhua/femv2/adapter/UpdataServerListAdapter;->getSelectedIds()Ljava/util/List;

    move-result-object p1

    .line 114
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "ids:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, ""

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 115
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    .line 116
    check-cast p1, Ljava/util/ArrayList;

    const-string v1, "selected_list"

    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putIntegerArrayListExtra(Ljava/lang/String;Ljava/util/ArrayList;)Landroid/content/Intent;

    const/4 p1, -0x1

    .line 117
    invoke-virtual {p0, p1, v0}, Lcom/yanhua/femv2/activity/tech/UpdateServerListActivity;->setResult(ILandroid/content/Intent;)V

    .line 118
    invoke-virtual {p0}, Lcom/yanhua/femv2/activity/tech/UpdateServerListActivity;->finish()V

    goto :goto_0

    .line 110
    :cond_1
    invoke-virtual {p0}, Lcom/yanhua/femv2/activity/tech/UpdateServerListActivity;->finish()V

    :goto_0
    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 6

    .line 51
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    const/4 p1, 0x0

    .line 52
    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/activity/tech/UpdateServerListActivity;->setResult(I)V

    .line 53
    iput-object p0, p0, Lcom/yanhua/femv2/activity/tech/UpdateServerListActivity;->mContext:Landroid/content/Context;

    const v0, 0x7f0c005e

    .line 54
    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/activity/tech/UpdateServerListActivity;->setContentView(I)V

    .line 55
    invoke-static {p0}, Lbutterknife/ButterKnife;->bind(Landroid/app/Activity;)Lbutterknife/Unbinder;

    .line 56
    new-instance v0, Lcom/yanhua/femv2/adapter/UpdataServerListAdapter;

    invoke-direct {v0, p0}, Lcom/yanhua/femv2/adapter/UpdataServerListAdapter;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/yanhua/femv2/activity/tech/UpdateServerListActivity;->mServerListAdapter:Lcom/yanhua/femv2/adapter/UpdataServerListAdapter;

    .line 57
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/UpdateServerListActivity;->mServerLV:Landroid/widget/ListView;

    iget-object v1, p0, Lcom/yanhua/femv2/activity/tech/UpdateServerListActivity;->mServerListAdapter:Lcom/yanhua/femv2/adapter/UpdataServerListAdapter;

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    .line 58
    invoke-virtual {p0}, Lcom/yanhua/femv2/activity/tech/UpdateServerListActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const-string v1, "selected_list"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->getParcelableArrayExtra(Ljava/lang/String;)[Landroid/os/Parcelable;

    move-result-object v0

    .line 59
    invoke-virtual {p0}, Lcom/yanhua/femv2/activity/tech/UpdateServerListActivity;->getIntent()Landroid/content/Intent;

    move-result-object v1

    const-string v2, "all_list"

    invoke-virtual {v1, v2}, Landroid/content/Intent;->getParcelableArrayExtra(Ljava/lang/String;)[Landroid/os/Parcelable;

    move-result-object v1

    if-eqz v0, :cond_0

    .line 61
    array-length v2, v0

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v2, :cond_0

    aget-object v4, v0, v3

    .line 62
    iget-object v5, p0, Lcom/yanhua/femv2/activity/tech/UpdateServerListActivity;->selectedServices:Ljava/util/List;

    check-cast v4, Lcom/yanhua/femv2/model/tech/TechInfo$Service;

    invoke-interface {v5, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_0
    if-eqz v1, :cond_2

    .line 67
    new-instance v0, Ljava/util/ArrayList;

    array-length v2, v1

    invoke-direct {v0, v2}, Ljava/util/ArrayList;-><init>(I)V

    iput-object v0, p0, Lcom/yanhua/femv2/activity/tech/UpdateServerListActivity;->allServices:Ljava/util/List;

    .line 68
    array-length v0, v1

    :goto_1
    if-ge p1, v0, :cond_1

    aget-object v2, v1, p1

    .line 69
    iget-object v3, p0, Lcom/yanhua/femv2/activity/tech/UpdateServerListActivity;->allServices:Ljava/util/List;

    check-cast v2, Lcom/yanhua/femv2/model/tech/TechInfo$Service;

    invoke-interface {v3, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 p1, p1, 0x1

    goto :goto_1

    .line 71
    :cond_1
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/UpdateServerListActivity;->mServerListAdapter:Lcom/yanhua/femv2/adapter/UpdataServerListAdapter;

    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/UpdateServerListActivity;->allServices:Ljava/util/List;

    iget-object v1, p0, Lcom/yanhua/femv2/activity/tech/UpdateServerListActivity;->selectedServices:Ljava/util/List;

    invoke-virtual {p1, v0, v1}, Lcom/yanhua/femv2/adapter/UpdataServerListAdapter;->setData(Ljava/util/List;Ljava/util/List;)V

    :cond_2
    return-void
.end method

.method protected onResume()V
    .locals 2

    .line 77
    invoke-super {p0}, Landroid/app/Activity;->onResume()V

    .line 78
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/UpdateServerListActivity;->allServices:Ljava/util/List;

    if-nez v0, :cond_0

    .line 79
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/yanhua/femv2/activity/tech/UpdateServerListActivity;->allServices:Ljava/util/List;

    .line 80
    invoke-direct {p0}, Lcom/yanhua/femv2/activity/tech/UpdateServerListActivity;->showLoadingProgress()V

    .line 81
    invoke-static {}, Lcom/yanhua/rong_yun_server/RongYunServer;->getInstance()Lcom/yanhua/rong_yun_server/RongYunServer;

    move-result-object v0

    new-instance v1, Lcom/yanhua/femv2/activity/tech/UpdateServerListActivity$1;

    invoke-direct {v1, p0}, Lcom/yanhua/femv2/activity/tech/UpdateServerListActivity$1;-><init>(Lcom/yanhua/femv2/activity/tech/UpdateServerListActivity;)V

    invoke-virtual {v0, v1}, Lcom/yanhua/rong_yun_server/RongYunServer;->getServiceList(Lcom/yanhua/rong_yun_server/IRSHttpReqCallback;)V

    :cond_0
    return-void
.end method
