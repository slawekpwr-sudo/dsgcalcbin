.class public Lcom/yanhua/femv2/activity/tech/ServiceMemberListActivity;
.super Landroid/app/Activity;
.source "ServiceMemberListActivity.java"

# interfaces
.implements Landroid/widget/AdapterView$OnItemClickListener;


# static fields
.field public static final MEMBER_TYPE:Ljava/lang/String; = "member_type"

.field public static final MEMBER_TYPE_SALESMEN:I = 0x0

.field public static final MEMBER_TYPE_TECHNICIAN:I = 0x1

.field public static final SELECT_USER_ID:Ljava/lang/String; = "select_user_id"


# instance fields
.field private adapter:Lcom/yanhua/femv2/adapter/ServiceMemberAdapter;

.field edit:Lcom/yanhua/femv2/ui/SearchEditText;

.field mListView:Landroid/widget/ListView;

.field private memberType:I


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 46
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    return-void
.end method

.method static synthetic access$000(Lcom/yanhua/femv2/activity/tech/ServiceMemberListActivity;Ljava/util/List;)V
    .locals 0

    .line 46
    invoke-direct {p0, p1}, Lcom/yanhua/femv2/activity/tech/ServiceMemberListActivity;->showData(Ljava/util/List;)V

    return-void
.end method

.method static synthetic access$100(Lcom/yanhua/femv2/activity/tech/ServiceMemberListActivity;)Lcom/yanhua/femv2/adapter/ServiceMemberAdapter;
    .locals 0

    .line 46
    iget-object p0, p0, Lcom/yanhua/femv2/activity/tech/ServiceMemberListActivity;->adapter:Lcom/yanhua/femv2/adapter/ServiceMemberAdapter;

    return-object p0
.end method

.method private initSalesmenData()V
    .locals 5

    .line 85
    new-instance v0, Lcom/yanhua/femv2/activity/tech/ServiceMemberListActivity$1;

    invoke-direct {v0, p0}, Lcom/yanhua/femv2/activity/tech/ServiceMemberListActivity$1;-><init>(Lcom/yanhua/femv2/activity/tech/ServiceMemberListActivity;)V

    const/4 v1, 0x2

    const/4 v2, 0x1

    const/4 v3, 0x0

    const/4 v4, 0x3

    invoke-static {v1, v2, v3, v4, v0}, Lcom/yanhua/femv2/model/tech/UserInfoManager;->getManagerList(IZZILcom/yanhua/femv2/model/tech/UserInfoManager$Callback;)V

    return-void
.end method

.method private initTechnicianData()V
    .locals 4

    .line 102
    new-instance v0, Lcom/yanhua/femv2/activity/tech/ServiceMemberListActivity$2;

    invoke-direct {v0, p0}, Lcom/yanhua/femv2/activity/tech/ServiceMemberListActivity$2;-><init>(Lcom/yanhua/femv2/activity/tech/ServiceMemberListActivity;)V

    const/4 v1, 0x3

    const/4 v2, 0x1

    const/4 v3, 0x0

    invoke-static {v1, v2, v3, v1, v0}, Lcom/yanhua/femv2/model/tech/UserInfoManager;->getManagerList(IZZILcom/yanhua/femv2/model/tech/UserInfoManager$Callback;)V

    return-void
.end method

.method private initView()V
    .locals 2

    .line 137
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/ServiceMemberListActivity;->mListView:Landroid/widget/ListView;

    invoke-virtual {v0, p0}, Landroid/widget/ListView;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V

    .line 138
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/ServiceMemberListActivity;->mListView:Landroid/widget/ListView;

    iget-object v1, p0, Lcom/yanhua/femv2/activity/tech/ServiceMemberListActivity;->adapter:Lcom/yanhua/femv2/adapter/ServiceMemberAdapter;

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    .line 139
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/ServiceMemberListActivity;->edit:Lcom/yanhua/femv2/ui/SearchEditText;

    new-instance v1, Lcom/yanhua/femv2/activity/tech/ServiceMemberListActivity$4;

    invoke-direct {v1, p0}, Lcom/yanhua/femv2/activity/tech/ServiceMemberListActivity$4;-><init>(Lcom/yanhua/femv2/activity/tech/ServiceMemberListActivity;)V

    invoke-virtual {v0, v1}, Lcom/yanhua/femv2/ui/SearchEditText;->addTextChangedListener(Landroid/text/TextWatcher;)V

    const v0, 0x7f1000a3

    .line 151
    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/activity/tech/ServiceMemberListActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    const v1, 0x7f090047

    .line 152
    invoke-virtual {p0, v1}, Lcom/yanhua/femv2/activity/tech/ServiceMemberListActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method private reloadData()V
    .locals 1

    .line 77
    iget v0, p0, Lcom/yanhua/femv2/activity/tech/ServiceMemberListActivity;->memberType:I

    if-nez v0, :cond_0

    .line 78
    invoke-direct {p0}, Lcom/yanhua/femv2/activity/tech/ServiceMemberListActivity;->initSalesmenData()V

    goto :goto_0

    .line 80
    :cond_0
    invoke-direct {p0}, Lcom/yanhua/femv2/activity/tech/ServiceMemberListActivity;->initTechnicianData()V

    :goto_0
    return-void
.end method

.method private showData(Ljava/util/List;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/yanhua/femv2/model/tech/UserInfo;",
            ">;)V"
        }
    .end annotation

    .line 121
    invoke-direct {p0, p1}, Lcom/yanhua/femv2/activity/tech/ServiceMemberListActivity;->sortMemberList(Ljava/util/List;)V

    .line 122
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/ServiceMemberListActivity;->adapter:Lcom/yanhua/femv2/adapter/ServiceMemberAdapter;

    invoke-virtual {v0, p1}, Lcom/yanhua/femv2/adapter/ServiceMemberAdapter;->setData(Ljava/util/List;)V

    return-void
.end method

.method private sortMemberList(Ljava/util/List;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/yanhua/femv2/model/tech/UserInfo;",
            ">;)V"
        }
    .end annotation

    if-nez p1, :cond_0

    return-void

    .line 128
    :cond_0
    new-instance v0, Lcom/yanhua/femv2/activity/tech/ServiceMemberListActivity$3;

    invoke-direct {v0, p0}, Lcom/yanhua/femv2/activity/tech/ServiceMemberListActivity$3;-><init>(Lcom/yanhua/femv2/activity/tech/ServiceMemberListActivity;)V

    invoke-static {p1, v0}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    return-void
.end method


# virtual methods
.method protected attachBaseContext(Landroid/content/Context;)V
    .locals 1

    .line 172
    invoke-static {}, Lcom/yanhua/femv2/support/LanguageChange;->getLanguage()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/yanhua/femv2/support/YhContextWrapper;->wrap(Landroid/content/Context;Ljava/lang/String;)Landroid/content/ContextWrapper;

    move-result-object p1

    invoke-super {p0, p1}, Landroid/app/Activity;->attachBaseContext(Landroid/content/Context;)V

    return-void
.end method

.method public onClickBackImg(Landroid/view/View;)V
    .locals 0

    .line 156
    invoke-virtual {p0}, Lcom/yanhua/femv2/activity/tech/ServiceMemberListActivity;->finish()V

    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 2

    .line 61
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    const p1, 0x7f0c004e

    .line 62
    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/activity/tech/ServiceMemberListActivity;->setContentView(I)V

    .line 63
    invoke-static {p0}, Lbutterknife/ButterKnife;->bind(Landroid/app/Activity;)Lbutterknife/Unbinder;

    .line 64
    new-instance p1, Lcom/yanhua/femv2/adapter/ServiceMemberAdapter;

    invoke-direct {p1, p0}, Lcom/yanhua/femv2/adapter/ServiceMemberAdapter;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Lcom/yanhua/femv2/activity/tech/ServiceMemberListActivity;->adapter:Lcom/yanhua/femv2/adapter/ServiceMemberAdapter;

    const/4 p1, 0x0

    .line 66
    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/activity/tech/ServiceMemberListActivity;->setResult(I)V

    .line 68
    :try_start_0
    invoke-virtual {p0}, Lcom/yanhua/femv2/activity/tech/ServiceMemberListActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const-string v1, "member_type"

    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result p1

    iput p1, p0, Lcom/yanhua/femv2/activity/tech/ServiceMemberListActivity;->memberType:I
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 70
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    .line 72
    :goto_0
    invoke-direct {p0}, Lcom/yanhua/femv2/activity/tech/ServiceMemberListActivity;->initView()V

    .line 73
    invoke-direct {p0}, Lcom/yanhua/femv2/activity/tech/ServiceMemberListActivity;->reloadData()V

    return-void
.end method

.method public onItemClick(Landroid/widget/AdapterView;Landroid/view/View;IJ)V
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

    .line 161
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/ServiceMemberListActivity;->adapter:Lcom/yanhua/femv2/adapter/ServiceMemberAdapter;

    invoke-virtual {p1, p3}, Lcom/yanhua/femv2/adapter/ServiceMemberAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/yanhua/femv2/model/tech/UserInfo;

    if-eqz p1, :cond_0

    .line 163
    new-instance p2, Landroid/content/Intent;

    invoke-direct {p2}, Landroid/content/Intent;-><init>()V

    .line 164
    invoke-virtual {p1}, Lcom/yanhua/femv2/model/tech/UserInfo;->getId()I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object p1

    const-string p3, "select_user_id"

    invoke-virtual {p2, p3, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const/4 p1, -0x1

    .line 165
    invoke-virtual {p0, p1, p2}, Lcom/yanhua/femv2/activity/tech/ServiceMemberListActivity;->setResult(ILandroid/content/Intent;)V

    .line 166
    invoke-virtual {p0}, Lcom/yanhua/femv2/activity/tech/ServiceMemberListActivity;->finish()V

    :cond_0
    return-void
.end method
