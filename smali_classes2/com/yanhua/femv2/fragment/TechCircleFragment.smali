.class public Lcom/yanhua/femv2/fragment/TechCircleFragment;
.super Landroid/support/v4/app/Fragment;
.source "TechCircleFragment.java"

# interfaces
.implements Landroid/widget/ExpandableListView$OnChildClickListener;
.implements Landroid/view/View$OnClickListener;


# static fields
.field private static final TAG:Ljava/lang/String;


# instance fields
.field private mFriendCountTv:Landroid/widget/TextView;

.field private mFriendListAdapter:Lcom/yanhua/femv2/adapter/FriendListAdapter;

.field private mFriendListView:Landroid/widget/ExpandableListView;

.field private mGroupChatLL:Landroid/widget/LinearLayout;

.field private mGroupSales:Landroid/widget/LinearLayout;

.field private mGroupTech:Landroid/widget/LinearLayout;

.field private mNetTipTv:Landroid/widget/TextView;

.field private mNewFriendLL:Landroid/widget/LinearLayout;

.field private mSearchEt:Lcom/yanhua/femv2/ui/SearchEditText;

.field private mTechLL:Landroid/widget/LinearLayout;

.field private mTipTv:Landroid/widget/TextView;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 74
    const-class v0, Lcom/yanhua/femv2/fragment/TechCircleFragment;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/yanhua/femv2/fragment/TechCircleFragment;->TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 73
    invoke-direct {p0}, Landroid/support/v4/app/Fragment;-><init>()V

    return-void
.end method

.method static synthetic access$000(Lcom/yanhua/femv2/fragment/TechCircleFragment;Ljava/lang/String;)V
    .locals 0

    .line 73
    invoke-direct {p0, p1}, Lcom/yanhua/femv2/fragment/TechCircleFragment;->filterData(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$100(Lcom/yanhua/femv2/fragment/TechCircleFragment;Ljava/util/List;I)V
    .locals 0

    .line 73
    invoke-direct {p0, p1, p2}, Lcom/yanhua/femv2/fragment/TechCircleFragment;->createServiceGroup(Ljava/util/List;I)V

    return-void
.end method

.method static synthetic access$200(Lcom/yanhua/femv2/fragment/TechCircleFragment;Ljava/lang/String;)V
    .locals 0

    .line 73
    invoke-direct {p0, p1}, Lcom/yanhua/femv2/fragment/TechCircleFragment;->showProcessState(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$300(Lcom/yanhua/femv2/fragment/TechCircleFragment;)Z
    .locals 0

    .line 73
    invoke-direct {p0}, Lcom/yanhua/femv2/fragment/TechCircleFragment;->isStateDlgShowing()Z

    move-result p0

    return p0
.end method

.method static synthetic access$400(Lcom/yanhua/femv2/fragment/TechCircleFragment;)V
    .locals 0

    .line 73
    invoke-direct {p0}, Lcom/yanhua/femv2/fragment/TechCircleFragment;->dismissProcessState()V

    return-void
.end method

.method static synthetic access$500(Lcom/yanhua/femv2/fragment/TechCircleFragment;Ljava/lang/String;)V
    .locals 0

    .line 73
    invoke-direct {p0, p1}, Lcom/yanhua/femv2/fragment/TechCircleFragment;->showPromptErrDlg(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$600(Lcom/yanhua/femv2/fragment/TechCircleFragment;)Lcom/yanhua/femv2/adapter/FriendListAdapter;
    .locals 0

    .line 73
    iget-object p0, p0, Lcom/yanhua/femv2/fragment/TechCircleFragment;->mFriendListAdapter:Lcom/yanhua/femv2/adapter/FriendListAdapter;

    return-object p0
.end method

.method static synthetic access$700(Lcom/yanhua/femv2/fragment/TechCircleFragment;)Landroid/widget/TextView;
    .locals 0

    .line 73
    iget-object p0, p0, Lcom/yanhua/femv2/fragment/TechCircleFragment;->mFriendCountTv:Landroid/widget/TextView;

    return-object p0
.end method

.method static synthetic access$800(Lcom/yanhua/femv2/fragment/TechCircleFragment;)Landroid/widget/TextView;
    .locals 0

    .line 73
    iget-object p0, p0, Lcom/yanhua/femv2/fragment/TechCircleFragment;->mTipTv:Landroid/widget/TextView;

    return-object p0
.end method

.method static synthetic access$900(Lcom/yanhua/femv2/fragment/TechCircleFragment;ILorg/json/JSONArray;)V
    .locals 0

    .line 73
    invoke-direct {p0, p1, p2}, Lcom/yanhua/femv2/fragment/TechCircleFragment;->insertUserInfo(ILorg/json/JSONArray;)V

    return-void
.end method

.method private createServiceGroup(Ljava/util/List;I)V
    .locals 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;I)V"
        }
    .end annotation

    .line 316
    invoke-static {}, Lcom/yanhua/femv2/model/tech/UserLoginManager;->getInstance()Lcom/yanhua/femv2/model/tech/UserLoginManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/yanhua/femv2/model/tech/UserLoginManager;->getLoginInfo()Lcom/yanhua/femv2/model/tech/LoginInfo;

    move-result-object v0

    if-nez v0, :cond_0

    .line 318
    invoke-virtual {p0}, Lcom/yanhua/femv2/fragment/TechCircleFragment;->getContext()Landroid/content/Context;

    move-result-object p1

    const p2, 0x7f10005b

    invoke-virtual {p0, p2}, Lcom/yanhua/femv2/fragment/TechCircleFragment;->getString(I)Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Lcom/yanhua/femv2/utils/ToastUtil;->showTipMessage(Landroid/content/Context;Ljava/lang/String;)V

    return-void

    :cond_0
    if-eqz p1, :cond_4

    .line 321
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v1

    const/4 v2, 0x1

    if-ge v1, v2, :cond_1

    goto :goto_2

    .line 325
    :cond_1
    invoke-static {}, Lcom/yanhua/femv2/model/tech/UserLoginManager;->getInstance()Lcom/yanhua/femv2/model/tech/UserLoginManager;

    move-result-object v1

    invoke-virtual {v1}, Lcom/yanhua/femv2/model/tech/UserLoginManager;->getLoginInfo()Lcom/yanhua/femv2/model/tech/LoginInfo;

    move-result-object v1

    invoke-virtual {v1}, Lcom/yanhua/femv2/model/tech/LoginInfo;->getUserId()I

    move-result v1

    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v7

    .line 326
    invoke-static {}, Lcom/yanhua/femv2/model/tech/UserLoginManager;->getInstance()Lcom/yanhua/femv2/model/tech/UserLoginManager;

    move-result-object v1

    invoke-virtual {v1}, Lcom/yanhua/femv2/model/tech/UserLoginManager;->getLoginInfo()Lcom/yanhua/femv2/model/tech/LoginInfo;

    move-result-object v1

    invoke-virtual {v1}, Lcom/yanhua/femv2/model/tech/LoginInfo;->getNickName()Ljava/lang/String;

    move-result-object v8

    .line 327
    sget-object v1, Ljava/util/Locale;->ENGLISH:Ljava/util/Locale;

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    invoke-static {v7}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v4

    add-int/2addr v4, p2

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    aput-object v4, v2, v3

    const-string v3, "%d"

    invoke-static {v1, v3, v2}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    .line 328
    invoke-virtual {p0}, Lcom/yanhua/femv2/fragment/TechCircleFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v2

    const v3, 0x5f5e100

    if-ne v3, p2, :cond_2

    const p2, 0x7f100435

    goto :goto_0

    :cond_2
    const p2, 0x7f100546

    :goto_0
    invoke-virtual {v2, p2}, Landroid/support/v4/app/FragmentActivity;->getString(I)Ljava/lang/String;

    move-result-object p2

    .line 330
    invoke-virtual {v0}, Lcom/yanhua/femv2/model/tech/LoginInfo;->isUser()Z

    move-result v2

    if-eqz v2, :cond_3

    goto :goto_1

    :cond_3
    invoke-virtual {v0}, Lcom/yanhua/femv2/model/tech/LoginInfo;->getNickName()Ljava/lang/String;

    move-result-object p2

    .line 331
    :goto_1
    invoke-interface {p1, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 332
    new-instance v0, Lcom/yanhua/femv2/fragment/TechCircleFragment$3;

    move-object v3, v0

    move-object v4, p0

    move-object v5, v1

    move-object v6, p2

    invoke-direct/range {v3 .. v8}, Lcom/yanhua/femv2/fragment/TechCircleFragment$3;-><init>(Lcom/yanhua/femv2/fragment/TechCircleFragment;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {v1, p2, p1, v0}, Lcom/yanhua/femv2/rongcloud/module/RongDirectCtrl;->createGroup(Ljava/lang/String;Ljava/lang/String;Ljava/util/List;Lcom/yanhua/femv2/rongcloud/module/RongDirectCtrl$OnResult;)V

    return-void

    .line 322
    :cond_4
    :goto_2
    invoke-virtual {p0}, Lcom/yanhua/femv2/fragment/TechCircleFragment;->getContext()Landroid/content/Context;

    move-result-object p1

    const p2, 0x7f100543

    invoke-virtual {p0, p2}, Lcom/yanhua/femv2/fragment/TechCircleFragment;->getString(I)Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Lcom/yanhua/femv2/utils/ToastUtil;->showTipMessage(Landroid/content/Context;Ljava/lang/String;)V

    return-void
.end method

.method private dismissProcessState()V
    .locals 1

    .line 459
    invoke-virtual {p0}, Lcom/yanhua/femv2/fragment/TechCircleFragment;->getContext()Landroid/content/Context;

    move-result-object v0

    instance-of v0, v0, Lcom/yanhua/femv2/activity/MainActivity;

    if-eqz v0, :cond_0

    .line 460
    invoke-virtual {p0}, Lcom/yanhua/femv2/fragment/TechCircleFragment;->getContext()Landroid/content/Context;

    move-result-object v0

    check-cast v0, Lcom/yanhua/femv2/activity/MainActivity;

    invoke-virtual {v0}, Lcom/yanhua/femv2/activity/MainActivity;->dismissProcessState()V

    :cond_0
    return-void
.end method

.method private filterData(Ljava/lang/String;)V
    .locals 3

    .line 157
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/TechCircleFragment;->mFriendListAdapter:Lcom/yanhua/femv2/adapter/FriendListAdapter;

    invoke-virtual {v0, p1}, Lcom/yanhua/femv2/adapter/FriendListAdapter;->filterData(Ljava/lang/String;)I

    move-result p1

    .line 158
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/TechCircleFragment;->mFriendCountTv:Landroid/widget/TextView;

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    const/4 v2, 0x0

    aput-object p1, v1, v2

    const p1, 0x7f100188

    invoke-virtual {p0, p1, v1}, Lcom/yanhua/femv2/fragment/TechCircleFragment;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method private initView(Landroid/view/View;)V
    .locals 3

    const v0, 0x7f09027c

    .line 107
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p0, Lcom/yanhua/femv2/fragment/TechCircleFragment;->mNewFriendLL:Landroid/widget/LinearLayout;

    const v0, 0x7f09019d

    .line 108
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p0, Lcom/yanhua/femv2/fragment/TechCircleFragment;->mGroupChatLL:Landroid/widget/LinearLayout;

    const v0, 0x7f0901a7

    .line 109
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p0, Lcom/yanhua/femv2/fragment/TechCircleFragment;->mGroupSales:Landroid/widget/LinearLayout;

    const v0, 0x7f0901a8

    .line 110
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p0, Lcom/yanhua/femv2/fragment/TechCircleFragment;->mGroupTech:Landroid/widget/LinearLayout;

    const v0, 0x7f090165

    .line 111
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p0, Lcom/yanhua/femv2/fragment/TechCircleFragment;->mTechLL:Landroid/widget/LinearLayout;

    .line 112
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/TechCircleFragment;->mNewFriendLL:Landroid/widget/LinearLayout;

    invoke-virtual {v0, p0}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 113
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/TechCircleFragment;->mGroupChatLL:Landroid/widget/LinearLayout;

    invoke-virtual {v0, p0}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 114
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/TechCircleFragment;->mGroupSales:Landroid/widget/LinearLayout;

    invoke-virtual {v0, p0}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 115
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/TechCircleFragment;->mGroupTech:Landroid/widget/LinearLayout;

    invoke-virtual {v0, p0}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 116
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/TechCircleFragment;->mTechLL:Landroid/widget/LinearLayout;

    invoke-virtual {v0, p0}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v0, 0x7f090276

    .line 117
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/yanhua/femv2/fragment/TechCircleFragment;->mNetTipTv:Landroid/widget/TextView;

    const v0, 0x7f0904a4

    .line 118
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/yanhua/femv2/fragment/TechCircleFragment;->mTipTv:Landroid/widget/TextView;

    const v0, 0x7f090184

    .line 119
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ExpandableListView;

    iput-object v0, p0, Lcom/yanhua/femv2/fragment/TechCircleFragment;->mFriendListView:Landroid/widget/ExpandableListView;

    const v0, 0x7f090182

    .line 120
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/yanhua/femv2/fragment/TechCircleFragment;->mFriendCountTv:Landroid/widget/TextView;

    const v0, 0x7f090164

    .line 121
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Lcom/yanhua/femv2/ui/SearchEditText;

    iput-object p1, p0, Lcom/yanhua/femv2/fragment/TechCircleFragment;->mSearchEt:Lcom/yanhua/femv2/ui/SearchEditText;

    .line 122
    iget-object p1, p0, Lcom/yanhua/femv2/fragment/TechCircleFragment;->mFriendListView:Landroid/widget/ExpandableListView;

    invoke-virtual {p1, p0}, Landroid/widget/ExpandableListView;->setOnChildClickListener(Landroid/widget/ExpandableListView$OnChildClickListener;)V

    .line 123
    new-instance p1, Lcom/yanhua/femv2/adapter/FriendListAdapter;

    invoke-virtual {p0}, Lcom/yanhua/femv2/fragment/TechCircleFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v0

    new-instance v1, Ljava/util/TreeMap;

    invoke-direct {v1}, Ljava/util/TreeMap;-><init>()V

    new-instance v2, Ljava/util/TreeMap;

    invoke-direct {v2}, Ljava/util/TreeMap;-><init>()V

    invoke-direct {p1, v0, v1, v2}, Lcom/yanhua/femv2/adapter/FriendListAdapter;-><init>(Landroid/content/Context;Ljava/util/Map;Ljava/util/Map;)V

    iput-object p1, p0, Lcom/yanhua/femv2/fragment/TechCircleFragment;->mFriendListAdapter:Lcom/yanhua/femv2/adapter/FriendListAdapter;

    .line 125
    iget-object p1, p0, Lcom/yanhua/femv2/fragment/TechCircleFragment;->mFriendListAdapter:Lcom/yanhua/femv2/adapter/FriendListAdapter;

    iget-object v0, p0, Lcom/yanhua/femv2/fragment/TechCircleFragment;->mFriendListView:Landroid/widget/ExpandableListView;

    invoke-virtual {p1, v0}, Lcom/yanhua/femv2/adapter/FriendListAdapter;->setListView(Landroid/widget/ExpandableListView;)V

    .line 126
    iget-object p1, p0, Lcom/yanhua/femv2/fragment/TechCircleFragment;->mFriendListView:Landroid/widget/ExpandableListView;

    iget-object v0, p0, Lcom/yanhua/femv2/fragment/TechCircleFragment;->mFriendListAdapter:Lcom/yanhua/femv2/adapter/FriendListAdapter;

    invoke-virtual {p1, v0}, Landroid/widget/ExpandableListView;->setAdapter(Landroid/widget/ExpandableListAdapter;)V

    .line 128
    iget-object p1, p0, Lcom/yanhua/femv2/fragment/TechCircleFragment;->mSearchEt:Lcom/yanhua/femv2/ui/SearchEditText;

    new-instance v0, Lcom/yanhua/femv2/fragment/TechCircleFragment$1;

    invoke-direct {v0, p0}, Lcom/yanhua/femv2/fragment/TechCircleFragment$1;-><init>(Lcom/yanhua/femv2/fragment/TechCircleFragment;)V

    invoke-virtual {p1, v0}, Lcom/yanhua/femv2/ui/SearchEditText;->addTextChangedListener(Landroid/text/TextWatcher;)V

    .line 145
    iget-object p1, p0, Lcom/yanhua/femv2/fragment/TechCircleFragment;->mGroupChatLL:Landroid/widget/LinearLayout;

    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 146
    iget-object p1, p0, Lcom/yanhua/femv2/fragment/TechCircleFragment;->mNetTipTv:Landroid/widget/TextView;

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setVisibility(I)V

    .line 147
    invoke-direct {p0}, Lcom/yanhua/femv2/fragment/TechCircleFragment;->setGroupVisibility()V

    .line 148
    invoke-direct {p0}, Lcom/yanhua/femv2/fragment/TechCircleFragment;->loadData()V

    return-void
.end method

.method private insertUserInfo(ILorg/json/JSONArray;)V
    .locals 8

    const-string v0, "userId"

    if-eqz p2, :cond_1

    .line 416
    invoke-virtual {p2}, Lorg/json/JSONArray;->length()I

    move-result v1

    if-lez v1, :cond_1

    .line 417
    new-instance v1, Landroid/util/SparseIntArray;

    invoke-direct {v1}, Landroid/util/SparseIntArray;-><init>()V

    const/4 v2, 0x0

    .line 418
    :goto_0
    invoke-virtual {p2}, Lorg/json/JSONArray;->length()I

    move-result v3

    if-ge v2, v3, :cond_0

    .line 420
    :try_start_0
    invoke-virtual {p2, v2}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v3

    .line 421
    invoke-static {}, Lcom/yanhua/femv2/sqlite/SqliteHelper;->getInstance()Lcom/yanhua/femv2/sqlite/SqliteHelper;

    move-result-object v4

    .line 422
    invoke-static {v3, v0}, Lcom/yanhua/femv2/utils/JsonUtil;->getInt(Lorg/json/JSONObject;Ljava/lang/String;)I

    move-result v5

    const-string v6, "nickName"

    .line 423
    invoke-static {v3, v6}, Lcom/yanhua/femv2/utils/JsonUtil;->getString(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    const-string v7, "icon"

    .line 424
    invoke-static {v3, v7}, Lcom/yanhua/femv2/utils/JsonUtil;->getString(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    .line 421
    invoke-virtual {v4, v5, v6, v7}, Lcom/yanhua/femv2/sqlite/SqliteHelper;->insertUserInfo(ILjava/lang/String;Ljava/lang/String;)J

    .line 425
    invoke-static {v3, v0}, Lcom/yanhua/femv2/utils/JsonUtil;->getInt(Lorg/json/JSONObject;Ljava/lang/String;)I

    move-result v4

    const-string v5, "relation"

    .line 426
    invoke-static {v3, v5}, Lcom/yanhua/femv2/utils/JsonUtil;->getInt(Lorg/json/JSONObject;Ljava/lang/String;)I

    move-result v3

    .line 425
    invoke-virtual {v1, v4, v3}, Landroid/util/SparseIntArray;->put(II)V
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception v3

    .line 428
    invoke-virtual {v3}, Lorg/json/JSONException;->printStackTrace()V

    :goto_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 432
    :cond_0
    invoke-virtual {v1}, Landroid/util/SparseIntArray;->size()I

    move-result p2

    if-lez p2, :cond_1

    .line 433
    invoke-static {}, Lcom/yanhua/femv2/sqlite/SqliteHelper;->getInstance()Lcom/yanhua/femv2/sqlite/SqliteHelper;

    move-result-object p2

    invoke-virtual {p2, p1, v1}, Lcom/yanhua/femv2/sqlite/SqliteHelper;->resetRelation(ILandroid/util/SparseIntArray;)J

    :cond_1
    return-void
.end method

.method private isStateDlgShowing()Z
    .locals 1

    .line 453
    invoke-virtual {p0}, Lcom/yanhua/femv2/fragment/TechCircleFragment;->getContext()Landroid/content/Context;

    move-result-object v0

    instance-of v0, v0, Lcom/yanhua/femv2/activity/MainActivity;

    if-eqz v0, :cond_0

    .line 454
    invoke-virtual {p0}, Lcom/yanhua/femv2/fragment/TechCircleFragment;->getContext()Landroid/content/Context;

    move-result-object v0

    check-cast v0, Lcom/yanhua/femv2/activity/MainActivity;

    invoke-virtual {v0}, Lcom/yanhua/femv2/activity/MainActivity;->isStateDlgShowing()Z

    move-result v0

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method private loadData()V
    .locals 4

    .line 370
    invoke-static {}, Lcom/yanhua/femv2/model/tech/UserLoginManager;->getInstance()Lcom/yanhua/femv2/model/tech/UserLoginManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/yanhua/femv2/model/tech/UserLoginManager;->isLogin()Z

    move-result v0

    if-nez v0, :cond_0

    .line 371
    invoke-direct {p0}, Lcom/yanhua/femv2/fragment/TechCircleFragment;->dismissProcessState()V

    return-void

    .line 374
    :cond_0
    invoke-static {}, Lcom/yanhua/femv2/model/tech/UserLoginManager;->getInstance()Lcom/yanhua/femv2/model/tech/UserLoginManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/yanhua/femv2/model/tech/UserLoginManager;->getLoginInfo()Lcom/yanhua/femv2/model/tech/LoginInfo;

    move-result-object v0

    .line 375
    invoke-virtual {v0}, Lcom/yanhua/femv2/model/tech/LoginInfo;->getUserId()I

    move-result v1

    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    .line 377
    invoke-virtual {v0}, Lcom/yanhua/femv2/model/tech/LoginInfo;->getUserId()I

    move-result v2

    new-instance v3, Lcom/yanhua/femv2/fragment/TechCircleFragment$4;

    invoke-direct {v3, p0}, Lcom/yanhua/femv2/fragment/TechCircleFragment$4;-><init>(Lcom/yanhua/femv2/fragment/TechCircleFragment;)V

    invoke-static {v2, v3}, Lcom/yanhua/femv2/model/tech/UserInfoManager;->getFriends(ILcom/yanhua/femv2/model/tech/UserInfoManager$Callback;)V

    .line 392
    invoke-static {}, Lcom/yanhua/rong_yun_server/RongYunServer;->getInstance()Lcom/yanhua/rong_yun_server/RongYunServer;

    move-result-object v2

    new-instance v3, Lcom/yanhua/femv2/fragment/TechCircleFragment$5;

    invoke-direct {v3, p0, v0}, Lcom/yanhua/femv2/fragment/TechCircleFragment$5;-><init>(Lcom/yanhua/femv2/fragment/TechCircleFragment;Lcom/yanhua/femv2/model/tech/LoginInfo;)V

    invoke-virtual {v2, v1, v3}, Lcom/yanhua/rong_yun_server/RongYunServer;->getFriendCheckList(Ljava/lang/String;Lcom/yanhua/rong_yun_server/IRSHttpReqCallback;)V

    return-void
.end method

.method private declared-synchronized netWorkStatus(Z)V
    .locals 3

    monitor-enter p0

    if-eqz p1, :cond_0

    .line 219
    :try_start_0
    iget-object p1, p0, Lcom/yanhua/femv2/fragment/TechCircleFragment;->mNetTipTv:Landroid/widget/TextView;

    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setVisibility(I)V

    const/4 p1, 0x1

    .line 220
    invoke-direct {p0, p1}, Lcom/yanhua/femv2/fragment/TechCircleFragment;->setViewIsEnable(Z)V

    goto :goto_0

    .line 222
    :cond_0
    invoke-virtual {p0}, Lcom/yanhua/femv2/fragment/TechCircleFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object p1

    invoke-virtual {p1}, Landroid/support/v4/app/FragmentActivity;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const v0, 0x7f0e0063

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    const/16 v0, 0x28

    const/4 v1, 0x0

    .line 223
    invoke-virtual {p1, v1, v1, v0, v0}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    .line 224
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/TechCircleFragment;->mNetTipTv:Landroid/widget/TextView;

    const/16 v2, 0x10

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setCompoundDrawablePadding(I)V

    .line 225
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/TechCircleFragment;->mNetTipTv:Landroid/widget/TextView;

    const/4 v2, 0x0

    invoke-virtual {v0, p1, v2, v2, v2}, Landroid/widget/TextView;->setCompoundDrawables(Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V

    .line 226
    iget-object p1, p0, Lcom/yanhua/femv2/fragment/TechCircleFragment;->mNetTipTv:Landroid/widget/TextView;

    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 227
    invoke-direct {p0, v1}, Lcom/yanhua/femv2/fragment/TechCircleFragment;->setViewIsEnable(Z)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 229
    :goto_0
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method private setGroupVisibility()V
    .locals 5

    .line 183
    invoke-static {}, Lcom/yanhua/femv2/model/tech/UserLoginManager;->getInstance()Lcom/yanhua/femv2/model/tech/UserLoginManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/yanhua/femv2/model/tech/UserLoginManager;->getLoginInfo()Lcom/yanhua/femv2/model/tech/LoginInfo;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    .line 186
    :cond_0
    invoke-static {}, Lcom/yanhua/femv2/model/tech/UserLoginManager;->getInstance()Lcom/yanhua/femv2/model/tech/UserLoginManager;

    move-result-object v1

    invoke-virtual {v1}, Lcom/yanhua/femv2/model/tech/UserLoginManager;->isLogin()Z

    move-result v1

    const/4 v2, 0x0

    const/16 v3, 0x8

    if-eqz v1, :cond_3

    .line 187
    iget-object v1, p0, Lcom/yanhua/femv2/fragment/TechCircleFragment;->mGroupSales:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Lcom/yanhua/femv2/model/tech/LoginInfo;->isUser()Z

    move-result v4

    if-eqz v4, :cond_1

    const/4 v4, 0x0

    goto :goto_0

    :cond_1
    const/16 v4, 0x8

    :goto_0
    invoke-virtual {v1, v4}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 188
    iget-object v1, p0, Lcom/yanhua/femv2/fragment/TechCircleFragment;->mGroupTech:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Lcom/yanhua/femv2/model/tech/LoginInfo;->isUser()Z

    move-result v4

    if-eqz v4, :cond_2

    const/4 v4, 0x0

    goto :goto_1

    :cond_2
    const/16 v4, 0x8

    :goto_1
    invoke-virtual {v1, v4}, Landroid/widget/LinearLayout;->setVisibility(I)V

    goto :goto_2

    .line 190
    :cond_3
    iget-object v1, p0, Lcom/yanhua/femv2/fragment/TechCircleFragment;->mGroupSales:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 191
    iget-object v1, p0, Lcom/yanhua/femv2/fragment/TechCircleFragment;->mGroupTech:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 194
    :goto_2
    iget-object v1, p0, Lcom/yanhua/femv2/fragment/TechCircleFragment;->mGroupChatLL:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Lcom/yanhua/femv2/model/tech/LoginInfo;->isUser()Z

    move-result v0

    if-eqz v0, :cond_4

    const/16 v2, 0x8

    :cond_4
    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setVisibility(I)V

    return-void
.end method

.method private setViewIsEnable(Z)V
    .locals 1

    .line 237
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/TechCircleFragment;->mNewFriendLL:Landroid/widget/LinearLayout;

    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->setEnabled(Z)V

    .line 238
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/TechCircleFragment;->mGroupChatLL:Landroid/widget/LinearLayout;

    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->setEnabled(Z)V

    .line 239
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/TechCircleFragment;->mTechLL:Landroid/widget/LinearLayout;

    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->setEnabled(Z)V

    return-void
.end method

.method private showProcessState(Ljava/lang/String;)V
    .locals 1

    .line 448
    invoke-virtual {p0}, Lcom/yanhua/femv2/fragment/TechCircleFragment;->getContext()Landroid/content/Context;

    move-result-object v0

    instance-of v0, v0, Lcom/yanhua/femv2/activity/MainActivity;

    if-eqz v0, :cond_0

    .line 449
    invoke-virtual {p0}, Lcom/yanhua/femv2/fragment/TechCircleFragment;->getContext()Landroid/content/Context;

    move-result-object v0

    check-cast v0, Lcom/yanhua/femv2/activity/MainActivity;

    invoke-virtual {v0, p1}, Lcom/yanhua/femv2/activity/MainActivity;->showProcessState(Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method private showPromptErrDlg(Ljava/lang/String;)V
    .locals 2

    .line 439
    invoke-virtual {p0}, Lcom/yanhua/femv2/fragment/TechCircleFragment;->getContext()Landroid/content/Context;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    .line 442
    :cond_0
    new-instance v1, Lcom/yanhua/femv2/ui/dlg/PromptDlg;

    invoke-direct {v1, v0}, Lcom/yanhua/femv2/ui/dlg/PromptDlg;-><init>(Landroid/content/Context;)V

    .line 443
    invoke-virtual {v1, p1}, Lcom/yanhua/femv2/ui/dlg/PromptDlg;->setMessage(Ljava/lang/String;)Lcom/yanhua/femv2/ui/dlg/PromptDlg;

    .line 444
    invoke-virtual {v1}, Lcom/yanhua/femv2/ui/dlg/PromptDlg;->show()V

    return-void
.end method


# virtual methods
.method public onChildClick(Landroid/widget/ExpandableListView;Landroid/view/View;IIJ)Z
    .locals 0

    .line 466
    iget-object p1, p0, Lcom/yanhua/femv2/fragment/TechCircleFragment;->mFriendListAdapter:Lcom/yanhua/femv2/adapter/FriendListAdapter;

    invoke-virtual {p1, p3, p4}, Lcom/yanhua/femv2/adapter/FriendListAdapter;->getChild(II)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/yanhua/femv2/model/tech/UserInfo;

    .line 467
    new-instance p2, Landroid/content/Intent;

    invoke-virtual {p0}, Lcom/yanhua/femv2/fragment/TechCircleFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object p3

    const-class p4, Lcom/yanhua/femv2/activity/tech/FriendInfoActivity;

    invoke-direct {p2, p3, p4}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 468
    invoke-virtual {p1}, Lcom/yanhua/femv2/model/tech/UserInfo;->getUserId()I

    move-result p1

    const-string p3, "user_id_key"

    invoke-virtual {p2, p3, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 469
    invoke-virtual {p0, p2}, Lcom/yanhua/femv2/fragment/TechCircleFragment;->startActivity(Landroid/content/Intent;)V

    const/4 p1, 0x1

    return p1
.end method

.method public onClick(Landroid/view/View;)V
    .locals 5

    .line 246
    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result v0

    const/4 v1, 0x1

    sparse-switch v0, :sswitch_data_0

    goto :goto_3

    .line 248
    :sswitch_0
    iget-object p1, p0, Lcom/yanhua/femv2/fragment/TechCircleFragment;->mTipTv:Landroid/widget/TextView;

    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setVisibility(I)V

    .line 249
    new-instance p1, Landroid/content/Intent;

    invoke-virtual {p0}, Lcom/yanhua/femv2/fragment/TechCircleFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v0

    const-class v1, Lcom/yanhua/femv2/activity/tech/NewFriendActivity;

    invoke-direct {p1, v0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 250
    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/fragment/TechCircleFragment;->startActivity(Landroid/content/Intent;)V

    goto :goto_3

    :sswitch_1
    const v0, 0x7f0901a7

    .line 263
    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result p1

    if-ne v0, p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    if-eqz p1, :cond_1

    const v0, 0x5f5e100

    goto :goto_1

    :cond_1
    const v0, 0xbebc200

    :goto_1
    if-eqz p1, :cond_2

    const/4 v2, 0x2

    goto :goto_2

    :cond_2
    const/4 v2, 0x3

    :goto_2
    const/4 v3, 0x7

    .line 266
    new-instance v4, Lcom/yanhua/femv2/fragment/TechCircleFragment$2;

    invoke-direct {v4, p0, v0, p1}, Lcom/yanhua/femv2/fragment/TechCircleFragment$2;-><init>(Lcom/yanhua/femv2/fragment/TechCircleFragment;IZ)V

    invoke-static {v2, v1, v1, v3, v4}, Lcom/yanhua/femv2/model/tech/UserInfoManager;->getManagerList(IZZILcom/yanhua/femv2/model/tech/UserInfoManager$Callback;)V

    goto :goto_3

    .line 258
    :sswitch_2
    new-instance p1, Landroid/content/Intent;

    invoke-virtual {p0}, Lcom/yanhua/femv2/fragment/TechCircleFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v0

    const-class v1, Lcom/yanhua/femv2/activity/tech/GroupListActivity;

    invoke-direct {p1, v0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 259
    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/fragment/TechCircleFragment;->startActivity(Landroid/content/Intent;)V

    goto :goto_3

    .line 253
    :sswitch_3
    new-instance p1, Landroid/content/Intent;

    invoke-virtual {p0}, Lcom/yanhua/femv2/fragment/TechCircleFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v0

    const-class v2, Lcom/yanhua/femv2/activity/tech/SearchUserActivity;

    invoke-direct {p1, v0, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v0, "next_step_key"

    .line 254
    invoke-virtual {p1, v0, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 255
    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/fragment/TechCircleFragment;->startActivity(Landroid/content/Intent;)V

    :goto_3
    return-void

    :sswitch_data_0
    .sparse-switch
        0x7f090165 -> :sswitch_3
        0x7f09019d -> :sswitch_2
        0x7f0901a7 -> :sswitch_1
        0x7f0901a8 -> :sswitch_1
        0x7f09027c -> :sswitch_0
    .end sparse-switch
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .locals 0

    .line 88
    invoke-super {p0, p1}, Landroid/support/v4/app/Fragment;->onCreate(Landroid/os/Bundle;)V

    .line 89
    invoke-static {}, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;

    move-result-object p1

    invoke-virtual {p1, p0}, Lorg/greenrobot/eventbus/EventBus;->register(Ljava/lang/Object;)V

    return-void
.end method

.method public onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
    .locals 1

    const p3, 0x7f0c0178

    const/4 v0, 0x0

    .line 101
    invoke-virtual {p1, p3, p2, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    .line 102
    invoke-direct {p0, p1}, Lcom/yanhua/femv2/fragment/TechCircleFragment;->initView(Landroid/view/View;)V

    return-object p1
.end method

.method public onDestroy()V
    .locals 1

    .line 94
    invoke-super {p0}, Landroid/support/v4/app/Fragment;->onDestroy()V

    .line 95
    invoke-static {}, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;

    move-result-object v0

    invoke-virtual {v0, p0}, Lorg/greenrobot/eventbus/EventBus;->unregister(Ljava/lang/Object;)V

    return-void
.end method

.method public onHiddenChanged(Z)V
    .locals 1

    .line 163
    invoke-super {p0, p1}, Landroid/support/v4/app/Fragment;->onHiddenChanged(Z)V

    .line 165
    invoke-static {}, Lcom/yanhua/femv2/model/tech/UserLoginManager;->getInstance()Lcom/yanhua/femv2/model/tech/UserLoginManager;

    move-result-object p1

    invoke-virtual {p1}, Lcom/yanhua/femv2/model/tech/UserLoginManager;->isLogin()Z

    move-result p1

    if-nez p1, :cond_1

    .line 166
    sget-object p1, Lio/rong/imlib/RongIMClient$ConnectionStatusListener$ConnectionStatus;->CONNECTING:Lio/rong/imlib/RongIMClient$ConnectionStatusListener$ConnectionStatus;

    .line 167
    invoke-static {}, Lio/rong/imlib/RongIMClient;->getInstance()Lio/rong/imlib/RongIMClient;

    move-result-object v0

    invoke-virtual {v0}, Lio/rong/imlib/RongIMClient;->getCurrentConnectionStatus()Lio/rong/imlib/RongIMClient$ConnectionStatusListener$ConnectionStatus;

    move-result-object v0

    if-ne p1, v0, :cond_0

    const p1, 0x7f100227

    .line 169
    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/fragment/TechCircleFragment;->getString(I)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/yanhua/femv2/fragment/TechCircleFragment;->showProcessState(Ljava/lang/String;)V

    goto :goto_0

    .line 171
    :cond_0
    invoke-virtual {p0}, Lcom/yanhua/femv2/fragment/TechCircleFragment;->getContext()Landroid/content/Context;

    move-result-object p1

    const-class v0, Lcom/yanhua/femv2/activity/tech/LoginActivity;

    invoke-static {p1, v0}, Lcom/yanhua/femv2/utils/UIHelper;->showActivity(Landroid/content/Context;Ljava/lang/Class;)V

    .line 172
    invoke-virtual {p0}, Lcom/yanhua/femv2/fragment/TechCircleFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object p1

    check-cast p1, Lcom/yanhua/femv2/activity/MainActivity;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Lcom/yanhua/femv2/activity/MainActivity;->switchFragment(I)V

    goto :goto_0

    .line 175
    :cond_1
    invoke-direct {p0}, Lcom/yanhua/femv2/fragment/TechCircleFragment;->dismissProcessState()V

    .line 176
    invoke-direct {p0}, Lcom/yanhua/femv2/fragment/TechCircleFragment;->setGroupVisibility()V

    .line 177
    invoke-virtual {p0}, Lcom/yanhua/femv2/fragment/TechCircleFragment;->isHidden()Z

    move-result p1

    if-nez p1, :cond_2

    .line 178
    invoke-direct {p0}, Lcom/yanhua/femv2/fragment/TechCircleFragment;->loadData()V

    :cond_2
    :goto_0
    return-void
.end method

.method public onMainThread(Lcom/yanhua/femv2/model/tech/DelFriendEvent;)V
    .locals 0
    .annotation runtime Lorg/greenrobot/eventbus/Subscribe;
        threadMode = .enum Lorg/greenrobot/eventbus/ThreadMode;->MAIN:Lorg/greenrobot/eventbus/ThreadMode;
    .end annotation

    .line 475
    invoke-direct {p0}, Lcom/yanhua/femv2/fragment/TechCircleFragment;->loadData()V

    return-void
.end method
