.class Lcom/yanhua/femv2/rongcloud/RongCloudWrapper$13;
.super Ljava/lang/Object;
.source "RongCloudWrapper.java"

# interfaces
.implements Lio/rong/imlib/RongIMClient$OnReceiveMessageListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/rongcloud/RongCloudWrapper;->afterRongCloudConnected()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/rongcloud/RongCloudWrapper;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/rongcloud/RongCloudWrapper;)V
    .locals 0

    .line 508
    iput-object p1, p0, Lcom/yanhua/femv2/rongcloud/RongCloudWrapper$13;->this$0:Lcom/yanhua/femv2/rongcloud/RongCloudWrapper;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceived(Lio/rong/imlib/model/Message;I)Z
    .locals 7

    .line 511
    invoke-virtual {p1}, Lio/rong/imlib/model/Message;->getObjectName()Ljava/lang/String;

    move-result-object v0

    const-string v1, "RC:CmdMsg"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_3

    .line 512
    invoke-virtual {p1}, Lio/rong/imlib/model/Message;->getContent()Lio/rong/imlib/model/MessageContent;

    move-result-object v0

    check-cast v0, Lio/rong/message/CommandMessage;

    invoke-virtual {v0}, Lio/rong/message/CommandMessage;->getData()Ljava/lang/String;

    move-result-object v0

    .line 513
    invoke-virtual {p1}, Lio/rong/imlib/model/Message;->getContent()Lio/rong/imlib/model/MessageContent;

    move-result-object v2

    check-cast v2, Lio/rong/message/CommandMessage;

    invoke-virtual {v2}, Lio/rong/message/CommandMessage;->getName()Ljava/lang/String;

    move-result-object v2

    const-string v3, "CMD_REFESHGROUPINFO"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 514
    invoke-static {}, Lcom/yanhua/femv2/rongcloud/RongCloudWrapper;->access$100()Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "groupInfoStr:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 516
    :try_start_0
    invoke-static {}, Lcom/yanhua/femv2/json/Json;->get()Lcom/yanhua/femv2/json/Json;

    move-result-object v2

    const-class v3, Lcom/yanhua/femv2/rongcloud/module/PrivateGroupInfo;

    invoke-virtual {v2, v0, v3}, Lcom/yanhua/femv2/json/Json;->toObject(Ljava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/yanhua/femv2/rongcloud/module/PrivateGroupInfo;

    .line 517
    invoke-static {}, Lcom/yanhua/femv2/rongcloud/RongCloudWrapper;->access$100()Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "to-json-str:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Lcom/yanhua/femv2/rongcloud/module/PrivateGroupInfo;->toJsonString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 522
    invoke-static {}, Lcom/yanhua/femv2/model/tech/GroupInfoManager;->refreshGroupList()V

    .line 523
    invoke-virtual {v0}, Lcom/yanhua/femv2/rongcloud/module/PrivateGroupInfo;->getGroupId()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v2

    invoke-static {v2, v1}, Lcom/yanhua/femv2/model/tech/GroupInfoManager;->getGroupMembers(ILcom/yanhua/femv2/model/tech/GroupInfoManager$Callback;)V

    .line 524
    invoke-static {}, Lio/rong/imkit/RongIM;->getInstance()Lio/rong/imkit/RongIM;

    move-result-object v2

    new-instance v3, Lio/rong/imlib/model/Group;

    invoke-virtual {v0}, Lcom/yanhua/femv2/rongcloud/module/PrivateGroupInfo;->getGroupId()Ljava/lang/String;

    move-result-object v4

    .line 525
    invoke-virtual {v0}, Lcom/yanhua/femv2/rongcloud/module/PrivateGroupInfo;->getGroupName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v0}, Lcom/yanhua/femv2/rongcloud/module/PrivateGroupInfo;->getGroupIconUri()Ljava/lang/String;

    move-result-object v6

    if-eqz v6, :cond_0

    .line 526
    invoke-virtual {v0}, Lcom/yanhua/femv2/rongcloud/module/PrivateGroupInfo;->getGroupIconUri()Ljava/lang/String;

    move-result-object v6

    goto :goto_0

    :cond_0
    const-string v6, ""

    .line 525
    :goto_0
    invoke-static {v6}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v6

    invoke-direct {v3, v4, v5, v6}, Lio/rong/imlib/model/Group;-><init>(Ljava/lang/String;Ljava/lang/String;Landroid/net/Uri;)V

    .line 524
    invoke-virtual {v2, v3}, Lio/rong/imkit/RongIM;->refreshGroupInfoCache(Lio/rong/imlib/model/Group;)V

    .line 528
    invoke-static {}, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;

    move-result-object v2

    new-instance v3, Lcom/yanhua/femv2/model/tech/CreatePrivateGroup;

    invoke-virtual {v0}, Lcom/yanhua/femv2/rongcloud/module/PrivateGroupInfo;->getGroupId()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v3, v0}, Lcom/yanhua/femv2/model/tech/CreatePrivateGroup;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v3}, Lorg/greenrobot/eventbus/EventBus;->post(Ljava/lang/Object;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto/16 :goto_1

    :catch_0
    move-exception v0

    .line 530
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    goto/16 :goto_1

    .line 532
    :cond_1
    invoke-virtual {p1}, Lio/rong/imlib/model/Message;->getContent()Lio/rong/imlib/model/MessageContent;

    move-result-object v2

    check-cast v2, Lio/rong/message/CommandMessage;

    invoke-virtual {v2}, Lio/rong/message/CommandMessage;->getName()Ljava/lang/String;

    move-result-object v2

    const-string v3, "CMD_SERVICE_CLOSE_BY_SERVER"

    .line 533
    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2

    .line 535
    :try_start_1
    invoke-static {}, Lcom/yanhua/femv2/json/Json;->get()Lcom/yanhua/femv2/json/Json;

    move-result-object v2

    const-class v3, Lcom/yanhua/femv2/rongcloud/module/PrivateGroupInfo;

    invoke-virtual {v2, v0, v3}, Lcom/yanhua/femv2/json/Json;->toObject(Ljava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/yanhua/femv2/rongcloud/module/PrivateGroupInfo;

    .line 536
    invoke-static {}, Lcom/yanhua/femv2/rongcloud/RongCloudWrapper;->access$100()Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "EVENT_TYPE_QUIT, "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Lcom/yanhua/femv2/rongcloud/module/PrivateGroupInfo;->toJsonString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_1

    :catch_1
    move-exception v0

    .line 550
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    goto :goto_1

    .line 552
    :cond_2
    invoke-virtual {p1}, Lio/rong/imlib/model/Message;->getContent()Lio/rong/imlib/model/MessageContent;

    move-result-object v2

    check-cast v2, Lio/rong/message/CommandMessage;

    invoke-virtual {v2}, Lio/rong/message/CommandMessage;->getName()Ljava/lang/String;

    move-result-object v2

    const-string v3, "CMD_SERVICE_CLOSE_BY_CUSTOM"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_3

    .line 554
    :try_start_2
    invoke-static {}, Lcom/yanhua/femv2/json/Json;->get()Lcom/yanhua/femv2/json/Json;

    move-result-object v2

    const-class v3, Lcom/yanhua/femv2/rongcloud/module/PrivateGroupInfo;

    invoke-virtual {v2, v0, v3}, Lcom/yanhua/femv2/json/Json;->toObject(Ljava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/yanhua/femv2/rongcloud/module/PrivateGroupInfo;

    .line 555
    invoke-static {}, Lio/rong/imlib/RongIMClient;->getInstance()Lio/rong/imlib/RongIMClient;

    move-result-object v2

    invoke-virtual {p1}, Lio/rong/imlib/model/Message;->getConversationType()Lio/rong/imlib/model/Conversation$ConversationType;

    move-result-object v3

    invoke-virtual {v0}, Lcom/yanhua/femv2/rongcloud/module/PrivateGroupInfo;->getGroupId()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v3, v4, v1}, Lio/rong/imlib/RongIMClient;->clearMessages(Lio/rong/imlib/model/Conversation$ConversationType;Ljava/lang/String;Lio/rong/imlib/RongIMClient$ResultCallback;)V

    .line 556
    invoke-static {}, Lio/rong/imlib/RongIMClient;->getInstance()Lio/rong/imlib/RongIMClient;

    move-result-object v2

    invoke-virtual {p1}, Lio/rong/imlib/model/Message;->getConversationType()Lio/rong/imlib/model/Conversation$ConversationType;

    move-result-object v3

    .line 557
    invoke-virtual {v0}, Lcom/yanhua/femv2/rongcloud/module/PrivateGroupInfo;->getGroupId()Ljava/lang/String;

    move-result-object v0

    new-instance v4, Lcom/yanhua/femv2/rongcloud/RongCloudWrapper$13$1;

    invoke-direct {v4, p0}, Lcom/yanhua/femv2/rongcloud/RongCloudWrapper$13$1;-><init>(Lcom/yanhua/femv2/rongcloud/RongCloudWrapper$13;)V

    .line 556
    invoke-virtual {v2, v3, v0, v4}, Lio/rong/imlib/RongIMClient;->removeConversation(Lio/rong/imlib/model/Conversation$ConversationType;Ljava/lang/String;Lio/rong/imlib/RongIMClient$ResultCallback;)V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_2

    goto :goto_1

    :catch_2
    move-exception v0

    .line 569
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    .line 573
    :cond_3
    :goto_1
    invoke-virtual {p1}, Lio/rong/imlib/model/Message;->getObjectName()Ljava/lang/String;

    move-result-object v0

    const-string v2, "RC:YHMsg"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4

    .line 574
    invoke-virtual {p1}, Lio/rong/imlib/model/Message;->getContent()Lio/rong/imlib/model/MessageContent;

    move-result-object v0

    check-cast v0, Lcom/yanhua/femv2/rongcloud/message/GroupMemberEventMessage;

    .line 576
    invoke-virtual {v0}, Lcom/yanhua/femv2/rongcloud/message/GroupMemberEventMessage;->getGroupId()I

    move-result v2

    invoke-virtual {v0}, Lcom/yanhua/femv2/rongcloud/message/GroupMemberEventMessage;->getUserId()I

    move-result v3

    invoke-static {v2, v3}, Lcom/yanhua/femv2/model/tech/GroupInfoManager;->isUserBeConfined(II)Z

    move-result v2

    if-eqz v2, :cond_4

    .line 577
    iget-object v2, p0, Lcom/yanhua/femv2/rongcloud/RongCloudWrapper$13;->this$0:Lcom/yanhua/femv2/rongcloud/RongCloudWrapper;

    invoke-virtual {v0}, Lcom/yanhua/femv2/rongcloud/message/GroupMemberEventMessage;->getGroupId()I

    move-result v3

    invoke-virtual {v0}, Lcom/yanhua/femv2/rongcloud/message/GroupMemberEventMessage;->getUserId()I

    move-result v0

    invoke-virtual {p1}, Lio/rong/imlib/model/Message;->getMessageId()I

    move-result v4

    invoke-virtual {v2, v3, v0, v4}, Lcom/yanhua/femv2/rongcloud/RongCloudWrapper;->deleteConfinedUserMsg(III)V

    .line 587
    :cond_4
    invoke-virtual {p1}, Lio/rong/imlib/model/Message;->getTargetId()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    const v2, 0x5f5e100

    if-le v0, v2, :cond_5

    .line 590
    :try_start_3
    invoke-static {}, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;

    move-result-object v0

    new-instance v2, Lcom/yanhua/femv2/model/tech/PrivateGroupEvent;

    invoke-virtual {p1}, Lio/rong/imlib/model/Message;->getTargetId()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Lcom/yanhua/femv2/model/tech/PrivateGroupEvent;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v2}, Lorg/greenrobot/eventbus/EventBus;->post(Ljava/lang/Object;)V
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_3

    goto :goto_2

    :catch_3
    move-exception v0

    .line 592
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    .line 597
    :cond_5
    :goto_2
    invoke-static {}, Lcom/yanhua/femv2/utils/SoundPoolPlayUtil;->crop()Landroid/media/SoundPool;

    const v0, 0x7f0f0001

    const/4 v2, 0x1

    .line 598
    invoke-static {v0, v2}, Lcom/yanhua/femv2/utils/SoundPoolPlayUtil;->playSound(II)V

    .line 599
    invoke-virtual {p1}, Lio/rong/imlib/model/Message;->getTargetId()Ljava/lang/String;

    move-result-object v0

    iget-object v3, p0, Lcom/yanhua/femv2/rongcloud/RongCloudWrapper$13;->this$0:Lcom/yanhua/femv2/rongcloud/RongCloudWrapper;

    invoke-static {v3}, Lcom/yanhua/femv2/rongcloud/RongCloudWrapper;->access$400(Lcom/yanhua/femv2/rongcloud/RongCloudWrapper;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_6

    .line 601
    iget-object v0, p0, Lcom/yanhua/femv2/rongcloud/RongCloudWrapper$13;->this$0:Lcom/yanhua/femv2/rongcloud/RongCloudWrapper;

    const/4 v1, 0x3

    invoke-virtual {p1}, Lio/rong/imlib/model/Message;->getConversationType()Lio/rong/imlib/model/Conversation$ConversationType;

    move-result-object v2

    iget-object v3, p0, Lcom/yanhua/femv2/rongcloud/RongCloudWrapper$13;->this$0:Lcom/yanhua/femv2/rongcloud/RongCloudWrapper;

    invoke-static {v3}, Lcom/yanhua/femv2/rongcloud/RongCloudWrapper;->access$400(Lcom/yanhua/femv2/rongcloud/RongCloudWrapper;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v1, v2, v3}, Lcom/yanhua/femv2/rongcloud/RongCloudWrapper;->dealWithUnreadMessage(ILio/rong/imlib/model/Conversation$ConversationType;Ljava/lang/String;)V

    goto :goto_3

    .line 603
    :cond_6
    iget-object v0, p0, Lcom/yanhua/femv2/rongcloud/RongCloudWrapper$13;->this$0:Lcom/yanhua/femv2/rongcloud/RongCloudWrapper;

    const/4 v3, 0x4

    invoke-virtual {p1}, Lio/rong/imlib/model/Message;->getConversationType()Lio/rong/imlib/model/Conversation$ConversationType;

    move-result-object v4

    invoke-virtual {p1}, Lio/rong/imlib/model/Message;->getTargetId()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v0, v3, v4, v5}, Lcom/yanhua/femv2/rongcloud/RongCloudWrapper;->dealWithUnreadMessage(ILio/rong/imlib/model/Conversation$ConversationType;Ljava/lang/String;)V

    .line 604
    iget-object v0, p0, Lcom/yanhua/femv2/rongcloud/RongCloudWrapper$13;->this$0:Lcom/yanhua/femv2/rongcloud/RongCloudWrapper;

    invoke-virtual {v0, v2, v1, v1}, Lcom/yanhua/femv2/rongcloud/RongCloudWrapper;->dealWithUnreadMessage(ILio/rong/imlib/model/Conversation$ConversationType;Ljava/lang/String;)V

    .line 606
    :goto_3
    iget-object v0, p0, Lcom/yanhua/femv2/rongcloud/RongCloudWrapper$13;->this$0:Lcom/yanhua/femv2/rongcloud/RongCloudWrapper;

    const/4 v1, 0x0

    invoke-static {v0, p1, p2, v1}, Lcom/yanhua/femv2/rongcloud/RongCloudWrapper;->access$1000(Lcom/yanhua/femv2/rongcloud/RongCloudWrapper;Lio/rong/imlib/model/Message;IZ)V

    return v1
.end method
