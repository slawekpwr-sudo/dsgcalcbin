.class public Lcom/yanhua/femv2/activity/tech/GroupListActivity;
.super Landroid/app/Activity;
.source "GroupListActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;
.implements Landroid/widget/ExpandableListView$OnChildClickListener;


# instance fields
.field private groupListView:Landroid/widget/ExpandableListView;

.field private isSelectOnly:Z

.field mAddGroupImg:Landroid/widget/ImageView;

.field mBackImg:Landroid/widget/ImageView;

.field private mGroupInfoList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/yanhua/femv2/model/tech/GroupInfo;",
            ">;"
        }
    .end annotation
.end field

.field private mGroupListAdapter:Lcom/yanhua/femv2/adapter/GroupAllListAdapter;

.field private mHandler:Landroid/os/Handler;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 35
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    .line 38
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/yanhua/femv2/activity/tech/GroupListActivity;->mGroupInfoList:Ljava/util/List;

    return-void
.end method

.method static synthetic access$000(Lcom/yanhua/femv2/activity/tech/GroupListActivity;)Ljava/util/List;
    .locals 0

    .line 35
    iget-object p0, p0, Lcom/yanhua/femv2/activity/tech/GroupListActivity;->mGroupInfoList:Ljava/util/List;

    return-object p0
.end method

.method static synthetic access$002(Lcom/yanhua/femv2/activity/tech/GroupListActivity;Ljava/util/List;)Ljava/util/List;
    .locals 0

    .line 35
    iput-object p1, p0, Lcom/yanhua/femv2/activity/tech/GroupListActivity;->mGroupInfoList:Ljava/util/List;

    return-object p1
.end method

.method static synthetic access$100(Lcom/yanhua/femv2/activity/tech/GroupListActivity;)Lcom/yanhua/femv2/adapter/GroupAllListAdapter;
    .locals 0

    .line 35
    iget-object p0, p0, Lcom/yanhua/femv2/activity/tech/GroupListActivity;->mGroupListAdapter:Lcom/yanhua/femv2/adapter/GroupAllListAdapter;

    return-object p0
.end method

.method static synthetic access$200(Lcom/yanhua/femv2/activity/tech/GroupListActivity;)Landroid/widget/ExpandableListView;
    .locals 0

    .line 35
    iget-object p0, p0, Lcom/yanhua/femv2/activity/tech/GroupListActivity;->groupListView:Landroid/widget/ExpandableListView;

    return-object p0
.end method

.method private initView()V
    .locals 2

    .line 105
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/GroupListActivity;->mBackImg:Landroid/widget/ImageView;

    invoke-virtual {v0, p0}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 106
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/GroupListActivity;->mAddGroupImg:Landroid/widget/ImageView;

    invoke-virtual {v0, p0}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v0, 0x7f0901a1

    .line 107
    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/activity/tech/GroupListActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ExpandableListView;

    iput-object v0, p0, Lcom/yanhua/femv2/activity/tech/GroupListActivity;->groupListView:Landroid/widget/ExpandableListView;

    .line 108
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/GroupListActivity;->groupListView:Landroid/widget/ExpandableListView;

    invoke-virtual {v0, p0}, Landroid/widget/ExpandableListView;->setOnChildClickListener(Landroid/widget/ExpandableListView$OnChildClickListener;)V

    .line 109
    new-instance v0, Lcom/yanhua/femv2/adapter/GroupAllListAdapter;

    invoke-direct {v0, p0}, Lcom/yanhua/femv2/adapter/GroupAllListAdapter;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/yanhua/femv2/activity/tech/GroupListActivity;->mGroupListAdapter:Lcom/yanhua/femv2/adapter/GroupAllListAdapter;

    .line 110
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/GroupListActivity;->groupListView:Landroid/widget/ExpandableListView;

    iget-object v1, p0, Lcom/yanhua/femv2/activity/tech/GroupListActivity;->mGroupListAdapter:Lcom/yanhua/femv2/adapter/GroupAllListAdapter;

    invoke-virtual {v0, v1}, Landroid/widget/ExpandableListView;->setAdapter(Landroid/widget/ExpandableListAdapter;)V

    const v0, 0x7f09004c

    .line 111
    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/activity/tech/GroupListActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    .line 112
    invoke-static {}, Lcom/yanhua/femv2/model/tech/UserLoginManager;->getInstance()Lcom/yanhua/femv2/model/tech/UserLoginManager;

    move-result-object v1

    invoke-virtual {v1}, Lcom/yanhua/femv2/model/tech/UserLoginManager;->getLoginInfo()Lcom/yanhua/femv2/model/tech/LoginInfo;

    move-result-object v1

    invoke-virtual {v1}, Lcom/yanhua/femv2/model/tech/LoginInfo;->isAdmin()Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 v1, 0x0

    goto :goto_0

    :cond_0
    const/16 v1, 0x8

    .line 111
    :goto_0
    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    return-void
.end method

.method private intoGroupConversation(ILjava/lang/String;)V
    .locals 2

    .line 165
    invoke-static {}, Lio/rong/imkit/RongIM;->getInstance()Lio/rong/imkit/RongIM;

    move-result-object v0

    sget-object v1, Lio/rong/imlib/model/Conversation$ConversationType;->GROUP:Lio/rong/imlib/model/Conversation$ConversationType;

    .line 166
    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p1

    .line 165
    invoke-virtual {v0, p0, v1, p1, p2}, Lio/rong/imkit/RongIM;->startConversation(Landroid/content/Context;Lio/rong/imlib/model/Conversation$ConversationType;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private reqGroupList()V
    .locals 1

    .line 66
    new-instance v0, Lcom/yanhua/femv2/activity/tech/GroupListActivity$1;

    invoke-direct {v0, p0}, Lcom/yanhua/femv2/activity/tech/GroupListActivity$1;-><init>(Lcom/yanhua/femv2/activity/tech/GroupListActivity;)V

    invoke-static {v0}, Lcom/yanhua/femv2/model/tech/GroupInfoManager;->getGroupList(Lcom/yanhua/femv2/model/tech/GroupInfoManager$Callback;)V

    return-void
.end method


# virtual methods
.method protected attachBaseContext(Landroid/content/Context;)V
    .locals 1

    .line 142
    invoke-static {}, Lcom/yanhua/femv2/support/LanguageChange;->getLanguage()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/yanhua/femv2/support/YhContextWrapper;->wrap(Landroid/content/Context;Ljava/lang/String;)Landroid/content/ContextWrapper;

    move-result-object p1

    invoke-super {p0, p1}, Landroid/app/Activity;->attachBaseContext(Landroid/content/Context;)V

    return-void
.end method

.method public onChildClick(Landroid/widget/ExpandableListView;Landroid/view/View;IIJ)Z
    .locals 0

    .line 147
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/GroupListActivity;->mGroupListAdapter:Lcom/yanhua/femv2/adapter/GroupAllListAdapter;

    invoke-virtual {p1, p3, p4}, Lcom/yanhua/femv2/adapter/GroupAllListAdapter;->getChild(II)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/yanhua/femv2/model/tech/GroupInfo;

    if-eqz p1, :cond_2

    .line 149
    invoke-virtual {p1}, Lcom/yanhua/femv2/model/tech/GroupInfo;->getGroupName()Ljava/lang/String;

    move-result-object p2

    .line 150
    invoke-virtual {p1}, Lcom/yanhua/femv2/model/tech/GroupInfo;->getGroupId()I

    move-result p3

    invoke-static {p3}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p3

    .line 151
    iget-boolean p4, p0, Lcom/yanhua/femv2/activity/tech/GroupListActivity;->isSelectOnly:Z

    if-nez p4, :cond_1

    .line 152
    invoke-virtual {p1}, Lcom/yanhua/femv2/model/tech/GroupInfo;->getGroupId()I

    move-result p1

    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p4

    if-eqz p4, :cond_0

    move-object p2, p3

    :cond_0
    invoke-direct {p0, p1, p2}, Lcom/yanhua/femv2/activity/tech/GroupListActivity;->intoGroupConversation(ILjava/lang/String;)V

    goto :goto_0

    .line 154
    :cond_1
    new-instance p2, Landroid/content/Intent;

    invoke-direct {p2}, Landroid/content/Intent;-><init>()V

    .line 155
    invoke-virtual {p1}, Lcom/yanhua/femv2/model/tech/GroupInfo;->getGroupId()I

    move-result p3

    invoke-static {p3}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p3

    const-string p4, "select_id_key"

    invoke-virtual {p2, p4, p3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 156
    invoke-virtual {p1}, Lcom/yanhua/femv2/model/tech/GroupInfo;->getGroupName()Ljava/lang/String;

    move-result-object p1

    const-string p3, "select_name_key"

    invoke-virtual {p2, p3, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const/4 p1, -0x1

    .line 157
    invoke-virtual {p0, p1, p2}, Lcom/yanhua/femv2/activity/tech/GroupListActivity;->setResult(ILandroid/content/Intent;)V

    .line 158
    invoke-virtual {p0}, Lcom/yanhua/femv2/activity/tech/GroupListActivity;->finish()V

    :cond_2
    :goto_0
    const/4 p1, 0x1

    return p1
.end method

.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 123
    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result p1

    const v0, 0x7f09004c

    if-eq p1, v0, :cond_1

    const v0, 0x7f09041e

    if-eq p1, v0, :cond_0

    goto :goto_0

    .line 125
    :cond_0
    invoke-virtual {p0}, Lcom/yanhua/femv2/activity/tech/GroupListActivity;->finish()V

    goto :goto_0

    .line 128
    :cond_1
    new-instance p1, Landroid/content/Intent;

    const-class v0, Lcom/yanhua/femv2/activity/tech/CreateGroupMemberActivity;

    invoke-direct {p1, p0, v0}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 129
    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/activity/tech/GroupListActivity;->startActivity(Landroid/content/Intent;)V

    :goto_0
    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 2

    .line 49
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 50
    new-instance p1, Landroid/os/Handler;

    invoke-virtual {p0}, Lcom/yanhua/femv2/activity/tech/GroupListActivity;->getMainLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-direct {p1, v0}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object p1, p0, Lcom/yanhua/femv2/activity/tech/GroupListActivity;->mHandler:Landroid/os/Handler;

    const p1, 0x7f0c0039

    .line 51
    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/activity/tech/GroupListActivity;->setContentView(I)V

    .line 52
    invoke-static {p0}, Lbutterknife/ButterKnife;->bind(Landroid/app/Activity;)Lbutterknife/Unbinder;

    .line 53
    invoke-direct {p0}, Lcom/yanhua/femv2/activity/tech/GroupListActivity;->initView()V

    .line 54
    invoke-virtual {p0}, Lcom/yanhua/femv2/activity/tech/GroupListActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    const/4 v0, 0x0

    const-string v1, "activity_type_key"

    invoke-virtual {p1, v1, v0}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result p1

    iput-boolean p1, p0, Lcom/yanhua/femv2/activity/tech/GroupListActivity;->isSelectOnly:Z

    .line 55
    iget-boolean p1, p0, Lcom/yanhua/femv2/activity/tech/GroupListActivity;->isSelectOnly:Z

    if-eqz p1, :cond_0

    .line 56
    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/activity/tech/GroupListActivity;->setResult(I)V

    :cond_0
    return-void
.end method

.method protected onDestroy()V
    .locals 0

    .line 137
    invoke-super {p0}, Landroid/app/Activity;->onDestroy()V

    return-void
.end method

.method protected onResume()V
    .locals 0

    .line 61
    invoke-super {p0}, Landroid/app/Activity;->onResume()V

    .line 62
    invoke-direct {p0}, Lcom/yanhua/femv2/activity/tech/GroupListActivity;->reqGroupList()V

    return-void
.end method

.method public updateGroupList(Ljava/util/List;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/yanhua/femv2/model/tech/GroupInfo;",
            ">;)V"
        }
    .end annotation

    if-eqz p1, :cond_1

    const/4 v0, 0x0

    .line 84
    :goto_0
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_1

    .line 85
    invoke-interface {p1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/yanhua/femv2/model/tech/GroupInfo;

    invoke-virtual {v1}, Lcom/yanhua/femv2/model/tech/GroupInfo;->getGroupId()I

    move-result v1

    const v2, 0x5f5e100

    if-le v1, v2, :cond_0

    add-int/lit8 v1, v0, -0x1

    .line 86
    invoke-interface {p1, v0}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    move v0, v1

    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 89
    :cond_1
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/GroupListActivity;->mHandler:Landroid/os/Handler;

    new-instance v1, Lcom/yanhua/femv2/activity/tech/GroupListActivity$2;

    invoke-direct {v1, p0, p1}, Lcom/yanhua/femv2/activity/tech/GroupListActivity$2;-><init>(Lcom/yanhua/femv2/activity/tech/GroupListActivity;Ljava/util/List;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method
