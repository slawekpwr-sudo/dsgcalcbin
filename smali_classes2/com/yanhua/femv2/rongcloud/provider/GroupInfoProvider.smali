.class public Lcom/yanhua/femv2/rongcloud/provider/GroupInfoProvider;
.super Ljava/lang/Object;
.source "GroupInfoProvider.java"

# interfaces
.implements Lio/rong/imkit/RongIM$GroupInfoProvider;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 42
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getGroupInfo(Ljava/lang/String;)Lio/rong/imlib/model/Group;
    .locals 5

    const/4 v0, 0x0

    if-eqz p1, :cond_7

    .line 45
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    const v2, 0x5f5e100

    if-le v1, v2, :cond_7

    .line 46
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    if-eq v1, v2, :cond_6

    .line 47
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    const v3, 0xbebc200

    if-ne v1, v3, :cond_0

    goto :goto_3

    .line 49
    :cond_0
    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1

    if-le v1, v2, :cond_1

    if-ge v1, v3, :cond_1

    const/4 v3, 0x1

    goto :goto_0

    :cond_1
    const/4 v3, 0x0

    .line 54
    :goto_0
    invoke-static {}, Lcom/yanhua/femv2/model/tech/UserLoginManager;->getInstance()Lcom/yanhua/femv2/model/tech/UserLoginManager;

    move-result-object v4

    invoke-virtual {v4}, Lcom/yanhua/femv2/model/tech/UserLoginManager;->getLoginInfo()Lcom/yanhua/femv2/model/tech/LoginInfo;

    move-result-object v4

    if-eqz v4, :cond_4

    .line 56
    invoke-virtual {v4}, Lcom/yanhua/femv2/model/tech/LoginInfo;->isUser()Z

    move-result v4

    if-eqz v4, :cond_4

    .line 57
    sget-object v1, Lcom/yanhua/femv2/common/AppContext;->mainActivity:Landroid/app/Activity;

    if-eqz v1, :cond_2

    sget-object v1, Lcom/yanhua/femv2/common/AppContext;->mainActivity:Landroid/app/Activity;

    goto :goto_1

    :cond_2
    invoke-static {}, Lcom/yanhua/femv2/common/AppContext;->getInstance()Lcom/yanhua/femv2/common/AppContext;

    move-result-object v1

    :goto_1
    if-eqz v3, :cond_3

    const v2, 0x7f100435

    goto :goto_2

    :cond_3
    const v2, 0x7f100546

    .line 58
    :goto_2
    invoke-virtual {v1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    .line 59
    new-instance v2, Lio/rong/imlib/model/Group;

    invoke-direct {v2, p1, v1, v0}, Lio/rong/imlib/model/Group;-><init>(Ljava/lang/String;Ljava/lang/String;Landroid/net/Uri;)V

    return-object v2

    .line 62
    :cond_4
    rem-int/2addr v1, v2

    .line 63
    invoke-static {v1}, Lcom/yanhua/femv2/model/tech/UserInfoManager;->getUserBaseInfo(I)Lcom/yanhua/femv2/model/tech/UserInfo;

    move-result-object v1

    if-nez v1, :cond_5

    return-object v0

    .line 67
    :cond_5
    invoke-virtual {v1}, Lcom/yanhua/femv2/model/tech/UserInfo;->getNickName()Ljava/lang/String;

    move-result-object v0

    .line 68
    invoke-static {}, Lcom/yanhua/rong_yun_server/RongYunServer;->getInstance()Lcom/yanhua/rong_yun_server/RongYunServer;

    move-result-object v2

    invoke-virtual {v1}, Lcom/yanhua/femv2/model/tech/UserInfo;->getAvatar()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Lcom/yanhua/rong_yun_server/RongYunServer;->getAvatarUrl(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    .line 92
    new-instance v2, Lio/rong/imlib/model/Group;

    invoke-direct {v2, p1, v0, v1}, Lio/rong/imlib/model/Group;-><init>(Ljava/lang/String;Ljava/lang/String;Landroid/net/Uri;)V

    return-object v2

    :cond_6
    :goto_3
    return-object v0

    .line 94
    :cond_7
    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1

    invoke-static {v1}, Lcom/yanhua/femv2/model/tech/GroupInfoManager;->getGroupInfo(I)Lcom/yanhua/femv2/model/tech/GroupInfo;

    move-result-object v1

    if-nez v1, :cond_8

    .line 97
    invoke-static {}, Lio/rong/imlib/RongIMClient;->getInstance()Lio/rong/imlib/RongIMClient;

    move-result-object v1

    sget-object v2, Lio/rong/imlib/model/Conversation$ConversationType;->GROUP:Lio/rong/imlib/model/Conversation$ConversationType;

    invoke-virtual {v1, v2, p1, v0}, Lio/rong/imlib/RongIMClient;->removeConversation(Lio/rong/imlib/model/Conversation$ConversationType;Ljava/lang/String;Lio/rong/imlib/RongIMClient$ResultCallback;)V

    .line 98
    invoke-static {}, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;

    move-result-object p1

    new-instance v1, Lcom/yanhua/femv2/rongcloud/module/UpdateConversationList;

    invoke-direct {v1}, Lcom/yanhua/femv2/rongcloud/module/UpdateConversationList;-><init>()V

    invoke-virtual {p1, v1}, Lorg/greenrobot/eventbus/EventBus;->post(Ljava/lang/Object;)V

    return-object v0

    .line 101
    :cond_8
    new-instance v0, Lio/rong/imlib/model/Group;

    invoke-virtual {v1}, Lcom/yanhua/femv2/model/tech/GroupInfo;->getGroupName()Ljava/lang/String;

    move-result-object v2

    invoke-static {}, Lcom/yanhua/rong_yun_server/RongYunServer;->getInstance()Lcom/yanhua/rong_yun_server/RongYunServer;

    move-result-object v3

    .line 102
    invoke-virtual {v1}, Lcom/yanhua/femv2/model/tech/GroupInfo;->getAvatar()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v3, v1}, Lcom/yanhua/rong_yun_server/RongYunServer;->getAvatarUrl(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 101
    invoke-static {v1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    invoke-direct {v0, p1, v2, v1}, Lio/rong/imlib/model/Group;-><init>(Ljava/lang/String;Ljava/lang/String;Landroid/net/Uri;)V

    return-object v0
.end method
