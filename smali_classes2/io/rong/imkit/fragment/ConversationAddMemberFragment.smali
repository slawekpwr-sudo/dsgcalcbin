.class public Lio/rong/imkit/fragment/ConversationAddMemberFragment;
.super Lio/rong/imkit/fragment/BaseFragment;
.source "ConversationAddMemberFragment.java"

# interfaces
.implements Landroid/widget/AdapterView$OnItemClickListener;
.implements Lio/rong/imkit/widget/adapter/ConversationAddMemberAdapter$OnDeleteIconListener;


# static fields
.field static final PREPARE_LIST:I = 0x1

.field static final REMOVE_ITEM:I = 0x2

.field static final SHOW_TOAST:I = 0x3


# instance fields
.field private mAdapter:Lio/rong/imkit/widget/adapter/ConversationAddMemberAdapter;

.field private mConversationType:Lio/rong/imlib/model/Conversation$ConversationType;

.field private mGridList:Landroid/widget/GridView;

.field private mIdList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private mMembers:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lio/rong/imlib/model/UserInfo;",
            ">;"
        }
    .end annotation
.end field

.field private mTargetId:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 27
    invoke-direct {p0}, Lio/rong/imkit/fragment/BaseFragment;-><init>()V

    .line 35
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lio/rong/imkit/fragment/ConversationAddMemberFragment;->mIdList:Ljava/util/List;

    .line 36
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lio/rong/imkit/fragment/ConversationAddMemberFragment;->mMembers:Ljava/util/ArrayList;

    return-void
.end method

.method static synthetic access$000(Lio/rong/imkit/fragment/ConversationAddMemberFragment;)Lio/rong/imkit/widget/adapter/ConversationAddMemberAdapter;
    .locals 0

    .line 27
    iget-object p0, p0, Lio/rong/imkit/fragment/ConversationAddMemberFragment;->mAdapter:Lio/rong/imkit/widget/adapter/ConversationAddMemberAdapter;

    return-object p0
.end method

.method static synthetic access$100(Lio/rong/imkit/fragment/ConversationAddMemberFragment;)Lio/rong/imlib/model/Conversation$ConversationType;
    .locals 0

    .line 27
    iget-object p0, p0, Lio/rong/imkit/fragment/ConversationAddMemberFragment;->mConversationType:Lio/rong/imlib/model/Conversation$ConversationType;

    return-object p0
.end method

.method static synthetic access$200(Lio/rong/imkit/fragment/ConversationAddMemberFragment;)Ljava/util/List;
    .locals 0

    .line 27
    iget-object p0, p0, Lio/rong/imkit/fragment/ConversationAddMemberFragment;->mIdList:Ljava/util/List;

    return-object p0
.end method

.method static synthetic access$202(Lio/rong/imkit/fragment/ConversationAddMemberFragment;Ljava/util/List;)Ljava/util/List;
    .locals 0

    .line 27
    iput-object p1, p0, Lio/rong/imkit/fragment/ConversationAddMemberFragment;->mIdList:Ljava/util/List;

    return-object p1
.end method

.method private initData()V
    .locals 3

    .line 101
    iget-object v0, p0, Lio/rong/imkit/fragment/ConversationAddMemberFragment;->mConversationType:Lio/rong/imlib/model/Conversation$ConversationType;

    sget-object v1, Lio/rong/imlib/model/Conversation$ConversationType;->DISCUSSION:Lio/rong/imlib/model/Conversation$ConversationType;

    invoke-virtual {v0, v1}, Lio/rong/imlib/model/Conversation$ConversationType;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 102
    invoke-static {}, Lio/rong/imkit/RongIM;->getInstance()Lio/rong/imkit/RongIM;

    move-result-object v0

    iget-object v1, p0, Lio/rong/imkit/fragment/ConversationAddMemberFragment;->mTargetId:Ljava/lang/String;

    new-instance v2, Lio/rong/imkit/fragment/ConversationAddMemberFragment$2;

    invoke-direct {v2, p0}, Lio/rong/imkit/fragment/ConversationAddMemberFragment$2;-><init>(Lio/rong/imkit/fragment/ConversationAddMemberFragment;)V

    invoke-virtual {v0, v1, v2}, Lio/rong/imkit/RongIM;->getDiscussion(Ljava/lang/String;Lio/rong/imlib/RongIMClient$ResultCallback;)V

    goto :goto_0

    .line 118
    :cond_0
    iget-object v0, p0, Lio/rong/imkit/fragment/ConversationAddMemberFragment;->mConversationType:Lio/rong/imlib/model/Conversation$ConversationType;

    sget-object v1, Lio/rong/imlib/model/Conversation$ConversationType;->PRIVATE:Lio/rong/imlib/model/Conversation$ConversationType;

    invoke-virtual {v0, v1}, Lio/rong/imlib/model/Conversation$ConversationType;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 119
    iget-object v0, p0, Lio/rong/imkit/fragment/ConversationAddMemberFragment;->mIdList:Ljava/util/List;

    iget-object v1, p0, Lio/rong/imkit/fragment/ConversationAddMemberFragment;->mTargetId:Ljava/lang/String;

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 120
    new-instance v0, Landroid/os/Message;

    invoke-direct {v0}, Landroid/os/Message;-><init>()V

    const/4 v1, 0x1

    .line 121
    iput v1, v0, Landroid/os/Message;->what:I

    .line 122
    iget-object v1, p0, Lio/rong/imkit/fragment/ConversationAddMemberFragment;->mIdList:Ljava/util/List;

    iput-object v1, v0, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 123
    invoke-virtual {p0}, Lio/rong/imkit/fragment/ConversationAddMemberFragment;->getHandler()Landroid/os/Handler;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    :cond_1
    :goto_0
    return-void
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)Z
    .locals 6

    .line 179
    iget v0, p1, Landroid/os/Message;->what:I

    const/4 v1, 0x1

    if-eq v0, v1, :cond_1

    const/4 v2, 0x2

    if-eq v0, v2, :cond_0

    goto/16 :goto_2

    .line 209
    :cond_0
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    .line 210
    iget-object v0, p0, Lio/rong/imkit/fragment/ConversationAddMemberFragment;->mAdapter:Lio/rong/imkit/widget/adapter/ConversationAddMemberAdapter;

    invoke-virtual {v0, p1}, Lio/rong/imkit/widget/adapter/ConversationAddMemberAdapter;->remove(I)V

    .line 211
    iget-object p1, p0, Lio/rong/imkit/fragment/ConversationAddMemberFragment;->mAdapter:Lio/rong/imkit/widget/adapter/ConversationAddMemberAdapter;

    invoke-virtual {p1}, Lio/rong/imkit/widget/adapter/ConversationAddMemberAdapter;->notifyDataSetChanged()V

    goto/16 :goto_2

    .line 181
    :cond_1
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Ljava/util/List;

    const/4 v0, 0x0

    .line 183
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    const/4 v3, 0x0

    if-eqz v2, :cond_3

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    const/16 v4, 0x32

    if-ge v0, v4, :cond_3

    .line 185
    invoke-static {}, Lio/rong/imkit/userInfoCache/RongUserInfoManager;->getInstance()Lio/rong/imkit/userInfoCache/RongUserInfoManager;

    move-result-object v4

    invoke-virtual {v4, v2}, Lio/rong/imkit/userInfoCache/RongUserInfoManager;->getUserInfo(Ljava/lang/String;)Lio/rong/imlib/model/UserInfo;

    move-result-object v4

    if-nez v4, :cond_2

    .line 187
    iget-object v4, p0, Lio/rong/imkit/fragment/ConversationAddMemberFragment;->mMembers:Ljava/util/ArrayList;

    new-instance v5, Lio/rong/imlib/model/UserInfo;

    invoke-direct {v5, v2, v3, v3}, Lio/rong/imlib/model/UserInfo;-><init>(Ljava/lang/String;Ljava/lang/String;Landroid/net/Uri;)V

    invoke-virtual {v4, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 189
    :cond_2
    iget-object v2, p0, Lio/rong/imkit/fragment/ConversationAddMemberFragment;->mMembers:Ljava/util/ArrayList;

    invoke-virtual {v2, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :goto_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 196
    :cond_3
    new-instance p1, Lio/rong/imlib/model/UserInfo;

    const-string v0, "RongAddBtn"

    invoke-direct {p1, v0, v3, v3}, Lio/rong/imlib/model/UserInfo;-><init>(Ljava/lang/String;Ljava/lang/String;Landroid/net/Uri;)V

    .line 197
    iget-object v0, p0, Lio/rong/imkit/fragment/ConversationAddMemberFragment;->mMembers:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 199
    invoke-static {}, Lio/rong/imkit/RongIM;->getInstance()Lio/rong/imkit/RongIM;

    move-result-object p1

    invoke-virtual {p1}, Lio/rong/imkit/RongIM;->getCurrentUserId()Ljava/lang/String;

    move-result-object p1

    .line 200
    iget-object v0, p0, Lio/rong/imkit/fragment/ConversationAddMemberFragment;->mAdapter:Lio/rong/imkit/widget/adapter/ConversationAddMemberAdapter;

    invoke-virtual {v0}, Lio/rong/imkit/widget/adapter/ConversationAddMemberAdapter;->getCreatorId()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_4

    iget-object v0, p0, Lio/rong/imkit/fragment/ConversationAddMemberFragment;->mConversationType:Lio/rong/imlib/model/Conversation$ConversationType;

    sget-object v2, Lio/rong/imlib/model/Conversation$ConversationType;->DISCUSSION:Lio/rong/imlib/model/Conversation$ConversationType;

    invoke-virtual {v0, v2}, Lio/rong/imlib/model/Conversation$ConversationType;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4

    iget-object v0, p0, Lio/rong/imkit/fragment/ConversationAddMemberFragment;->mAdapter:Lio/rong/imkit/widget/adapter/ConversationAddMemberAdapter;

    invoke-virtual {v0}, Lio/rong/imkit/widget/adapter/ConversationAddMemberAdapter;->getCreatorId()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_4

    .line 201
    new-instance p1, Lio/rong/imlib/model/UserInfo;

    const-string v0, "RongDelBtn"

    invoke-direct {p1, v0, v3, v3}, Lio/rong/imlib/model/UserInfo;-><init>(Ljava/lang/String;Ljava/lang/String;Landroid/net/Uri;)V

    .line 202
    iget-object v0, p0, Lio/rong/imkit/fragment/ConversationAddMemberFragment;->mMembers:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 205
    :cond_4
    iget-object p1, p0, Lio/rong/imkit/fragment/ConversationAddMemberFragment;->mAdapter:Lio/rong/imkit/widget/adapter/ConversationAddMemberAdapter;

    iget-object v0, p0, Lio/rong/imkit/fragment/ConversationAddMemberFragment;->mMembers:Ljava/util/ArrayList;

    invoke-virtual {p1, v0}, Lio/rong/imkit/widget/adapter/ConversationAddMemberAdapter;->addCollection(Ljava/util/Collection;)V

    .line 206
    iget-object p1, p0, Lio/rong/imkit/fragment/ConversationAddMemberFragment;->mAdapter:Lio/rong/imkit/widget/adapter/ConversationAddMemberAdapter;

    invoke-virtual {p1}, Lio/rong/imkit/widget/adapter/ConversationAddMemberAdapter;->notifyDataSetChanged()V

    :goto_2
    return v1
.end method

.method public onBackPressed()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .locals 2

    .line 42
    invoke-super {p0, p1}, Lio/rong/imkit/fragment/BaseFragment;->onCreate(Landroid/os/Bundle;)V

    .line 45
    invoke-static {}, Lio/rong/imkit/RongContext;->getInstance()Lio/rong/imkit/RongContext;

    move-result-object p1

    invoke-virtual {p1}, Lio/rong/imkit/RongContext;->getEventBus()Lio/rong/eventbus/EventBus;

    move-result-object p1

    invoke-virtual {p1, p0}, Lio/rong/eventbus/EventBus;->register(Ljava/lang/Object;)V

    .line 47
    invoke-virtual {p0}, Lio/rong/imkit/fragment/ConversationAddMemberFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 49
    invoke-virtual {p0}, Lio/rong/imkit/fragment/ConversationAddMemberFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object p1

    invoke-virtual {p1}, Landroid/support/v4/app/FragmentActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    .line 51
    invoke-virtual {p1}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 54
    invoke-virtual {p1}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object v0

    invoke-virtual {v0}, Landroid/net/Uri;->getLastPathSegment()Ljava/lang/String;

    move-result-object v0

    sget-object v1, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v0, v1}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lio/rong/imlib/model/Conversation$ConversationType;->valueOf(Ljava/lang/String;)Lio/rong/imlib/model/Conversation$ConversationType;

    move-result-object v0

    iput-object v0, p0, Lio/rong/imkit/fragment/ConversationAddMemberFragment;->mConversationType:Lio/rong/imlib/model/Conversation$ConversationType;

    .line 56
    invoke-virtual {p1}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object p1

    const-string v0, "targetId"

    invoke-virtual {p1, v0}, Landroid/net/Uri;->getQueryParameter(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lio/rong/imkit/fragment/ConversationAddMemberFragment;->mTargetId:Ljava/lang/String;

    .line 59
    :cond_0
    new-instance p1, Lio/rong/imkit/widget/adapter/ConversationAddMemberAdapter;

    invoke-virtual {p0}, Lio/rong/imkit/fragment/ConversationAddMemberFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v0

    invoke-direct {p1, v0}, Lio/rong/imkit/widget/adapter/ConversationAddMemberAdapter;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Lio/rong/imkit/fragment/ConversationAddMemberFragment;->mAdapter:Lio/rong/imkit/widget/adapter/ConversationAddMemberAdapter;

    .line 60
    iget-object p1, p0, Lio/rong/imkit/fragment/ConversationAddMemberFragment;->mAdapter:Lio/rong/imkit/widget/adapter/ConversationAddMemberAdapter;

    invoke-virtual {p1, p0}, Lio/rong/imkit/widget/adapter/ConversationAddMemberAdapter;->setDeleteIconListener(Lio/rong/imkit/widget/adapter/ConversationAddMemberAdapter$OnDeleteIconListener;)V

    .line 61
    invoke-direct {p0}, Lio/rong/imkit/fragment/ConversationAddMemberFragment;->initData()V

    return-void
.end method

.method public onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
    .locals 0

    .line 66
    sget p2, Lio/rong/imkit/R$layout;->rc_fr_conversation_member_list:I

    const/4 p3, 0x0

    invoke-virtual {p1, p2, p3}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p1

    .line 67
    sget p2, Lio/rong/imkit/R$id;->rc_list:I

    invoke-virtual {p0, p1, p2}, Lio/rong/imkit/fragment/ConversationAddMemberFragment;->findViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/GridView;

    iput-object p2, p0, Lio/rong/imkit/fragment/ConversationAddMemberFragment;->mGridList:Landroid/widget/GridView;

    return-object p1
.end method

.method public onDeleteIconClick(Landroid/view/View;I)V
    .locals 3

    .line 160
    iget-object p1, p0, Lio/rong/imkit/fragment/ConversationAddMemberFragment;->mAdapter:Lio/rong/imkit/widget/adapter/ConversationAddMemberAdapter;

    invoke-virtual {p1, p2}, Lio/rong/imkit/widget/adapter/ConversationAddMemberAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lio/rong/imlib/model/UserInfo;

    .line 161
    invoke-static {}, Lio/rong/imkit/RongIM;->getInstance()Lio/rong/imkit/RongIM;

    move-result-object v0

    iget-object v1, p0, Lio/rong/imkit/fragment/ConversationAddMemberFragment;->mTargetId:Ljava/lang/String;

    invoke-virtual {p1}, Lio/rong/imlib/model/UserInfo;->getUserId()Ljava/lang/String;

    move-result-object p1

    new-instance v2, Lio/rong/imkit/fragment/ConversationAddMemberFragment$3;

    invoke-direct {v2, p0, p2}, Lio/rong/imkit/fragment/ConversationAddMemberFragment$3;-><init>(Lio/rong/imkit/fragment/ConversationAddMemberFragment;I)V

    invoke-virtual {v0, v1, p1, v2}, Lio/rong/imkit/RongIM;->removeMemberFromDiscussion(Ljava/lang/String;Ljava/lang/String;Lio/rong/imlib/RongIMClient$OperationCallback;)V

    return-void
.end method

.method public onEventMainThread(Lio/rong/imlib/model/UserInfo;)V
    .locals 5

    .line 129
    iget-object v0, p0, Lio/rong/imkit/fragment/ConversationAddMemberFragment;->mAdapter:Lio/rong/imkit/widget/adapter/ConversationAddMemberAdapter;

    invoke-virtual {v0}, Lio/rong/imkit/widget/adapter/ConversationAddMemberAdapter;->getCount()I

    move-result v0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_1

    .line 132
    iget-object v2, p0, Lio/rong/imkit/fragment/ConversationAddMemberFragment;->mAdapter:Lio/rong/imkit/widget/adapter/ConversationAddMemberAdapter;

    invoke-virtual {v2, v1}, Lio/rong/imkit/widget/adapter/ConversationAddMemberAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lio/rong/imlib/model/UserInfo;

    .line 133
    invoke-virtual {p1}, Lio/rong/imlib/model/UserInfo;->getUserId()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2}, Lio/rong/imlib/model/UserInfo;->getUserId()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    .line 134
    invoke-virtual {p1}, Lio/rong/imlib/model/UserInfo;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Lio/rong/imlib/model/UserInfo;->setName(Ljava/lang/String;)V

    .line 135
    invoke-virtual {p1}, Lio/rong/imlib/model/UserInfo;->getPortraitUri()Landroid/net/Uri;

    move-result-object v3

    invoke-virtual {v2, v3}, Lio/rong/imlib/model/UserInfo;->setPortraitUri(Landroid/net/Uri;)V

    .line 136
    iget-object v2, p0, Lio/rong/imkit/fragment/ConversationAddMemberFragment;->mAdapter:Lio/rong/imkit/widget/adapter/ConversationAddMemberAdapter;

    iget-object v3, p0, Lio/rong/imkit/fragment/ConversationAddMemberFragment;->mGridList:Landroid/widget/GridView;

    invoke-virtual {v3}, Landroid/widget/GridView;->getFirstVisiblePosition()I

    move-result v4

    sub-int v4, v1, v4

    invoke-virtual {v3, v4}, Landroid/widget/GridView;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    iget-object v4, p0, Lio/rong/imkit/fragment/ConversationAddMemberFragment;->mGridList:Landroid/widget/GridView;

    invoke-virtual {v2, v1, v3, v4}, Lio/rong/imkit/widget/adapter/ConversationAddMemberAdapter;->getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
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

    .line 143
    iget-object p1, p0, Lio/rong/imkit/fragment/ConversationAddMemberFragment;->mAdapter:Lio/rong/imkit/widget/adapter/ConversationAddMemberAdapter;

    invoke-virtual {p1, p3}, Lio/rong/imkit/widget/adapter/ConversationAddMemberAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lio/rong/imlib/model/UserInfo;

    .line 144
    invoke-virtual {p1}, Lio/rong/imlib/model/UserInfo;->getUserId()Ljava/lang/String;

    move-result-object p2

    const-string p3, "RongDelBtn"

    invoke-virtual {p2, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_0

    .line 145
    iget-object p1, p0, Lio/rong/imkit/fragment/ConversationAddMemberFragment;->mAdapter:Lio/rong/imkit/widget/adapter/ConversationAddMemberAdapter;

    const/4 p2, 0x1

    invoke-virtual {p1, p2}, Lio/rong/imkit/widget/adapter/ConversationAddMemberAdapter;->setDeleteState(Z)V

    .line 146
    iget-object p1, p0, Lio/rong/imkit/fragment/ConversationAddMemberFragment;->mAdapter:Lio/rong/imkit/widget/adapter/ConversationAddMemberAdapter;

    invoke-virtual {p1}, Lio/rong/imkit/widget/adapter/ConversationAddMemberAdapter;->getCount()I

    move-result p1

    .line 147
    iget-object p2, p0, Lio/rong/imkit/fragment/ConversationAddMemberFragment;->mAdapter:Lio/rong/imkit/widget/adapter/ConversationAddMemberAdapter;

    add-int/lit8 p3, p1, -0x1

    invoke-virtual {p2, p3}, Lio/rong/imkit/widget/adapter/ConversationAddMemberAdapter;->remove(I)V

    .line 148
    iget-object p2, p0, Lio/rong/imkit/fragment/ConversationAddMemberFragment;->mAdapter:Lio/rong/imkit/widget/adapter/ConversationAddMemberAdapter;

    add-int/lit8 p1, p1, -0x2

    invoke-virtual {p2, p1}, Lio/rong/imkit/widget/adapter/ConversationAddMemberAdapter;->remove(I)V

    .line 149
    iget-object p1, p0, Lio/rong/imkit/fragment/ConversationAddMemberFragment;->mAdapter:Lio/rong/imkit/widget/adapter/ConversationAddMemberAdapter;

    invoke-virtual {p1}, Lio/rong/imkit/widget/adapter/ConversationAddMemberAdapter;->notifyDataSetChanged()V

    goto :goto_0

    .line 150
    :cond_0
    invoke-virtual {p1}, Lio/rong/imlib/model/UserInfo;->getUserId()Ljava/lang/String;

    move-result-object p1

    const-string p2, "RongAddBtn"

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_2

    .line 151
    invoke-static {}, Lio/rong/imkit/RongContext;->getInstance()Lio/rong/imkit/RongContext;

    move-result-object p1

    invoke-virtual {p1}, Lio/rong/imkit/RongContext;->getMemberSelectListener()Lio/rong/imkit/RongIM$OnSelectMemberListener;

    move-result-object p1

    if-eqz p1, :cond_1

    .line 154
    invoke-static {}, Lio/rong/imkit/RongContext;->getInstance()Lio/rong/imkit/RongContext;

    move-result-object p1

    invoke-virtual {p1}, Lio/rong/imkit/RongContext;->getMemberSelectListener()Lio/rong/imkit/RongIM$OnSelectMemberListener;

    move-result-object p1

    invoke-virtual {p0}, Lio/rong/imkit/fragment/ConversationAddMemberFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object p2

    iget-object p3, p0, Lio/rong/imkit/fragment/ConversationAddMemberFragment;->mConversationType:Lio/rong/imlib/model/Conversation$ConversationType;

    iget-object p4, p0, Lio/rong/imkit/fragment/ConversationAddMemberFragment;->mTargetId:Ljava/lang/String;

    invoke-interface {p1, p2, p3, p4}, Lio/rong/imkit/RongIM$OnSelectMemberListener;->startSelectMember(Landroid/content/Context;Lio/rong/imlib/model/Conversation$ConversationType;Ljava/lang/String;)V

    goto :goto_0

    .line 152
    :cond_1
    new-instance p1, Ljava/lang/ExceptionInInitializerError;

    const-string p2, "The OnMemberSelectListener hasn\'t been set!"

    invoke-direct {p1, p2}, Ljava/lang/ExceptionInInitializerError;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_2
    :goto_0
    return-void
.end method

.method public onRestoreUI()V
    .locals 0

    .line 226
    invoke-direct {p0}, Lio/rong/imkit/fragment/ConversationAddMemberFragment;->initData()V

    return-void
.end method

.method public onViewCreated(Landroid/view/View;Landroid/os/Bundle;)V
    .locals 0

    .line 72
    invoke-super {p0, p1, p2}, Lio/rong/imkit/fragment/BaseFragment;->onViewCreated(Landroid/view/View;Landroid/os/Bundle;)V

    .line 73
    iget-object p1, p0, Lio/rong/imkit/fragment/ConversationAddMemberFragment;->mGridList:Landroid/widget/GridView;

    iget-object p2, p0, Lio/rong/imkit/fragment/ConversationAddMemberFragment;->mAdapter:Lio/rong/imkit/widget/adapter/ConversationAddMemberAdapter;

    invoke-virtual {p1, p2}, Landroid/widget/GridView;->setAdapter(Landroid/widget/ListAdapter;)V

    .line 74
    iget-object p1, p0, Lio/rong/imkit/fragment/ConversationAddMemberFragment;->mGridList:Landroid/widget/GridView;

    invoke-virtual {p1, p0}, Landroid/widget/GridView;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V

    .line 76
    iget-object p1, p0, Lio/rong/imkit/fragment/ConversationAddMemberFragment;->mGridList:Landroid/widget/GridView;

    new-instance p2, Lio/rong/imkit/fragment/ConversationAddMemberFragment$1;

    invoke-direct {p2, p0}, Lio/rong/imkit/fragment/ConversationAddMemberFragment$1;-><init>(Lio/rong/imkit/fragment/ConversationAddMemberFragment;)V

    invoke-virtual {p1, p2}, Landroid/widget/GridView;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    return-void
.end method
