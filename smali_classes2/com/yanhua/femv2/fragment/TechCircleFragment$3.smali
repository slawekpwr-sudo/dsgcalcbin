.class Lcom/yanhua/femv2/fragment/TechCircleFragment$3;
.super Ljava/lang/Object;
.source "TechCircleFragment.java"

# interfaces
.implements Lcom/yanhua/femv2/rongcloud/module/RongDirectCtrl$OnResult;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/fragment/TechCircleFragment;->createServiceGroup(Ljava/util/List;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/fragment/TechCircleFragment;

.field final synthetic val$groupId:Ljava/lang/String;

.field final synthetic val$groupName:Ljava/lang/String;

.field final synthetic val$userId:Ljava/lang/String;

.field final synthetic val$userName:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/fragment/TechCircleFragment;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 332
    iput-object p1, p0, Lcom/yanhua/femv2/fragment/TechCircleFragment$3;->this$0:Lcom/yanhua/femv2/fragment/TechCircleFragment;

    iput-object p2, p0, Lcom/yanhua/femv2/fragment/TechCircleFragment$3;->val$groupId:Ljava/lang/String;

    iput-object p3, p0, Lcom/yanhua/femv2/fragment/TechCircleFragment$3;->val$groupName:Ljava/lang/String;

    iput-object p4, p0, Lcom/yanhua/femv2/fragment/TechCircleFragment$3;->val$userId:Ljava/lang/String;

    iput-object p5, p0, Lcom/yanhua/femv2/fragment/TechCircleFragment$3;->val$userName:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public failed(Ljava/lang/Object;)V
    .locals 0

    return-void
.end method

.method public success(Ljava/lang/Object;)V
    .locals 13

    .line 335
    new-instance p1, Lcom/yanhua/femv2/rongcloud/module/PrivateGroupInfo;

    iget-object v1, p0, Lcom/yanhua/femv2/fragment/TechCircleFragment$3;->val$groupId:Ljava/lang/String;

    iget-object v2, p0, Lcom/yanhua/femv2/fragment/TechCircleFragment$3;->val$groupName:Ljava/lang/String;

    iget-object v4, p0, Lcom/yanhua/femv2/fragment/TechCircleFragment$3;->val$userId:Ljava/lang/String;

    iget-object v5, p0, Lcom/yanhua/femv2/fragment/TechCircleFragment$3;->val$userName:Ljava/lang/String;

    .line 337
    invoke-static {}, Lcom/yanhua/femv2/model/tech/UserLoginManager;->getInstance()Lcom/yanhua/femv2/model/tech/UserLoginManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/yanhua/femv2/model/tech/UserLoginManager;->getLoginInfo()Lcom/yanhua/femv2/model/tech/LoginInfo;

    move-result-object v0

    invoke-virtual {v0}, Lcom/yanhua/femv2/model/tech/LoginInfo;->getAvatar()Ljava/lang/String;

    move-result-object v6

    const-string v3, ""

    move-object v0, p1

    invoke-direct/range {v0 .. v6}, Lcom/yanhua/femv2/rongcloud/module/PrivateGroupInfo;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 338
    invoke-static {}, Lio/rong/imlib/RongIMClient;->getInstance()Lio/rong/imlib/RongIMClient;

    move-result-object v7

    sget-object v8, Lio/rong/imlib/model/Conversation$ConversationType;->GROUP:Lio/rong/imlib/model/Conversation$ConversationType;

    iget-object v9, p0, Lcom/yanhua/femv2/fragment/TechCircleFragment$3;->val$groupId:Ljava/lang/String;

    iget-object v10, p0, Lcom/yanhua/femv2/fragment/TechCircleFragment$3;->val$groupName:Ljava/lang/String;

    const-string v11, ""

    const/4 v12, 0x0

    invoke-virtual/range {v7 .. v12}, Lio/rong/imlib/RongIMClient;->updateConversationInfo(Lio/rong/imlib/model/Conversation$ConversationType;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lio/rong/imlib/RongIMClient$ResultCallback;)V

    .line 345
    invoke-static {}, Lio/rong/imkit/RongIM;->getInstance()Lio/rong/imkit/RongIM;

    move-result-object v0

    iget-object v1, p0, Lcom/yanhua/femv2/fragment/TechCircleFragment$3;->this$0:Lcom/yanhua/femv2/fragment/TechCircleFragment;

    invoke-virtual {v1}, Lcom/yanhua/femv2/fragment/TechCircleFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v1

    sget-object v2, Lio/rong/imlib/model/Conversation$ConversationType;->GROUP:Lio/rong/imlib/model/Conversation$ConversationType;

    iget-object v3, p0, Lcom/yanhua/femv2/fragment/TechCircleFragment$3;->val$groupId:Ljava/lang/String;

    iget-object v4, p0, Lcom/yanhua/femv2/fragment/TechCircleFragment$3;->val$groupName:Ljava/lang/String;

    invoke-virtual {v0, v1, v2, v3, v4}, Lio/rong/imkit/RongIM;->startConversation(Landroid/content/Context;Lio/rong/imlib/model/Conversation$ConversationType;Ljava/lang/String;Ljava/lang/String;)V

    .line 347
    invoke-virtual {p1}, Lcom/yanhua/femv2/rongcloud/module/PrivateGroupInfo;->toJsonString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "CMD_REFESHGROUPINFO"

    invoke-static {v0, p1}, Lio/rong/message/CommandMessage;->obtain(Ljava/lang/String;Ljava/lang/String;)Lio/rong/message/CommandMessage;

    move-result-object p1

    .line 348
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/TechCircleFragment$3;->val$groupId:Ljava/lang/String;

    sget-object v1, Lio/rong/imlib/model/Conversation$ConversationType;->GROUP:Lio/rong/imlib/model/Conversation$ConversationType;

    invoke-static {v0, v1, p1}, Lio/rong/imlib/model/Message;->obtain(Ljava/lang/String;Lio/rong/imlib/model/Conversation$ConversationType;Lio/rong/imlib/model/MessageContent;)Lio/rong/imlib/model/Message;

    move-result-object p1

    .line 349
    invoke-static {}, Lio/rong/imkit/RongIM;->getInstance()Lio/rong/imkit/RongIM;

    move-result-object v0

    new-instance v1, Lcom/yanhua/femv2/fragment/TechCircleFragment$3$1;

    invoke-direct {v1, p0}, Lcom/yanhua/femv2/fragment/TechCircleFragment$3$1;-><init>(Lcom/yanhua/femv2/fragment/TechCircleFragment$3;)V

    const/4 v2, 0x0

    invoke-virtual {v0, p1, v2, v2, v1}, Lio/rong/imkit/RongIM;->sendMessage(Lio/rong/imlib/model/Message;Ljava/lang/String;Ljava/lang/String;Lio/rong/imlib/IRongCallback$ISendMessageCallback;)V

    return-void
.end method
