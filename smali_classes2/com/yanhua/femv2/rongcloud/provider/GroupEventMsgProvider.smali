.class public Lcom/yanhua/femv2/rongcloud/provider/GroupEventMsgProvider;
.super Lio/rong/imkit/widget/provider/IContainerItemProvider$MessageProvider;
.source "GroupEventMsgProvider.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/yanhua/femv2/rongcloud/provider/GroupEventMsgProvider$ViewHolder;
    }
.end annotation

.annotation runtime Lio/rong/imkit/model/ProviderTag;
    centerInHorizontal = true
    messageContent = Lcom/yanhua/femv2/rongcloud/message/GroupMemberEventMessage;
    showPortrait = false
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String;


# instance fields
.field private context:Landroid/content/Context;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 28
    const-class v0, Lcom/yanhua/femv2/rongcloud/provider/GroupEventMsgProvider;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/yanhua/femv2/rongcloud/provider/GroupEventMsgProvider;->TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 31
    invoke-direct {p0}, Lio/rong/imkit/widget/provider/IContainerItemProvider$MessageProvider;-><init>()V

    return-void
.end method

.method private getEventMsgToShow(Landroid/content/Context;Lcom/yanhua/femv2/rongcloud/message/GroupMemberEventMessage;)Ljava/lang/String;
    .locals 11

    const-string v0, ""

    .line 111
    :try_start_0
    invoke-virtual {p2}, Lcom/yanhua/femv2/rongcloud/message/GroupMemberEventMessage;->getUserName()Ljava/lang/String;

    move-result-object v1

    .line 112
    invoke-virtual {p2}, Lcom/yanhua/femv2/rongcloud/message/GroupMemberEventMessage;->getAdminName()Ljava/lang/String;

    move-result-object v2

    if-eqz p1, :cond_0

    goto :goto_0

    .line 113
    :cond_0
    sget-object p1, Lcom/yanhua/femv2/common/AppContext;->mainActivity:Landroid/app/Activity;

    .line 114
    :goto_0
    invoke-virtual {p2}, Lcom/yanhua/femv2/rongcloud/message/GroupMemberEventMessage;->getMsgType()Ljava/lang/String;

    move-result-object p2

    const/4 v3, -0x1

    invoke-virtual {p2}, Ljava/lang/String;->hashCode()I

    move-result v4

    const/4 v5, 0x5

    const/4 v6, 0x4

    const/4 v7, 0x3

    const/4 v8, 0x0

    const/4 v9, 0x2

    const/4 v10, 0x1

    sparse-switch v4, :sswitch_data_0

    goto :goto_1

    :sswitch_0
    const-string v4, "LiftBanGroupMember"

    invoke-virtual {p2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_1

    const/4 v3, 0x1

    goto :goto_1

    :sswitch_1
    const-string v4, "BanGroupMember"

    invoke-virtual {p2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_1

    const/4 v3, 0x0

    goto :goto_1

    :sswitch_2
    const-string v4, "LiftConfinedGroupMember"

    invoke-virtual {p2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_1

    const/4 v3, 0x3

    goto :goto_1

    :sswitch_3
    const-string v4, "ConfinedGroupMember"

    invoke-virtual {p2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_1

    const/4 v3, 0x2

    goto :goto_1

    :sswitch_4
    const-string v4, "AddGroupMember"

    invoke-virtual {p2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_1

    const/4 v3, 0x5

    goto :goto_1

    :sswitch_5
    const-string v4, "RemoveGroupMember"

    invoke-virtual {p2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_1

    const/4 v3, 0x4

    :cond_1
    :goto_1
    if-eqz v3, :cond_7

    if-eq v3, v10, :cond_6

    if-eq v3, v9, :cond_5

    if-eq v3, v7, :cond_4

    if-eq v3, v6, :cond_3

    if-eq v3, v5, :cond_2

    goto :goto_2

    :cond_2
    const p2, 0x7f1001af

    new-array v3, v9, [Ljava/lang/Object;

    aput-object v1, v3, v8

    aput-object v2, v3, v10

    .line 131
    invoke-virtual {p1, p2, v3}, Landroid/content/Context;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    goto :goto_2

    :cond_3
    const p2, 0x7f1001b4

    new-array v3, v9, [Ljava/lang/Object;

    aput-object v1, v3, v8

    aput-object v2, v3, v10

    .line 128
    invoke-virtual {p1, p2, v3}, Landroid/content/Context;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    goto :goto_2

    :cond_4
    const p2, 0x7f1001b3

    new-array v3, v9, [Ljava/lang/Object;

    aput-object v1, v3, v8

    aput-object v2, v3, v10

    .line 125
    invoke-virtual {p1, p2, v3}, Landroid/content/Context;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    goto :goto_2

    :cond_5
    const p2, 0x7f1001b1

    new-array v3, v9, [Ljava/lang/Object;

    aput-object v1, v3, v8

    aput-object v2, v3, v10

    .line 122
    invoke-virtual {p1, p2, v3}, Landroid/content/Context;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    goto :goto_2

    :cond_6
    const p2, 0x7f1001b2

    new-array v3, v9, [Ljava/lang/Object;

    aput-object v1, v3, v8

    aput-object v2, v3, v10

    .line 119
    invoke-virtual {p1, p2, v3}, Landroid/content/Context;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    goto :goto_2

    :cond_7
    const p2, 0x7f1001b0

    new-array v3, v9, [Ljava/lang/Object;

    aput-object v1, v3, v8

    aput-object v2, v3, v10

    .line 116
    invoke-virtual {p1, p2, v3}, Landroid/content/Context;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :goto_2
    return-object v0

    :catch_0
    move-exception p1

    .line 136
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    return-object v0

    nop

    :sswitch_data_0
    .sparse-switch
        -0x7a5f794b -> :sswitch_5
        0xb7c4eb8 -> :sswitch_4
        0x20eec711 -> :sswitch_3
        0x4ec8c606 -> :sswitch_2
        0x6ec17a8a -> :sswitch_1
        0x77473675 -> :sswitch_0
    .end sparse-switch
.end method


# virtual methods
.method public bindView(Landroid/view/View;ILio/rong/imlib/model/MessageContent;Lio/rong/imkit/model/UIMessage;)V
    .locals 4

    .line 36
    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p2

    iput-object p2, p0, Lcom/yanhua/femv2/rongcloud/provider/GroupEventMsgProvider;->context:Landroid/content/Context;

    .line 37
    invoke-virtual {p1}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/yanhua/femv2/rongcloud/provider/GroupEventMsgProvider$ViewHolder;

    .line 38
    check-cast p3, Lcom/yanhua/femv2/rongcloud/message/GroupMemberEventMessage;

    .line 39
    iget-object p4, p0, Lcom/yanhua/femv2/rongcloud/provider/GroupEventMsgProvider;->context:Landroid/content/Context;

    invoke-direct {p0, p4, p3}, Lcom/yanhua/femv2/rongcloud/provider/GroupEventMsgProvider;->getEventMsgToShow(Landroid/content/Context;Lcom/yanhua/femv2/rongcloud/message/GroupMemberEventMessage;)Ljava/lang/String;

    move-result-object p4

    .line 40
    iget-object v0, p2, Lcom/yanhua/femv2/rongcloud/provider/GroupEventMsgProvider$ViewHolder;->message:Landroid/widget/TextView;

    invoke-virtual {v0, p4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/4 v0, 0x1

    const/4 v1, 0x0

    .line 43
    :try_start_0
    invoke-static {}, Lcom/yanhua/femv2/model/tech/UserLoginManager;->getInstance()Lcom/yanhua/femv2/model/tech/UserLoginManager;

    move-result-object v2

    invoke-virtual {v2}, Lcom/yanhua/femv2/model/tech/UserLoginManager;->getLoginInfo()Lcom/yanhua/femv2/model/tech/LoginInfo;

    move-result-object v2

    invoke-virtual {v2}, Lcom/yanhua/femv2/model/tech/LoginInfo;->getUserId()I

    move-result v2

    invoke-virtual {p3}, Lcom/yanhua/femv2/rongcloud/message/GroupMemberEventMessage;->getUserId()I

    move-result v3
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    if-ne v2, v3, :cond_0

    const/4 v2, 0x1

    goto :goto_0

    :catch_0
    move-exception v2

    .line 45
    invoke-virtual {v2}, Ljava/lang/Exception;->printStackTrace()V

    :cond_0
    const/4 v2, 0x0

    :goto_0
    if-eqz v2, :cond_1

    .line 48
    invoke-virtual {p3}, Lcom/yanhua/femv2/rongcloud/message/GroupMemberEventMessage;->getMsgType()Ljava/lang/String;

    move-result-object v2

    const-string v3, "AddGroupMember"

    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_1

    goto :goto_1

    :cond_1
    const/4 v0, 0x0

    .line 49
    :goto_1
    iget-object v2, p2, Lcom/yanhua/femv2/rongcloud/provider/GroupEventMsgProvider$ViewHolder;->btn:Landroid/widget/TextView;

    if-eqz v0, :cond_2

    goto :goto_2

    :cond_2
    const/16 v1, 0x8

    :goto_2
    invoke-virtual {v2, v1}, Landroid/widget/TextView;->setVisibility(I)V

    if-eqz v0, :cond_3

    .line 52
    iget-object p2, p2, Lcom/yanhua/femv2/rongcloud/provider/GroupEventMsgProvider$ViewHolder;->btn:Landroid/widget/TextView;

    new-instance v0, Lcom/yanhua/femv2/rongcloud/provider/GroupEventMsgProvider$1;

    invoke-direct {v0, p0, p1, p3, p4}, Lcom/yanhua/femv2/rongcloud/provider/GroupEventMsgProvider$1;-><init>(Lcom/yanhua/femv2/rongcloud/provider/GroupEventMsgProvider;Landroid/view/View;Lcom/yanhua/femv2/rongcloud/message/GroupMemberEventMessage;Ljava/lang/String;)V

    invoke-virtual {p2, v0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    :cond_3
    return-void
.end method

.method public bindView(Landroid/view/View;ILjava/lang/Object;)V
    .locals 1

    .line 104
    check-cast p3, Lio/rong/imkit/model/UIMessage;

    .line 105
    invoke-virtual {p3}, Lio/rong/imkit/model/UIMessage;->getContent()Lio/rong/imlib/model/MessageContent;

    move-result-object v0

    invoke-virtual {p0, p1, p2, v0, p3}, Lcom/yanhua/femv2/rongcloud/provider/GroupEventMsgProvider;->bindView(Landroid/view/View;ILio/rong/imlib/model/MessageContent;Lio/rong/imkit/model/UIMessage;)V

    return-void
.end method

.method public getContentSummary(Lio/rong/imlib/model/MessageContent;)Landroid/text/Spannable;
    .locals 2

    .line 74
    new-instance v0, Landroid/text/SpannableString;

    iget-object v1, p0, Lcom/yanhua/femv2/rongcloud/provider/GroupEventMsgProvider;->context:Landroid/content/Context;

    check-cast p1, Lcom/yanhua/femv2/rongcloud/message/GroupMemberEventMessage;

    invoke-direct {p0, v1, p1}, Lcom/yanhua/femv2/rongcloud/provider/GroupEventMsgProvider;->getEventMsgToShow(Landroid/content/Context;Lcom/yanhua/femv2/rongcloud/message/GroupMemberEventMessage;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Landroid/text/SpannableString;-><init>(Ljava/lang/CharSequence;)V

    return-object v0
.end method

.method public newView(Landroid/content/Context;Landroid/view/ViewGroup;)Landroid/view/View;
    .locals 2

    .line 94
    new-instance p2, Lcom/yanhua/femv2/rongcloud/provider/GroupEventMsgProvider$ViewHolder;

    const/4 v0, 0x0

    invoke-direct {p2, v0}, Lcom/yanhua/femv2/rongcloud/provider/GroupEventMsgProvider$ViewHolder;-><init>(Lcom/yanhua/femv2/rongcloud/provider/GroupEventMsgProvider$1;)V

    .line 95
    invoke-static {p1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p1

    const v1, 0x7f0c016b

    invoke-virtual {p1, v1, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p1

    const v0, 0x7f0901df

    .line 96
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p2, Lcom/yanhua/femv2/rongcloud/provider/GroupEventMsgProvider$ViewHolder;->message:Landroid/widget/TextView;

    const v0, 0x7f0901e0

    .line 97
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p2, Lcom/yanhua/femv2/rongcloud/provider/GroupEventMsgProvider$ViewHolder;->btn:Landroid/widget/TextView;

    .line 98
    invoke-virtual {p1, p2}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    return-object p1
.end method

.method public onItemClick(Landroid/view/View;ILio/rong/imlib/model/MessageContent;Lio/rong/imkit/model/UIMessage;)V
    .locals 0

    return-void
.end method

.method public onItemLongClick(Landroid/view/View;ILio/rong/imlib/model/MessageContent;Lio/rong/imkit/model/UIMessage;)V
    .locals 0

    return-void
.end method

.method public onItemLongClickAction(Landroid/view/View;ILio/rong/imkit/model/UIMessage;)V
    .locals 0

    return-void
.end method
