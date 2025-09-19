.class Lcom/yanhua/femv2/model/tech/GroupInfoManager$6;
.super Ljava/lang/Object;
.source "GroupInfoManager.java"

# interfaces
.implements Lio/rong/imlib/IRongCallback$ISendMessageCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/model/tech/GroupInfoManager;->processGroupMemberEvent(Ljava/lang/String;Lorg/json/JSONObject;Lcom/yanhua/femv2/model/tech/GroupInfoManager$Callback;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$eventInfo:Lcom/yanhua/femv2/rongcloud/module/GroupMemberManageEventInfo;

.field final synthetic val$eventType:Ljava/lang/String;

.field final synthetic val$msg:Lcom/yanhua/femv2/rongcloud/message/GroupMemberEventMessage;


# direct methods
.method constructor <init>(Ljava/lang/String;Lcom/yanhua/femv2/rongcloud/module/GroupMemberManageEventInfo;Lcom/yanhua/femv2/rongcloud/message/GroupMemberEventMessage;)V
    .locals 0

    .line 562
    iput-object p1, p0, Lcom/yanhua/femv2/model/tech/GroupInfoManager$6;->val$eventType:Ljava/lang/String;

    iput-object p2, p0, Lcom/yanhua/femv2/model/tech/GroupInfoManager$6;->val$eventInfo:Lcom/yanhua/femv2/rongcloud/module/GroupMemberManageEventInfo;

    iput-object p3, p0, Lcom/yanhua/femv2/model/tech/GroupInfoManager$6;->val$msg:Lcom/yanhua/femv2/rongcloud/message/GroupMemberEventMessage;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAttached(Lio/rong/imlib/model/Message;)V
    .locals 0

    return-void
.end method

.method public onError(Lio/rong/imlib/model/Message;Lio/rong/imlib/RongIMClient$ErrorCode;)V
    .locals 0

    return-void
.end method

.method public onSuccess(Lio/rong/imlib/model/Message;)V
    .locals 3

    .line 568
    iget-object v0, p0, Lcom/yanhua/femv2/model/tech/GroupInfoManager$6;->val$eventType:Ljava/lang/String;

    const-string v1, "ConfinedGroupMember"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 569
    invoke-static {}, Lcom/yanhua/femv2/rongcloud/RongCloudWrapper;->getInstance()Lcom/yanhua/femv2/rongcloud/RongCloudWrapper;

    move-result-object v0

    iget-object v1, p0, Lcom/yanhua/femv2/model/tech/GroupInfoManager$6;->val$eventInfo:Lcom/yanhua/femv2/rongcloud/module/GroupMemberManageEventInfo;

    invoke-virtual {v1}, Lcom/yanhua/femv2/rongcloud/module/GroupMemberManageEventInfo;->getgId()I

    move-result v1

    iget-object v2, p0, Lcom/yanhua/femv2/model/tech/GroupInfoManager$6;->val$msg:Lcom/yanhua/femv2/rongcloud/message/GroupMemberEventMessage;

    .line 570
    invoke-virtual {v2}, Lcom/yanhua/femv2/rongcloud/message/GroupMemberEventMessage;->getUserId()I

    move-result v2

    invoke-virtual {p1}, Lio/rong/imlib/model/Message;->getMessageId()I

    move-result p1

    .line 569
    invoke-virtual {v0, v1, v2, p1}, Lcom/yanhua/femv2/rongcloud/RongCloudWrapper;->deleteConfinedUserMsg(III)V

    :cond_0
    return-void
.end method
