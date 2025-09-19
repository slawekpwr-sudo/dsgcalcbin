.class public Lcom/yanhua/femv2/activity/tech/FriendInfoActivity;
.super Landroid/app/Activity;
.source "FriendInfoActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# static fields
.field public static final REQ_DETAIL_ACTIVITY:I = 0x64


# instance fields
.field private mAdapter:Lcom/yanhua/femv2/adapter/BrandListAdapter;

.field mBackTv:Landroid/widget/TextView;

.field mBrandGv:Landroid/widget/GridView;

.field private mContext:Landroid/content/Context;

.field mDescTv:Landroid/widget/TextView;

.field mIconImg:Lcom/yanhua/femv2/ui/CircleImageView;

.field mMoreTv:Landroid/widget/TextView;

.field mNickTv:Landroid/widget/TextView;

.field mPopularityTv:Landroid/widget/TextView;

.field private mProgressDialog:Lcom/yanhua/femv2/ui/CustomProgressDialog;

.field mRemoteSwt:Landroid/widget/Switch;

.field mResolvedTv:Landroid/widget/TextView;

.field mSendBtn:Landroid/widget/Button;

.field mServerGv:Lcom/yanhua/femv2/ui/CustomeGridView;

.field mServerTimeTv:Landroid/widget/TextView;

.field private techInfo:Lcom/yanhua/femv2/model/tech/TechInfo;

.field private uid:I


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 57
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    return-void
.end method

.method static synthetic access$000(Lcom/yanhua/femv2/activity/tech/FriendInfoActivity;)V
    .locals 0

    .line 57
    invoke-direct {p0}, Lcom/yanhua/femv2/activity/tech/FriendInfoActivity;->closeProgressDialog()V

    return-void
.end method

.method static synthetic access$100(Lcom/yanhua/femv2/activity/tech/FriendInfoActivity;)Lcom/yanhua/femv2/model/tech/TechInfo;
    .locals 0

    .line 57
    iget-object p0, p0, Lcom/yanhua/femv2/activity/tech/FriendInfoActivity;->techInfo:Lcom/yanhua/femv2/model/tech/TechInfo;

    return-object p0
.end method

.method static synthetic access$102(Lcom/yanhua/femv2/activity/tech/FriendInfoActivity;Lcom/yanhua/femv2/model/tech/TechInfo;)Lcom/yanhua/femv2/model/tech/TechInfo;
    .locals 0

    .line 57
    iput-object p1, p0, Lcom/yanhua/femv2/activity/tech/FriendInfoActivity;->techInfo:Lcom/yanhua/femv2/model/tech/TechInfo;

    return-object p1
.end method

.method static synthetic access$200(Lcom/yanhua/femv2/activity/tech/FriendInfoActivity;)I
    .locals 0

    .line 57
    iget p0, p0, Lcom/yanhua/femv2/activity/tech/FriendInfoActivity;->uid:I

    return p0
.end method

.method static synthetic access$300(Lcom/yanhua/femv2/activity/tech/FriendInfoActivity;Lcom/yanhua/femv2/model/tech/TechInfo;)V
    .locals 0

    .line 57
    invoke-direct {p0, p1}, Lcom/yanhua/femv2/activity/tech/FriendInfoActivity;->updateUI(Lcom/yanhua/femv2/model/tech/TechInfo;)V

    return-void
.end method

.method static synthetic access$400(Lcom/yanhua/femv2/activity/tech/FriendInfoActivity;)Landroid/content/Context;
    .locals 0

    .line 57
    iget-object p0, p0, Lcom/yanhua/femv2/activity/tech/FriendInfoActivity;->mContext:Landroid/content/Context;

    return-object p0
.end method

.method private closeProgressDialog()V
    .locals 1

    .line 350
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/FriendInfoActivity;->mProgressDialog:Lcom/yanhua/femv2/ui/CustomProgressDialog;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/yanhua/femv2/ui/CustomProgressDialog;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 351
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/FriendInfoActivity;->mProgressDialog:Lcom/yanhua/femv2/ui/CustomProgressDialog;

    invoke-virtual {v0}, Lcom/yanhua/femv2/ui/CustomProgressDialog;->dismiss()V

    :cond_0
    return-void
.end method

.method private initView()V
    .locals 2

    .line 228
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/FriendInfoActivity;->mBackTv:Landroid/widget/TextView;

    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 229
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/FriendInfoActivity;->mMoreTv:Landroid/widget/TextView;

    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 230
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/FriendInfoActivity;->mSendBtn:Landroid/widget/Button;

    invoke-virtual {v0, p0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 231
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/FriendInfoActivity;->mRemoteSwt:Landroid/widget/Switch;

    invoke-virtual {v0, p0}, Landroid/widget/Switch;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 232
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/FriendInfoActivity;->mBrandGv:Landroid/widget/GridView;

    new-instance v1, Lcom/yanhua/femv2/activity/tech/FriendInfoActivity$2;

    invoke-direct {v1, p0}, Lcom/yanhua/femv2/activity/tech/FriendInfoActivity$2;-><init>(Lcom/yanhua/femv2/activity/tech/FriendInfoActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/GridView;->setOnScrollListener(Landroid/widget/AbsListView$OnScrollListener;)V

    return-void
.end method

.method private jsonArray2intArray(Lorg/json/JSONArray;)[I
    .locals 4

    .line 173
    invoke-virtual {p1}, Lorg/json/JSONArray;->length()I

    move-result v0

    new-array v0, v0, [I

    const/4 v1, 0x0

    .line 174
    :goto_0
    invoke-virtual {p1}, Lorg/json/JSONArray;->length()I

    move-result v2

    if-ge v1, v2, :cond_0

    .line 176
    :try_start_0
    invoke-virtual {p1, v1}, Lorg/json/JSONArray;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/json/JSONObject;

    const-string v3, "id_b"

    invoke-static {v2, v3}, Lcom/yanhua/femv2/utils/JsonUtil;->getInt(Lorg/json/JSONObject;Ljava/lang/String;)I

    move-result v2

    aput v2, v0, v1
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception v2

    .line 178
    invoke-virtual {v2}, Lorg/json/JSONException;->printStackTrace()V

    :goto_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    return-object v0
.end method

.method private loadDataFromServer(Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

    .line 185
    invoke-static {}, Lcom/yanhua/rong_yun_server/RongYunServer;->getInstance()Lcom/yanhua/rong_yun_server/RongYunServer;

    move-result-object v0

    new-instance v1, Lcom/yanhua/femv2/activity/tech/FriendInfoActivity$1;

    invoke-direct {v1, p0, p1}, Lcom/yanhua/femv2/activity/tech/FriendInfoActivity$1;-><init>(Lcom/yanhua/femv2/activity/tech/FriendInfoActivity;Ljava/lang/String;)V

    invoke-virtual {v0, p1, p2, v1}, Lcom/yanhua/rong_yun_server/RongYunServer;->searchUserDetailInfo(Ljava/lang/String;Ljava/lang/String;Lcom/yanhua/rong_yun_server/IRSHttpReqCallback;)V

    return-void
.end method

.method private loadUserInfo()V
    .locals 14

    .line 112
    invoke-static {}, Lcom/yanhua/femv2/model/tech/UserLoginManager;->getInstance()Lcom/yanhua/femv2/model/tech/UserLoginManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/yanhua/femv2/model/tech/UserLoginManager;->getLoginInfo()Lcom/yanhua/femv2/model/tech/LoginInfo;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    .line 115
    :cond_0
    invoke-static {}, Lcom/yanhua/femv2/sqlite/SqliteHelper;->getInstance()Lcom/yanhua/femv2/sqlite/SqliteHelper;

    move-result-object v1

    invoke-virtual {v0}, Lcom/yanhua/femv2/model/tech/LoginInfo;->getUserId()I

    move-result v2

    invoke-virtual {v1, v2}, Lcom/yanhua/femv2/sqlite/SqliteHelper;->getUserInfo(I)Lorg/json/JSONObject;

    move-result-object v1

    .line 116
    invoke-virtual {v0}, Lcom/yanhua/femv2/model/tech/LoginInfo;->getUserId()I

    move-result v2

    invoke-static {v2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    .line 117
    iget v3, p0, Lcom/yanhua/femv2/activity/tech/FriendInfoActivity;->uid:I

    invoke-static {v3}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v3

    if-eqz v1, :cond_7

    .line 119
    new-instance v4, Lcom/yanhua/femv2/model/tech/TechInfo;

    const-string v5, "id"

    invoke-static {v1, v5}, Lcom/yanhua/femv2/utils/JsonUtil;->getInt(Lorg/json/JSONObject;Ljava/lang/String;)I

    move-result v6

    const-string v7, "nick_name"

    .line 120
    invoke-static {v1, v7}, Lcom/yanhua/femv2/utils/JsonUtil;->getString(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    const-string v8, "avatar"

    .line 121
    invoke-static {v1, v8}, Lcom/yanhua/femv2/utils/JsonUtil;->getString(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v4, v6, v7, v1}, Lcom/yanhua/femv2/model/tech/TechInfo;-><init>(ILjava/lang/String;Ljava/lang/String;)V

    iput-object v4, p0, Lcom/yanhua/femv2/activity/tech/FriendInfoActivity;->techInfo:Lcom/yanhua/femv2/model/tech/TechInfo;

    .line 122
    invoke-static {}, Lcom/yanhua/femv2/sqlite/SqliteHelper;->getInstance()Lcom/yanhua/femv2/sqlite/SqliteHelper;

    move-result-object v1

    iget-object v4, p0, Lcom/yanhua/femv2/activity/tech/FriendInfoActivity;->techInfo:Lcom/yanhua/femv2/model/tech/TechInfo;

    invoke-virtual {v4}, Lcom/yanhua/femv2/model/tech/TechInfo;->getUserId()I

    move-result v4

    invoke-virtual {v1, v4}, Lcom/yanhua/femv2/sqlite/SqliteHelper;->getUserAdeptsList(I)Lorg/json/JSONArray;

    move-result-object v1

    const-string v4, "name"

    const/4 v6, 0x0

    if-eqz v1, :cond_2

    .line 124
    invoke-static {}, Lcom/yanhua/femv2/sqlite/SqliteHelper;->getInstance()Lcom/yanhua/femv2/sqlite/SqliteHelper;

    move-result-object v7

    invoke-direct {p0, v1}, Lcom/yanhua/femv2/activity/tech/FriendInfoActivity;->jsonArray2intArray(Lorg/json/JSONArray;)[I

    move-result-object v1

    invoke-virtual {v7, v1}, Lcom/yanhua/femv2/sqlite/SqliteHelper;->getAdeptsList([I)Lorg/json/JSONArray;

    move-result-object v1

    .line 125
    new-instance v7, Ljava/util/ArrayList;

    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    move-result v8

    invoke-direct {v7, v8}, Ljava/util/ArrayList;-><init>(I)V

    const/4 v8, 0x0

    .line 126
    :goto_0
    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    move-result v9

    if-ge v8, v9, :cond_1

    .line 128
    :try_start_0
    invoke-virtual {v1, v8}, Lorg/json/JSONArray;->get(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lorg/json/JSONObject;

    .line 129
    new-instance v10, Lcom/yanhua/femv2/model/tech/TechInfo$Brand;

    invoke-static {v9, v5}, Lcom/yanhua/femv2/utils/JsonUtil;->getInt(Lorg/json/JSONObject;Ljava/lang/String;)I

    move-result v11

    .line 130
    invoke-static {v9, v4}, Lcom/yanhua/femv2/utils/JsonUtil;->getString(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    const-string v13, "logo"

    .line 131
    invoke-static {v9, v13}, Lcom/yanhua/femv2/utils/JsonUtil;->getString(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-direct {v10, v11, v12, v9}, Lcom/yanhua/femv2/model/tech/TechInfo$Brand;-><init>(ILjava/lang/String;Ljava/lang/String;)V

    .line 129
    invoke-interface {v7, v10}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception v9

    .line 133
    invoke-virtual {v9}, Lorg/json/JSONException;->printStackTrace()V

    :goto_1
    add-int/lit8 v8, v8, 0x1

    goto :goto_0

    .line 136
    :cond_1
    iget-object v1, p0, Lcom/yanhua/femv2/activity/tech/FriendInfoActivity;->techInfo:Lcom/yanhua/femv2/model/tech/TechInfo;

    invoke-virtual {v1, v7}, Lcom/yanhua/femv2/model/tech/TechInfo;->setBrands(Ljava/util/List;)V

    .line 139
    :cond_2
    invoke-static {}, Lcom/yanhua/femv2/sqlite/SqliteHelper;->getInstance()Lcom/yanhua/femv2/sqlite/SqliteHelper;

    move-result-object v1

    iget-object v7, p0, Lcom/yanhua/femv2/activity/tech/FriendInfoActivity;->techInfo:Lcom/yanhua/femv2/model/tech/TechInfo;

    invoke-virtual {v7}, Lcom/yanhua/femv2/model/tech/TechInfo;->getUserId()I

    move-result v7

    invoke-virtual {v1, v7}, Lcom/yanhua/femv2/sqlite/SqliteHelper;->getUserServicesList(I)Lorg/json/JSONArray;

    move-result-object v1

    if-eqz v1, :cond_4

    .line 141
    invoke-static {}, Lcom/yanhua/femv2/sqlite/SqliteHelper;->getInstance()Lcom/yanhua/femv2/sqlite/SqliteHelper;

    move-result-object v7

    invoke-direct {p0, v1}, Lcom/yanhua/femv2/activity/tech/FriendInfoActivity;->jsonArray2intArray(Lorg/json/JSONArray;)[I

    move-result-object v1

    invoke-virtual {v7, v1}, Lcom/yanhua/femv2/sqlite/SqliteHelper;->getServicesList([I)Lorg/json/JSONArray;

    move-result-object v1

    .line 142
    new-instance v7, Ljava/util/ArrayList;

    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    move-result v8

    invoke-direct {v7, v8}, Ljava/util/ArrayList;-><init>(I)V

    .line 143
    :goto_2
    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    move-result v8

    if-ge v6, v8, :cond_3

    .line 145
    :try_start_1
    invoke-virtual {v1, v6}, Lorg/json/JSONArray;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lorg/json/JSONObject;

    .line 146
    new-instance v9, Lcom/yanhua/femv2/model/tech/TechInfo$Service;

    invoke-static {v8, v5}, Lcom/yanhua/femv2/utils/JsonUtil;->getInt(Lorg/json/JSONObject;Ljava/lang/String;)I

    move-result v10

    .line 147
    invoke-static {v8, v4}, Lcom/yanhua/femv2/utils/JsonUtil;->getString(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-direct {v9, v10, v8}, Lcom/yanhua/femv2/model/tech/TechInfo$Service;-><init>(ILjava/lang/String;)V

    .line 146
    invoke-interface {v7, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_1
    .catch Lorg/json/JSONException; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_3

    :catch_1
    move-exception v8

    .line 149
    invoke-virtual {v8}, Lorg/json/JSONException;->printStackTrace()V

    :goto_3
    add-int/lit8 v6, v6, 0x1

    goto :goto_2

    .line 152
    :cond_3
    iget-object v1, p0, Lcom/yanhua/femv2/activity/tech/FriendInfoActivity;->techInfo:Lcom/yanhua/femv2/model/tech/TechInfo;

    invoke-virtual {v1, v7}, Lcom/yanhua/femv2/model/tech/TechInfo;->setServices(Ljava/util/List;)V

    .line 154
    :cond_4
    invoke-static {}, Lcom/yanhua/femv2/sqlite/SqliteHelper;->getInstance()Lcom/yanhua/femv2/sqlite/SqliteHelper;

    move-result-object v1

    iget-object v4, p0, Lcom/yanhua/femv2/activity/tech/FriendInfoActivity;->techInfo:Lcom/yanhua/femv2/model/tech/TechInfo;

    invoke-virtual {v4}, Lcom/yanhua/femv2/model/tech/TechInfo;->getUserId()I

    move-result v4

    invoke-virtual {v1, v4}, Lcom/yanhua/femv2/sqlite/SqliteHelper;->getUserServiceInfo(I)Lorg/json/JSONObject;

    move-result-object v1

    if-eqz v1, :cond_5

    .line 156
    iget-object v4, p0, Lcom/yanhua/femv2/activity/tech/FriendInfoActivity;->techInfo:Lcom/yanhua/femv2/model/tech/TechInfo;

    const-string v5, "description"

    invoke-static {v1, v5}, Lcom/yanhua/femv2/utils/JsonUtil;->getString(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Lcom/yanhua/femv2/model/tech/TechInfo;->setDescription(Ljava/lang/String;)V

    .line 157
    iget-object v4, p0, Lcom/yanhua/femv2/activity/tech/FriendInfoActivity;->techInfo:Lcom/yanhua/femv2/model/tech/TechInfo;

    const-string v5, "time_start"

    invoke-static {v1, v5}, Lcom/yanhua/femv2/utils/JsonUtil;->getString(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Lcom/yanhua/femv2/model/tech/TechInfo;->setStartTime(Ljava/lang/String;)V

    .line 158
    iget-object v4, p0, Lcom/yanhua/femv2/activity/tech/FriendInfoActivity;->techInfo:Lcom/yanhua/femv2/model/tech/TechInfo;

    const-string v5, "time_end"

    invoke-static {v1, v5}, Lcom/yanhua/femv2/utils/JsonUtil;->getString(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v4, v1}, Lcom/yanhua/femv2/model/tech/TechInfo;->setEndTime(Ljava/lang/String;)V

    .line 161
    :cond_5
    invoke-static {}, Lcom/yanhua/femv2/sqlite/SqliteHelper;->getInstance()Lcom/yanhua/femv2/sqlite/SqliteHelper;

    move-result-object v1

    invoke-virtual {v0}, Lcom/yanhua/femv2/model/tech/LoginInfo;->getUserId()I

    move-result v4

    iget-object v5, p0, Lcom/yanhua/femv2/activity/tech/FriendInfoActivity;->techInfo:Lcom/yanhua/femv2/model/tech/TechInfo;

    invoke-virtual {v5}, Lcom/yanhua/femv2/model/tech/TechInfo;->getUserId()I

    move-result v5

    invoke-virtual {v1, v4, v5}, Lcom/yanhua/femv2/sqlite/SqliteHelper;->getUserRelation(II)I

    move-result v1

    .line 162
    invoke-virtual {v0}, Lcom/yanhua/femv2/model/tech/LoginInfo;->getUserId()I

    move-result v0

    iget-object v4, p0, Lcom/yanhua/femv2/activity/tech/FriendInfoActivity;->techInfo:Lcom/yanhua/femv2/model/tech/TechInfo;

    invoke-virtual {v4}, Lcom/yanhua/femv2/model/tech/TechInfo;->getUserId()I

    move-result v4

    if-ne v0, v4, :cond_6

    const/4 v1, -0x1

    .line 164
    :cond_6
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/FriendInfoActivity;->techInfo:Lcom/yanhua/femv2/model/tech/TechInfo;

    invoke-virtual {v0, v1}, Lcom/yanhua/femv2/model/tech/TechInfo;->setRelation(I)V

    .line 165
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/FriendInfoActivity;->techInfo:Lcom/yanhua/femv2/model/tech/TechInfo;

    invoke-direct {p0, v0}, Lcom/yanhua/femv2/activity/tech/FriendInfoActivity;->updateUI(Lcom/yanhua/femv2/model/tech/TechInfo;)V

    goto :goto_4

    .line 167
    :cond_7
    invoke-direct {p0}, Lcom/yanhua/femv2/activity/tech/FriendInfoActivity;->showProgressDialog()V

    .line 169
    :goto_4
    invoke-direct {p0, v2, v3}, Lcom/yanhua/femv2/activity/tech/FriendInfoActivity;->loadDataFromServer(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private setButtonButtonType(I)V
    .locals 3

    .line 359
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/FriendInfoActivity;->mSendBtn:Landroid/widget/Button;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setVisibility(I)V

    .line 360
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/FriendInfoActivity;->mMoreTv:Landroid/widget/TextView;

    const/16 v2, 0x8

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setVisibility(I)V

    const/4 v0, -0x1

    if-eq p1, v0, :cond_3

    if-eqz p1, :cond_2

    const/4 v0, 0x1

    if-eq p1, v0, :cond_1

    const/4 v0, 0x2

    if-eq p1, v0, :cond_0

    const/4 v0, 0x3

    if-eq p1, v0, :cond_2

    const/4 v0, 0x4

    if-eq p1, v0, :cond_2

    goto :goto_0

    .line 379
    :cond_0
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/FriendInfoActivity;->mSendBtn:Landroid/widget/Button;

    const v0, 0x7f100410

    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/activity/tech/FriendInfoActivity;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1, v2}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 380
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/FriendInfoActivity;->mSendBtn:Landroid/widget/Button;

    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/activity/tech/FriendInfoActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/Button;->setTag(Ljava/lang/Object;)V

    .line 381
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/FriendInfoActivity;->mMoreTv:Landroid/widget/TextView;

    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setVisibility(I)V

    goto :goto_0

    .line 374
    :cond_1
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/FriendInfoActivity;->mSendBtn:Landroid/widget/Button;

    const v0, 0x7f1005bc

    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/activity/tech/FriendInfoActivity;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1, v2}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 375
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/FriendInfoActivity;->mSendBtn:Landroid/widget/Button;

    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/activity/tech/FriendInfoActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/Button;->setTag(Ljava/lang/Object;)V

    .line 376
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/FriendInfoActivity;->mSendBtn:Landroid/widget/Button;

    invoke-virtual {p1, v1}, Landroid/widget/Button;->setEnabled(Z)V

    goto :goto_0

    .line 369
    :cond_2
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/FriendInfoActivity;->mSendBtn:Landroid/widget/Button;

    const v0, 0x7f100040

    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/activity/tech/FriendInfoActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 370
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/FriendInfoActivity;->mSendBtn:Landroid/widget/Button;

    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/activity/tech/FriendInfoActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/Button;->setTag(Ljava/lang/Object;)V

    .line 371
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/FriendInfoActivity;->mMoreTv:Landroid/widget/TextView;

    invoke-virtual {p1, v2}, Landroid/widget/TextView;->setVisibility(I)V

    goto :goto_0

    .line 363
    :cond_3
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/FriendInfoActivity;->mSendBtn:Landroid/widget/Button;

    invoke-virtual {p1, v2}, Landroid/widget/Button;->setVisibility(I)V

    .line 364
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/FriendInfoActivity;->mMoreTv:Landroid/widget/TextView;

    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setVisibility(I)V

    :goto_0
    return-void
.end method

.method private showProgressDialog()V
    .locals 2

    .line 338
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/FriendInfoActivity;->mProgressDialog:Lcom/yanhua/femv2/ui/CustomProgressDialog;

    if-nez v0, :cond_0

    .line 339
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/FriendInfoActivity;->mContext:Landroid/content/Context;

    invoke-static {v0}, Lcom/yanhua/femv2/ui/CustomProgressDialog;->createDialog(Landroid/content/Context;)Lcom/yanhua/femv2/ui/CustomProgressDialog;

    move-result-object v0

    iput-object v0, p0, Lcom/yanhua/femv2/activity/tech/FriendInfoActivity;->mProgressDialog:Lcom/yanhua/femv2/ui/CustomProgressDialog;

    .line 341
    :cond_0
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/FriendInfoActivity;->mProgressDialog:Lcom/yanhua/femv2/ui/CustomProgressDialog;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/yanhua/femv2/ui/CustomProgressDialog;->dismissAndShowImg(Z)Lcom/yanhua/femv2/ui/CustomProgressDialog;

    .line 342
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/FriendInfoActivity;->mProgressDialog:Lcom/yanhua/femv2/ui/CustomProgressDialog;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/yanhua/femv2/ui/CustomProgressDialog;->setCancelable(Z)V

    .line 343
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/FriendInfoActivity;->mProgressDialog:Lcom/yanhua/femv2/ui/CustomProgressDialog;

    const-string v1, ""

    invoke-virtual {v0, v1}, Lcom/yanhua/femv2/ui/CustomProgressDialog;->setMessage(Ljava/lang/String;)Lcom/yanhua/femv2/ui/CustomProgressDialog;

    move-result-object v0

    invoke-virtual {v0}, Lcom/yanhua/femv2/ui/CustomProgressDialog;->show()V

    return-void
.end method

.method private declared-synchronized updateUI(Lcom/yanhua/femv2/model/tech/TechInfo;)V
    .locals 7

    monitor-enter p0

    .line 391
    :try_start_0
    invoke-virtual {p1}, Lcom/yanhua/femv2/model/tech/TechInfo;->getRelation()I

    move-result v0

    .line 392
    invoke-direct {p0, v0}, Lcom/yanhua/femv2/activity/tech/FriendInfoActivity;->setButtonButtonType(I)V

    .line 393
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/FriendInfoActivity;->mNickTv:Landroid/widget/TextView;

    invoke-virtual {p1}, Lcom/yanhua/femv2/model/tech/TechInfo;->getNickName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 394
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/FriendInfoActivity;->mContext:Landroid/content/Context;

    invoke-static {v0}, Lcom/squareup/picasso/Picasso;->with(Landroid/content/Context;)Lcom/squareup/picasso/Picasso;

    move-result-object v0

    .line 395
    invoke-static {}, Lcom/yanhua/rong_yun_server/RongYunServer;->getInstance()Lcom/yanhua/rong_yun_server/RongYunServer;

    move-result-object v1

    invoke-virtual {p1}, Lcom/yanhua/femv2/model/tech/TechInfo;->getAvatar()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/yanhua/rong_yun_server/RongYunServer;->getAvatarUrl(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/squareup/picasso/Picasso;->load(Ljava/lang/String;)Lcom/squareup/picasso/RequestCreator;

    move-result-object v0

    const v1, 0x7f0e0054

    .line 396
    invoke-virtual {v0, v1}, Lcom/squareup/picasso/RequestCreator;->placeholder(I)Lcom/squareup/picasso/RequestCreator;

    move-result-object v0

    const v1, 0x7f0e0047

    .line 397
    invoke-virtual {v0, v1}, Lcom/squareup/picasso/RequestCreator;->error(I)Lcom/squareup/picasso/RequestCreator;

    move-result-object v0

    iget-object v1, p0, Lcom/yanhua/femv2/activity/tech/FriendInfoActivity;->mIconImg:Lcom/yanhua/femv2/ui/CircleImageView;

    .line 398
    invoke-virtual {v0, v1}, Lcom/squareup/picasso/RequestCreator;->into(Landroid/widget/ImageView;)V

    .line 399
    invoke-virtual {p1}, Lcom/yanhua/femv2/model/tech/TechInfo;->getBrands()Ljava/util/List;

    move-result-object v0

    .line 400
    invoke-virtual {p1}, Lcom/yanhua/femv2/model/tech/TechInfo;->getServices()Ljava/util/List;

    move-result-object v1

    .line 401
    invoke-virtual {p1}, Lcom/yanhua/femv2/model/tech/TechInfo;->getStartTime()Ljava/lang/String;

    move-result-object v2

    .line 402
    invoke-virtual {p1}, Lcom/yanhua/femv2/model/tech/TechInfo;->getEndTime()Ljava/lang/String;

    move-result-object v3

    .line 403
    invoke-virtual {p1}, Lcom/yanhua/femv2/model/tech/TechInfo;->getDescription()Ljava/lang/String;

    move-result-object v4

    .line 404
    invoke-static {v4}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_0

    .line 405
    new-instance v4, Ljava/lang/String;

    invoke-virtual {p1}, Lcom/yanhua/femv2/model/tech/TechInfo;->getDescription()Ljava/lang/String;

    move-result-object p1

    const-string v5, "utf-8"

    invoke-static {v5}, Ljava/nio/charset/Charset;->forName(Ljava/lang/String;)Ljava/nio/charset/Charset;

    move-result-object v5

    invoke-virtual {p1, v5}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p1

    invoke-static {p1}, Lorg/apache/commons/codec/binary/Base64;->decodeBase64([B)[B

    move-result-object p1

    invoke-direct {v4, p1}, Ljava/lang/String;-><init>([B)V

    .line 406
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/FriendInfoActivity;->mDescTv:Landroid/widget/TextView;

    invoke-virtual {p1, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 408
    :cond_0
    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_1

    invoke-static {v3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_1

    .line 409
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/FriendInfoActivity;->mServerTimeTv:Landroid/widget/TextView;

    const-string v4, "%s-%s"

    const/4 v5, 0x2

    new-array v5, v5, [Ljava/lang/Object;

    const/4 v6, 0x0

    aput-object v2, v5, v6

    const/4 v2, 0x1

    aput-object v3, v5, v2

    invoke-static {v4, v5}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_1
    if-eqz v1, :cond_3

    .line 411
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result p1

    if-lez p1, :cond_3

    .line 412
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    .line 413
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/yanhua/femv2/model/tech/TechInfo$Service;

    .line 414
    invoke-virtual {v2}, Lcom/yanhua/femv2/model/tech/TechInfo$Service;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-interface {p1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 416
    :cond_2
    new-instance v1, Lcom/yanhua/femv2/adapter/ServerListAdapter;

    iget-object v2, p0, Lcom/yanhua/femv2/activity/tech/FriendInfoActivity;->mContext:Landroid/content/Context;

    const v3, 0x7f0c0171

    invoke-direct {v1, v2, v3, p1}, Lcom/yanhua/femv2/adapter/ServerListAdapter;-><init>(Landroid/content/Context;ILjava/util/List;)V

    .line 417
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/FriendInfoActivity;->mServerGv:Lcom/yanhua/femv2/ui/CustomeGridView;

    invoke-virtual {p1, v1}, Lcom/yanhua/femv2/ui/CustomeGridView;->setAdapter(Landroid/widget/ListAdapter;)V

    :cond_3
    if-eqz v0, :cond_6

    .line 419
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result p1

    if-lez p1, :cond_6

    .line 420
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/FriendInfoActivity;->mAdapter:Lcom/yanhua/femv2/adapter/BrandListAdapter;

    if-nez p1, :cond_4

    .line 421
    new-instance p1, Lcom/yanhua/femv2/adapter/BrandListAdapter;

    invoke-direct {p1, p0}, Lcom/yanhua/femv2/adapter/BrandListAdapter;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Lcom/yanhua/femv2/activity/tech/FriendInfoActivity;->mAdapter:Lcom/yanhua/femv2/adapter/BrandListAdapter;

    .line 423
    :cond_4
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    .line 424
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_5

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/yanhua/femv2/model/tech/TechInfo$Brand;

    .line 425
    invoke-virtual {v1}, Lcom/yanhua/femv2/model/tech/TechInfo$Brand;->getLogo()Ljava/lang/String;

    move-result-object v1

    invoke-interface {p1, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 427
    :cond_5
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/FriendInfoActivity;->mAdapter:Lcom/yanhua/femv2/adapter/BrandListAdapter;

    invoke-virtual {v0, p1}, Lcom/yanhua/femv2/adapter/BrandListAdapter;->setData(Ljava/util/List;)V

    .line 428
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/FriendInfoActivity;->mBrandGv:Landroid/widget/GridView;

    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/FriendInfoActivity;->mAdapter:Lcom/yanhua/femv2/adapter/BrandListAdapter;

    invoke-virtual {p1, v0}, Landroid/widget/GridView;->setAdapter(Landroid/widget/ListAdapter;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 430
    :cond_6
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method


# virtual methods
.method protected attachBaseContext(Landroid/content/Context;)V
    .locals 1

    .line 434
    invoke-static {}, Lcom/yanhua/femv2/support/LanguageChange;->getLanguage()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/yanhua/femv2/support/YhContextWrapper;->wrap(Landroid/content/Context;Ljava/lang/String;)Landroid/content/ContextWrapper;

    move-result-object p1

    invoke-super {p0, p1}, Landroid/app/Activity;->attachBaseContext(Landroid/content/Context;)V

    return-void
.end method

.method protected onActivityResult(IILandroid/content/Intent;)V
    .locals 3

    const/16 v0, 0x64

    if-ne v0, p1, :cond_0

    const/4 v0, -0x1

    if-ne v0, p2, :cond_0

    if-eqz p3, :cond_0

    const/4 v0, 0x0

    const-string v1, "del_user_flag_key"

    .line 104
    invoke-virtual {p3, v1, v0}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 105
    invoke-static {}, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;

    move-result-object v0

    new-instance v1, Lcom/yanhua/femv2/model/tech/DelFriendEvent;

    iget v2, p0, Lcom/yanhua/femv2/activity/tech/FriendInfoActivity;->uid:I

    invoke-direct {v1, v2}, Lcom/yanhua/femv2/model/tech/DelFriendEvent;-><init>(I)V

    invoke-virtual {v0, v1}, Lorg/greenrobot/eventbus/EventBus;->post(Ljava/lang/Object;)V

    .line 106
    invoke-virtual {p0}, Lcom/yanhua/femv2/activity/tech/FriendInfoActivity;->finish()V

    .line 108
    :cond_0
    invoke-super {p0, p1, p2, p3}, Landroid/app/Activity;->onActivityResult(IILandroid/content/Intent;)V

    return-void
.end method

.method public onClick(Landroid/view/View;)V
    .locals 4

    .line 257
    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result p1

    const v0, 0x7f09026b

    if-eq p1, v0, :cond_6

    const v0, 0x7f09040e

    if-eq p1, v0, :cond_1

    const v0, 0x7f0904c1

    if-eq p1, v0, :cond_0

    goto/16 :goto_0

    .line 259
    :cond_0
    invoke-virtual {p0}, Lcom/yanhua/femv2/activity/tech/FriendInfoActivity;->finish()V

    goto/16 :goto_0

    .line 267
    :cond_1
    invoke-static {}, Lcom/yanhua/femv2/model/tech/UserLoginManager;->getInstance()Lcom/yanhua/femv2/model/tech/UserLoginManager;

    move-result-object p1

    invoke-virtual {p1}, Lcom/yanhua/femv2/model/tech/UserLoginManager;->getLoginInfo()Lcom/yanhua/femv2/model/tech/LoginInfo;

    move-result-object p1

    if-nez p1, :cond_2

    const p1, 0x7f1001a2

    .line 269
    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/activity/tech/FriendInfoActivity;->getString(I)Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/yanhua/femv2/utils/ToastUtil;->showTipMessage(Landroid/content/Context;Ljava/lang/String;)V

    return-void

    .line 272
    :cond_2
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/FriendInfoActivity;->techInfo:Lcom/yanhua/femv2/model/tech/TechInfo;

    invoke-virtual {v0}, Lcom/yanhua/femv2/model/tech/TechInfo;->getRelation()I

    move-result v0

    if-eqz v0, :cond_5

    const/4 v1, 0x2

    if-eq v0, v1, :cond_4

    const/4 v1, 0x3

    if-eq v0, v1, :cond_5

    const/4 v1, 0x4

    if-eq v0, v1, :cond_3

    goto :goto_0

    .line 304
    :cond_3
    invoke-direct {p0}, Lcom/yanhua/femv2/activity/tech/FriendInfoActivity;->showProgressDialog()V

    .line 305
    invoke-static {}, Lcom/yanhua/rong_yun_server/RongYunServer;->getInstance()Lcom/yanhua/rong_yun_server/RongYunServer;

    move-result-object v0

    invoke-virtual {p1}, Lcom/yanhua/femv2/model/tech/LoginInfo;->getUserId()I

    move-result v1

    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    iget v2, p0, Lcom/yanhua/femv2/activity/tech/FriendInfoActivity;->uid:I

    .line 306
    invoke-static {v2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Lcom/yanhua/femv2/activity/tech/FriendInfoActivity$4;

    invoke-direct {v3, p0, p1}, Lcom/yanhua/femv2/activity/tech/FriendInfoActivity$4;-><init>(Lcom/yanhua/femv2/activity/tech/FriendInfoActivity;Lcom/yanhua/femv2/model/tech/LoginInfo;)V

    .line 305
    invoke-virtual {v0, v1, v2, v3}, Lcom/yanhua/rong_yun_server/RongYunServer;->acceptFriend(Ljava/lang/String;Ljava/lang/String;Lcom/yanhua/rong_yun_server/IRSHttpReqCallback;)V

    goto :goto_0

    .line 298
    :cond_4
    invoke-static {}, Lio/rong/imkit/RongIM;->getInstance()Lio/rong/imkit/RongIM;

    move-result-object p1

    sget-object v0, Lio/rong/imlib/model/Conversation$ConversationType;->PRIVATE:Lio/rong/imlib/model/Conversation$ConversationType;

    iget-object v1, p0, Lcom/yanhua/femv2/activity/tech/FriendInfoActivity;->techInfo:Lcom/yanhua/femv2/model/tech/TechInfo;

    .line 299
    invoke-virtual {v1}, Lcom/yanhua/femv2/model/tech/TechInfo;->getUserId()I

    move-result v1

    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lcom/yanhua/femv2/activity/tech/FriendInfoActivity;->techInfo:Lcom/yanhua/femv2/model/tech/TechInfo;

    .line 300
    invoke-virtual {v2}, Lcom/yanhua/femv2/model/tech/TechInfo;->getNickName()Ljava/lang/String;

    move-result-object v2

    .line 298
    invoke-virtual {p1, p0, v0, v1, v2}, Lio/rong/imkit/RongIM;->startConversation(Landroid/content/Context;Lio/rong/imlib/model/Conversation$ConversationType;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    .line 276
    :cond_5
    invoke-direct {p0}, Lcom/yanhua/femv2/activity/tech/FriendInfoActivity;->showProgressDialog()V

    .line 277
    invoke-static {}, Lcom/yanhua/rong_yun_server/RongYunServer;->getInstance()Lcom/yanhua/rong_yun_server/RongYunServer;

    move-result-object v0

    invoke-virtual {p1}, Lcom/yanhua/femv2/model/tech/LoginInfo;->getUserId()I

    move-result v1

    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    iget v2, p0, Lcom/yanhua/femv2/activity/tech/FriendInfoActivity;->uid:I

    .line 278
    invoke-static {v2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Lcom/yanhua/femv2/activity/tech/FriendInfoActivity$3;

    invoke-direct {v3, p0, p1}, Lcom/yanhua/femv2/activity/tech/FriendInfoActivity$3;-><init>(Lcom/yanhua/femv2/activity/tech/FriendInfoActivity;Lcom/yanhua/femv2/model/tech/LoginInfo;)V

    .line 277
    invoke-virtual {v0, v1, v2, v3}, Lcom/yanhua/rong_yun_server/RongYunServer;->addFriend(Ljava/lang/String;Ljava/lang/String;Lcom/yanhua/rong_yun_server/IRSHttpReqCallback;)V

    goto :goto_0

    .line 262
    :cond_6
    new-instance p1, Landroid/content/Intent;

    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/FriendInfoActivity;->mContext:Landroid/content/Context;

    const-class v1, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;

    invoke-direct {p1, v0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 263
    iget v0, p0, Lcom/yanhua/femv2/activity/tech/FriendInfoActivity;->uid:I

    const-string v1, "user_id_key"

    invoke-virtual {p1, v1, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    const/16 v0, 0x64

    .line 264
    invoke-virtual {p0, p1, v0}, Lcom/yanhua/femv2/activity/tech/FriendInfoActivity;->startActivityForResult(Landroid/content/Intent;I)V

    :goto_0
    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 2

    .line 92
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 93
    iput-object p0, p0, Lcom/yanhua/femv2/activity/tech/FriendInfoActivity;->mContext:Landroid/content/Context;

    const p1, 0x7f0c0034

    .line 94
    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/activity/tech/FriendInfoActivity;->setContentView(I)V

    .line 95
    invoke-static {p0}, Lbutterknife/ButterKnife;->bind(Landroid/app/Activity;)Lbutterknife/Unbinder;

    .line 96
    invoke-virtual {p0}, Lcom/yanhua/femv2/activity/tech/FriendInfoActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    const-string v0, "user_id_key"

    const/4 v1, -0x1

    invoke-virtual {p1, v0, v1}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result p1

    iput p1, p0, Lcom/yanhua/femv2/activity/tech/FriendInfoActivity;->uid:I

    .line 97
    invoke-direct {p0}, Lcom/yanhua/femv2/activity/tech/FriendInfoActivity;->initView()V

    .line 98
    invoke-direct {p0}, Lcom/yanhua/femv2/activity/tech/FriendInfoActivity;->loadUserInfo()V

    return-void
.end method
