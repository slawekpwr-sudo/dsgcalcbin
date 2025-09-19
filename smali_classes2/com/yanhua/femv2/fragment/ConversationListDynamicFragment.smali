.class public Lcom/yanhua/femv2/fragment/ConversationListDynamicFragment;
.super Landroid/support/v4/app/Fragment;
.source "ConversationListDynamicFragment.java"


# instance fields
.field private fragment:Lcom/yanhua/femv2/fragment/RongConversationListFragment;

.field private pushmsg_red_point:Landroid/view/View;

.field private rong_pushmessage:Landroid/widget/LinearLayout;

.field private sqliteHelper:Lcom/yanhua/femv2/sqlite/SqliteHelper;

.field private uri:Landroid/net/Uri;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 43
    invoke-direct {p0}, Landroid/support/v4/app/Fragment;-><init>()V

    return-void
.end method

.method private dismissProcessState()V
    .locals 1

    .line 99
    invoke-virtual {p0}, Lcom/yanhua/femv2/fragment/ConversationListDynamicFragment;->getContext()Landroid/content/Context;

    move-result-object v0

    instance-of v0, v0, Lcom/yanhua/femv2/activity/MainActivity;

    if-eqz v0, :cond_0

    .line 100
    invoke-virtual {p0}, Lcom/yanhua/femv2/fragment/ConversationListDynamicFragment;->getContext()Landroid/content/Context;

    move-result-object v0

    check-cast v0, Lcom/yanhua/femv2/activity/MainActivity;

    invoke-virtual {v0}, Lcom/yanhua/femv2/activity/MainActivity;->dismissProcessState()V

    :cond_0
    return-void
.end method

.method private showProcessState(Ljava/lang/String;)V
    .locals 1

    .line 94
    invoke-virtual {p0}, Lcom/yanhua/femv2/fragment/ConversationListDynamicFragment;->getContext()Landroid/content/Context;

    move-result-object v0

    instance-of v0, v0, Lcom/yanhua/femv2/activity/MainActivity;

    if-eqz v0, :cond_0

    .line 95
    invoke-virtual {p0}, Lcom/yanhua/femv2/fragment/ConversationListDynamicFragment;->getContext()Landroid/content/Context;

    move-result-object v0

    check-cast v0, Lcom/yanhua/femv2/activity/MainActivity;

    invoke-virtual {v0, p1}, Lcom/yanhua/femv2/activity/MainActivity;->showProcessState(Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method private updateView()V
    .locals 6

    .line 118
    invoke-static {}, Lcom/yanhua/femv2/model/tech/UserLoginManager;->getInstance()Lcom/yanhua/femv2/model/tech/UserLoginManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/yanhua/femv2/model/tech/UserLoginManager;->isLogin()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    .line 119
    invoke-virtual {p0}, Lcom/yanhua/femv2/fragment/ConversationListDynamicFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v0

    check-cast v0, Lcom/yanhua/femv2/activity/MainActivity;

    invoke-virtual {v0, v1}, Lcom/yanhua/femv2/activity/MainActivity;->switchFragment(I)V

    return-void

    .line 122
    :cond_0
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/ConversationListDynamicFragment;->pushmsg_red_point:Landroid/view/View;

    const/4 v2, 0x1

    if-eqz v0, :cond_2

    .line 123
    invoke-static {}, Lcom/yanhua/femv2/sqlite/SqliteHelper;->getInstance()Lcom/yanhua/femv2/sqlite/SqliteHelper;

    move-result-object v0

    iput-object v0, p0, Lcom/yanhua/femv2/fragment/ConversationListDynamicFragment;->sqliteHelper:Lcom/yanhua/femv2/sqlite/SqliteHelper;

    .line 124
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/ConversationListDynamicFragment;->sqliteHelper:Lcom/yanhua/femv2/sqlite/SqliteHelper;

    new-array v3, v2, [Ljava/lang/Object;

    const-string v4, "pushmsg_read"

    aput-object v4, v3, v1

    const-string v4, "%s=? "

    invoke-static {v4, v3}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    const-string v4, "0"

    filled-new-array {v4}, [Ljava/lang/String;

    move-result-object v4

    const-string v5, "pushmsg"

    invoke-virtual {v0, v5, v3, v4}, Lcom/yanhua/femv2/sqlite/SqliteHelper;->selectCount(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)I

    move-result v0

    if-lez v0, :cond_1

    .line 126
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/ConversationListDynamicFragment;->pushmsg_red_point:Landroid/view/View;

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    goto :goto_0

    .line 128
    :cond_1
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/ConversationListDynamicFragment;->pushmsg_red_point:Landroid/view/View;

    const/4 v3, 0x4

    invoke-virtual {v0, v3}, Landroid/view/View;->setVisibility(I)V

    .line 134
    :cond_2
    :goto_0
    invoke-static {v2, v1}, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->newInstance(ZZ)Lcom/yanhua/femv2/fragment/RongConversationListFragment;

    move-result-object v0

    iput-object v0, p0, Lcom/yanhua/femv2/fragment/ConversationListDynamicFragment;->fragment:Lcom/yanhua/femv2/fragment/RongConversationListFragment;

    .line 135
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "rong://"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lcom/yanhua/femv2/fragment/ConversationListDynamicFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v1

    invoke-virtual {v1}, Landroid/support/v4/app/FragmentActivity;->getApplicationInfo()Landroid/content/pm/ApplicationInfo;

    move-result-object v1

    iget-object v1, v1, Landroid/content/pm/ApplicationInfo;->packageName:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    invoke-virtual {v0}, Landroid/net/Uri;->buildUpon()Landroid/net/Uri$Builder;

    move-result-object v0

    const-string v1, "aaaaconversationlist"

    .line 136
    invoke-virtual {v0, v1}, Landroid/net/Uri$Builder;->appendPath(Ljava/lang/String;)Landroid/net/Uri$Builder;

    move-result-object v0

    sget-object v1, Lio/rong/imlib/model/Conversation$ConversationType;->PRIVATE:Lio/rong/imlib/model/Conversation$ConversationType;

    .line 137
    invoke-virtual {v1}, Lio/rong/imlib/model/Conversation$ConversationType;->getName()Ljava/lang/String;

    move-result-object v1

    const-string v2, "false"

    invoke-virtual {v0, v1, v2}, Landroid/net/Uri$Builder;->appendQueryParameter(Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri$Builder;

    move-result-object v0

    sget-object v1, Lio/rong/imlib/model/Conversation$ConversationType;->GROUP:Lio/rong/imlib/model/Conversation$ConversationType;

    .line 138
    invoke-virtual {v1}, Lio/rong/imlib/model/Conversation$ConversationType;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1, v2}, Landroid/net/Uri$Builder;->appendQueryParameter(Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri$Builder;

    move-result-object v0

    sget-object v1, Lio/rong/imlib/model/Conversation$ConversationType;->DISCUSSION:Lio/rong/imlib/model/Conversation$ConversationType;

    .line 139
    invoke-virtual {v1}, Lio/rong/imlib/model/Conversation$ConversationType;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1, v2}, Landroid/net/Uri$Builder;->appendQueryParameter(Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri$Builder;

    move-result-object v0

    sget-object v1, Lio/rong/imlib/model/Conversation$ConversationType;->SYSTEM:Lio/rong/imlib/model/Conversation$ConversationType;

    .line 140
    invoke-virtual {v1}, Lio/rong/imlib/model/Conversation$ConversationType;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1, v2}, Landroid/net/Uri$Builder;->appendQueryParameter(Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri$Builder;

    move-result-object v0

    .line 141
    invoke-virtual {v0}, Landroid/net/Uri$Builder;->build()Landroid/net/Uri;

    move-result-object v0

    iput-object v0, p0, Lcom/yanhua/femv2/fragment/ConversationListDynamicFragment;->uri:Landroid/net/Uri;

    .line 142
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/ConversationListDynamicFragment;->fragment:Lcom/yanhua/femv2/fragment/RongConversationListFragment;

    iget-object v1, p0, Lcom/yanhua/femv2/fragment/ConversationListDynamicFragment;->uri:Landroid/net/Uri;

    invoke-virtual {v0, v1}, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->setUri(Landroid/net/Uri;)V

    .line 143
    invoke-virtual {p0}, Lcom/yanhua/femv2/fragment/ConversationListDynamicFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v0

    invoke-virtual {v0}, Landroid/support/v4/app/FragmentActivity;->getSupportFragmentManager()Landroid/support/v4/app/FragmentManager;

    move-result-object v0

    invoke-virtual {v0}, Landroid/support/v4/app/FragmentManager;->beginTransaction()Landroid/support/v4/app/FragmentTransaction;

    move-result-object v0

    const v1, 0x7f0903dd

    .line 144
    iget-object v2, p0, Lcom/yanhua/femv2/fragment/ConversationListDynamicFragment;->fragment:Lcom/yanhua/femv2/fragment/RongConversationListFragment;

    invoke-virtual {v0, v1, v2}, Landroid/support/v4/app/FragmentTransaction;->replace(ILandroid/support/v4/app/Fragment;)Landroid/support/v4/app/FragmentTransaction;

    .line 145
    invoke-virtual {v0}, Landroid/support/v4/app/FragmentTransaction;->commitAllowingStateLoss()I

    return-void
.end method


# virtual methods
.method public onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
    .locals 1

    .line 52
    invoke-static {}, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;

    move-result-object p3

    invoke-virtual {p3, p0}, Lorg/greenrobot/eventbus/EventBus;->register(Ljava/lang/Object;)V

    const p3, 0x7f0c0166

    const/4 v0, 0x0

    .line 53
    invoke-virtual {p1, p3, p2, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    const p2, 0x7f0903de

    .line 54
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/LinearLayout;

    iput-object p2, p0, Lcom/yanhua/femv2/fragment/ConversationListDynamicFragment;->rong_pushmessage:Landroid/widget/LinearLayout;

    .line 55
    iget-object p2, p0, Lcom/yanhua/femv2/fragment/ConversationListDynamicFragment;->rong_pushmessage:Landroid/widget/LinearLayout;

    new-instance p3, Lcom/yanhua/femv2/fragment/ConversationListDynamicFragment$1;

    invoke-direct {p3, p0}, Lcom/yanhua/femv2/fragment/ConversationListDynamicFragment$1;-><init>(Lcom/yanhua/femv2/fragment/ConversationListDynamicFragment;)V

    invoke-virtual {p2, p3}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const p2, 0x7f0903df

    .line 63
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    iput-object p2, p0, Lcom/yanhua/femv2/fragment/ConversationListDynamicFragment;->pushmsg_red_point:Landroid/view/View;

    return-object p1
.end method

.method public onDestroyView()V
    .locals 1

    .line 105
    invoke-super {p0}, Landroid/support/v4/app/Fragment;->onDestroyView()V

    .line 106
    invoke-static {}, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;

    move-result-object v0

    invoke-virtual {v0, p0}, Lorg/greenrobot/eventbus/EventBus;->unregister(Ljava/lang/Object;)V

    return-void
.end method

.method public onHiddenChanged(Z)V
    .locals 1

    if-nez p1, :cond_2

    .line 77
    invoke-static {}, Lcom/yanhua/femv2/model/tech/UserLoginManager;->getInstance()Lcom/yanhua/femv2/model/tech/UserLoginManager;

    move-result-object p1

    invoke-virtual {p1}, Lcom/yanhua/femv2/model/tech/UserLoginManager;->isLogin()Z

    move-result p1

    if-nez p1, :cond_1

    .line 78
    sget-object p1, Lio/rong/imlib/RongIMClient$ConnectionStatusListener$ConnectionStatus;->CONNECTING:Lio/rong/imlib/RongIMClient$ConnectionStatusListener$ConnectionStatus;

    .line 79
    invoke-static {}, Lio/rong/imlib/RongIMClient;->getInstance()Lio/rong/imlib/RongIMClient;

    move-result-object v0

    invoke-virtual {v0}, Lio/rong/imlib/RongIMClient;->getCurrentConnectionStatus()Lio/rong/imlib/RongIMClient$ConnectionStatusListener$ConnectionStatus;

    move-result-object v0

    if-ne p1, v0, :cond_0

    const p1, 0x7f100227

    .line 81
    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/fragment/ConversationListDynamicFragment;->getString(I)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/yanhua/femv2/fragment/ConversationListDynamicFragment;->showProcessState(Ljava/lang/String;)V

    goto :goto_0

    .line 83
    :cond_0
    invoke-virtual {p0}, Lcom/yanhua/femv2/fragment/ConversationListDynamicFragment;->getContext()Landroid/content/Context;

    move-result-object p1

    const-class v0, Lcom/yanhua/femv2/activity/tech/LoginActivity;

    invoke-static {p1, v0}, Lcom/yanhua/femv2/utils/UIHelper;->showActivity(Landroid/content/Context;Ljava/lang/Class;)V

    .line 84
    invoke-virtual {p0}, Lcom/yanhua/femv2/fragment/ConversationListDynamicFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object p1

    check-cast p1, Lcom/yanhua/femv2/activity/MainActivity;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Lcom/yanhua/femv2/activity/MainActivity;->switchFragment(I)V

    goto :goto_0

    .line 87
    :cond_1
    invoke-direct {p0}, Lcom/yanhua/femv2/fragment/ConversationListDynamicFragment;->dismissProcessState()V

    .line 88
    invoke-direct {p0}, Lcom/yanhua/femv2/fragment/ConversationListDynamicFragment;->updateView()V

    :cond_2
    :goto_0
    return-void
.end method

.method public onMainThread(Lcom/yanhua/femv2/rongcloud/module/UpdateConversationList;)V
    .locals 0
    .annotation runtime Lorg/greenrobot/eventbus/Subscribe;
        threadMode = .enum Lorg/greenrobot/eventbus/ThreadMode;->MAIN:Lorg/greenrobot/eventbus/ThreadMode;
    .end annotation

    .line 112
    :try_start_0
    invoke-direct {p0}, Lcom/yanhua/femv2/fragment/ConversationListDynamicFragment;->updateView()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 114
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    :goto_0
    return-void
.end method

.method public onResume()V
    .locals 0

    .line 70
    invoke-super {p0}, Landroid/support/v4/app/Fragment;->onResume()V

    .line 71
    invoke-direct {p0}, Lcom/yanhua/femv2/fragment/ConversationListDynamicFragment;->updateView()V

    return-void
.end method
