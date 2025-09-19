.class public Lcom/yanhua/femv2/activity/tech/NewFriendActivity;
.super Landroid/app/Activity;
.source "NewFriendActivity.java"

# interfaces
.implements Landroid/widget/AdapterView$OnItemClickListener;
.implements Landroid/view/View$OnClickListener;
.implements Lcom/yanhua/femv2/adapter/FriendRelationAdapter$UserEventCallback;


# static fields
.field public static final SEARCH_MEMBER_REQ_CODE:I = 0x1


# instance fields
.field private TAG:Ljava/lang/String;

.field filterDataList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/yanhua/femv2/model/tech/TechInfo;",
            ">;"
        }
    .end annotation
.end field

.field loginInfo:Lcom/yanhua/femv2/model/tech/LoginInfo;

.field mAdapter:Lcom/yanhua/femv2/adapter/FriendRelationAdapter;

.field mBackImg:Landroid/widget/ImageView;

.field private mContext:Landroid/content/Context;

.field mFilter:Lcom/yanhua/femv2/ui/SearchEditText;

.field mFriendInfoList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/yanhua/femv2/model/tech/TechInfo;",
            ">;"
        }
    .end annotation
.end field

.field mHandler:Landroid/os/Handler;

.field mRelationLv:Landroid/widget/ListView;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 48
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    .line 52
    const-class v0, Lcom/yanhua/femv2/activity/tech/NewFriendActivity;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/yanhua/femv2/activity/tech/NewFriendActivity;->TAG:Ljava/lang/String;

    .line 62
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/yanhua/femv2/activity/tech/NewFriendActivity;->filterDataList:Ljava/util/List;

    return-void
.end method

.method static synthetic access$000(Lcom/yanhua/femv2/activity/tech/NewFriendActivity;Ljava/lang/String;)V
    .locals 0

    .line 48
    invoke-direct {p0, p1}, Lcom/yanhua/femv2/activity/tech/NewFriendActivity;->filterData(Ljava/lang/String;)V

    return-void
.end method

.method private filterData(Ljava/lang/String;)V
    .locals 4

    .line 208
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/NewFriendActivity;->filterDataList:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 209
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 210
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/NewFriendActivity;->filterDataList:Ljava/util/List;

    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/NewFriendActivity;->mFriendInfoList:Ljava/util/List;

    invoke-interface {p1, v0}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    goto :goto_1

    .line 212
    :cond_0
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/NewFriendActivity;->mFriendInfoList:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_1
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/yanhua/femv2/model/tech/TechInfo;

    .line 213
    invoke-virtual {v1}, Lcom/yanhua/femv2/model/tech/TechInfo;->getNickName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object v2

    .line 214
    invoke-virtual {p1}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 215
    iget-object v2, p0, Lcom/yanhua/femv2/activity/tech/NewFriendActivity;->filterDataList:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 219
    :cond_2
    :goto_1
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/NewFriendActivity;->mAdapter:Lcom/yanhua/femv2/adapter/FriendRelationAdapter;

    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/NewFriendActivity;->filterDataList:Ljava/util/List;

    invoke-virtual {p1, v0}, Lcom/yanhua/femv2/adapter/FriendRelationAdapter;->setData(Ljava/util/List;)V

    .line 220
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/NewFriendActivity;->mAdapter:Lcom/yanhua/femv2/adapter/FriendRelationAdapter;

    invoke-virtual {p1}, Lcom/yanhua/femv2/adapter/FriendRelationAdapter;->notifyDataSetChanged()V

    return-void
.end method

.method private initView()V
    .locals 2

    .line 100
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/NewFriendActivity;->mBackImg:Landroid/widget/ImageView;

    invoke-virtual {v0, p0}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 101
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/NewFriendActivity;->mRelationLv:Landroid/widget/ListView;

    invoke-virtual {v0, p0}, Landroid/widget/ListView;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V

    .line 102
    new-instance v0, Lcom/yanhua/femv2/adapter/FriendRelationAdapter;

    iget-object v1, p0, Lcom/yanhua/femv2/activity/tech/NewFriendActivity;->mContext:Landroid/content/Context;

    invoke-direct {v0, v1}, Lcom/yanhua/femv2/adapter/FriendRelationAdapter;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/yanhua/femv2/activity/tech/NewFriendActivity;->mAdapter:Lcom/yanhua/femv2/adapter/FriendRelationAdapter;

    .line 103
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/NewFriendActivity;->mRelationLv:Landroid/widget/ListView;

    iget-object v1, p0, Lcom/yanhua/femv2/activity/tech/NewFriendActivity;->mAdapter:Lcom/yanhua/femv2/adapter/FriendRelationAdapter;

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    .line 104
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/NewFriendActivity;->mFilter:Lcom/yanhua/femv2/ui/SearchEditText;

    new-instance v1, Lcom/yanhua/femv2/activity/tech/NewFriendActivity$1;

    invoke-direct {v1, p0}, Lcom/yanhua/femv2/activity/tech/NewFriendActivity$1;-><init>(Lcom/yanhua/femv2/activity/tech/NewFriendActivity;)V

    invoke-virtual {v0, v1}, Lcom/yanhua/femv2/ui/SearchEditText;->addTextChangedListener(Landroid/text/TextWatcher;)V

    return-void
.end method

.method private loadData()V
    .locals 4

    .line 150
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/NewFriendActivity;->loginInfo:Lcom/yanhua/femv2/model/tech/LoginInfo;

    if-nez v0, :cond_0

    return-void

    .line 156
    :cond_0
    invoke-static {}, Lcom/yanhua/femv2/sqlite/SqliteHelper;->getInstance()Lcom/yanhua/femv2/sqlite/SqliteHelper;

    move-result-object v0

    iget-object v1, p0, Lcom/yanhua/femv2/activity/tech/NewFriendActivity;->loginInfo:Lcom/yanhua/femv2/model/tech/LoginInfo;

    invoke-virtual {v1}, Lcom/yanhua/femv2/model/tech/LoginInfo;->getUserId()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/yanhua/femv2/sqlite/SqliteHelper;->getMakeFriendList(I)Lorg/json/JSONArray;

    move-result-object v0

    if-eqz v0, :cond_2

    .line 158
    iget-object v1, p0, Lcom/yanhua/femv2/activity/tech/NewFriendActivity;->mFriendInfoList:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->clear()V

    const/4 v1, 0x0

    .line 159
    :goto_0
    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v2

    if-ge v1, v2, :cond_1

    const/4 v2, -0x1

    .line 161
    :try_start_0
    invoke-virtual {v0, v1}, Lorg/json/JSONArray;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lorg/json/JSONObject;

    invoke-static {v2, v3}, Lcom/yanhua/femv2/model/tech/TechInfo;->obtain(ILorg/json/JSONObject;)Lcom/yanhua/femv2/model/tech/TechInfo;

    move-result-object v2

    .line 162
    iget-object v3, p0, Lcom/yanhua/femv2/activity/tech/NewFriendActivity;->mFriendInfoList:Ljava/util/List;

    invoke-interface {v3, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception v2

    .line 164
    invoke-virtual {v2}, Lorg/json/JSONException;->printStackTrace()V

    :goto_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 167
    :cond_1
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/NewFriendActivity;->mAdapter:Lcom/yanhua/femv2/adapter/FriendRelationAdapter;

    iget-object v1, p0, Lcom/yanhua/femv2/activity/tech/NewFriendActivity;->mFriendInfoList:Ljava/util/List;

    invoke-virtual {v0, v1}, Lcom/yanhua/femv2/adapter/FriendRelationAdapter;->setData(Ljava/util/List;)V

    .line 168
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/NewFriendActivity;->mAdapter:Lcom/yanhua/femv2/adapter/FriendRelationAdapter;

    invoke-virtual {v0}, Lcom/yanhua/femv2/adapter/FriendRelationAdapter;->notifyDataSetChanged()V

    .line 171
    :cond_2
    invoke-static {}, Lcom/yanhua/rong_yun_server/RongYunServer;->getInstance()Lcom/yanhua/rong_yun_server/RongYunServer;

    move-result-object v0

    iget-object v1, p0, Lcom/yanhua/femv2/activity/tech/NewFriendActivity;->loginInfo:Lcom/yanhua/femv2/model/tech/LoginInfo;

    invoke-virtual {v1}, Lcom/yanhua/femv2/model/tech/LoginInfo;->getUserId()I

    move-result v1

    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Lcom/yanhua/femv2/activity/tech/NewFriendActivity$2;

    invoke-direct {v2, p0}, Lcom/yanhua/femv2/activity/tech/NewFriendActivity$2;-><init>(Lcom/yanhua/femv2/activity/tech/NewFriendActivity;)V

    invoke-virtual {v0, v1, v2}, Lcom/yanhua/rong_yun_server/RongYunServer;->getFriendCheckList(Ljava/lang/String;Lcom/yanhua/rong_yun_server/IRSHttpReqCallback;)V

    return-void
.end method


# virtual methods
.method protected attachBaseContext(Landroid/content/Context;)V
    .locals 1

    .line 287
    invoke-static {}, Lcom/yanhua/femv2/support/LanguageChange;->getLanguage()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/yanhua/femv2/support/YhContextWrapper;->wrap(Landroid/content/Context;Ljava/lang/String;)Landroid/content/ContextWrapper;

    move-result-object p1

    invoke-super {p0, p1}, Landroid/app/Activity;->attachBaseContext(Landroid/content/Context;)V

    return-void
.end method

.method public onAcceptFriend(Lcom/yanhua/femv2/model/tech/TechInfo;)V
    .locals 4

    .line 246
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/NewFriendActivity;->loginInfo:Lcom/yanhua/femv2/model/tech/LoginInfo;

    if-nez v0, :cond_0

    return-void

    .line 248
    :cond_0
    invoke-static {}, Lcom/yanhua/rong_yun_server/RongYunServer;->getInstance()Lcom/yanhua/rong_yun_server/RongYunServer;

    move-result-object v0

    iget-object v1, p0, Lcom/yanhua/femv2/activity/tech/NewFriendActivity;->loginInfo:Lcom/yanhua/femv2/model/tech/LoginInfo;

    invoke-virtual {v1}, Lcom/yanhua/femv2/model/tech/LoginInfo;->getUserId()I

    move-result v1

    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    .line 249
    invoke-virtual {p1}, Lcom/yanhua/femv2/model/tech/TechInfo;->getUserId()I

    move-result v2

    invoke-static {v2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Lcom/yanhua/femv2/activity/tech/NewFriendActivity$3;

    invoke-direct {v3, p0, p1}, Lcom/yanhua/femv2/activity/tech/NewFriendActivity$3;-><init>(Lcom/yanhua/femv2/activity/tech/NewFriendActivity;Lcom/yanhua/femv2/model/tech/TechInfo;)V

    .line 248
    invoke-virtual {v0, v1, v2, v3}, Lcom/yanhua/rong_yun_server/RongYunServer;->acceptFriend(Ljava/lang/String;Ljava/lang/String;Lcom/yanhua/rong_yun_server/IRSHttpReqCallback;)V

    return-void
.end method

.method protected onActivityResult(IILandroid/content/Intent;)V
    .locals 0

    return-void
.end method

.method public onAddClick(Landroid/view/View;)V
    .locals 2

    .line 95
    new-instance p1, Landroid/content/Intent;

    const-class v0, Lcom/yanhua/femv2/activity/tech/SearchUserActivity;

    invoke-direct {p1, p0, v0}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v0, "next_step_key"

    const/4 v1, 0x0

    .line 96
    invoke-virtual {p1, v0, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    const/4 v0, 0x1

    .line 97
    invoke-virtual {p0, p1, v0}, Lcom/yanhua/femv2/activity/tech/NewFriendActivity;->startActivityForResult(Landroid/content/Intent;I)V

    return-void
.end method

.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 225
    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result p1

    const v0, 0x7f09041e

    if-eq p1, v0, :cond_0

    goto :goto_0

    .line 227
    :cond_0
    invoke-virtual {p0}, Lcom/yanhua/femv2/activity/tech/NewFriendActivity;->finish()V

    :goto_0
    return-void
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .locals 2

    .line 67
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 68
    iput-object p0, p0, Lcom/yanhua/femv2/activity/tech/NewFriendActivity;->mContext:Landroid/content/Context;

    .line 69
    invoke-virtual {p0}, Lcom/yanhua/femv2/activity/tech/NewFriendActivity;->getLayoutInflater()Landroid/view/LayoutInflater;

    move-result-object p1

    const v0, 0x7f0c0044

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p1

    .line 70
    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/activity/tech/NewFriendActivity;->setContentView(Landroid/view/View;)V

    .line 71
    invoke-static {p0}, Lbutterknife/ButterKnife;->bind(Landroid/app/Activity;)Lbutterknife/Unbinder;

    .line 72
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lcom/yanhua/femv2/activity/tech/NewFriendActivity;->mFriendInfoList:Ljava/util/List;

    .line 73
    new-instance p1, Landroid/os/Handler;

    invoke-virtual {p0}, Lcom/yanhua/femv2/activity/tech/NewFriendActivity;->getMainLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-direct {p1, v0}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object p1, p0, Lcom/yanhua/femv2/activity/tech/NewFriendActivity;->mHandler:Landroid/os/Handler;

    .line 74
    invoke-static {}, Lcom/yanhua/femv2/model/tech/UserLoginManager;->getInstance()Lcom/yanhua/femv2/model/tech/UserLoginManager;

    move-result-object p1

    invoke-virtual {p1}, Lcom/yanhua/femv2/model/tech/UserLoginManager;->getLoginInfo()Lcom/yanhua/femv2/model/tech/LoginInfo;

    move-result-object p1

    iput-object p1, p0, Lcom/yanhua/femv2/activity/tech/NewFriendActivity;->loginInfo:Lcom/yanhua/femv2/model/tech/LoginInfo;

    .line 75
    invoke-direct {p0}, Lcom/yanhua/femv2/activity/tech/NewFriendActivity;->initView()V

    .line 76
    invoke-direct {p0}, Lcom/yanhua/femv2/activity/tech/NewFriendActivity;->loadData()V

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

    .line 235
    invoke-virtual {p1}, Landroid/widget/AdapterView;->getAdapter()Landroid/widget/Adapter;

    move-result-object p1

    check-cast p1, Lcom/yanhua/femv2/adapter/FriendRelationAdapter;

    .line 236
    invoke-virtual {p1, p3}, Lcom/yanhua/femv2/adapter/FriendRelationAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/yanhua/femv2/model/tech/TechInfo;

    .line 237
    invoke-virtual {p1}, Lcom/yanhua/femv2/model/tech/TechInfo;->getUserId()I

    move-result p1

    .line 238
    new-instance p2, Landroid/content/Intent;

    iget-object p3, p0, Lcom/yanhua/femv2/activity/tech/NewFriendActivity;->mContext:Landroid/content/Context;

    const-class p4, Lcom/yanhua/femv2/activity/tech/FriendInfoActivity;

    invoke-direct {p2, p3, p4}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string p3, "user_id_key"

    .line 239
    invoke-virtual {p2, p3, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 240
    invoke-virtual {p0, p2}, Lcom/yanhua/femv2/activity/tech/NewFriendActivity;->startActivity(Landroid/content/Intent;)V

    return-void
.end method

.method public onRejectFriend(Lcom/yanhua/femv2/model/tech/TechInfo;)V
    .locals 4

    .line 266
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/NewFriendActivity;->loginInfo:Lcom/yanhua/femv2/model/tech/LoginInfo;

    if-nez v0, :cond_0

    return-void

    .line 268
    :cond_0
    invoke-static {}, Lcom/yanhua/rong_yun_server/RongYunServer;->getInstance()Lcom/yanhua/rong_yun_server/RongYunServer;

    move-result-object v0

    iget-object v1, p0, Lcom/yanhua/femv2/activity/tech/NewFriendActivity;->loginInfo:Lcom/yanhua/femv2/model/tech/LoginInfo;

    invoke-virtual {v1}, Lcom/yanhua/femv2/model/tech/LoginInfo;->getUserId()I

    move-result v1

    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    .line 269
    invoke-virtual {p1}, Lcom/yanhua/femv2/model/tech/TechInfo;->getUserId()I

    move-result v2

    invoke-static {v2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Lcom/yanhua/femv2/activity/tech/NewFriendActivity$4;

    invoke-direct {v3, p0, p1}, Lcom/yanhua/femv2/activity/tech/NewFriendActivity$4;-><init>(Lcom/yanhua/femv2/activity/tech/NewFriendActivity;Lcom/yanhua/femv2/model/tech/TechInfo;)V

    .line 268
    invoke-virtual {v0, v1, v2, v3}, Lcom/yanhua/rong_yun_server/RongYunServer;->rejectFriend(Ljava/lang/String;Ljava/lang/String;Lcom/yanhua/rong_yun_server/IRSHttpReqCallback;)V

    return-void
.end method
