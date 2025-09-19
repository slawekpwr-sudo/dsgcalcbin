.class Lio/rong/imlib/RongIMClient$120;
.super Lio/rong/imlib/RongIMClient$ResultCallback;
.source "RongIMClient.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/rong/imlib/RongIMClient;->handleCmdMessages(Lio/rong/imlib/model/Message;IZI)Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lio/rong/imlib/RongIMClient$ResultCallback<",
        "Lio/rong/imlib/model/Message;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lio/rong/imlib/RongIMClient;

.field final synthetic val$cmdLeft:I

.field final synthetic val$left:I

.field final synthetic val$message:Lio/rong/imlib/model/Message;

.field final synthetic val$recallCommandMessage:Lio/rong/message/RecallCommandMessage;


# direct methods
.method constructor <init>(Lio/rong/imlib/RongIMClient;Lio/rong/imlib/model/Message;Lio/rong/message/RecallCommandMessage;II)V
    .locals 0

    .line 6872
    iput-object p1, p0, Lio/rong/imlib/RongIMClient$120;->this$0:Lio/rong/imlib/RongIMClient;

    iput-object p2, p0, Lio/rong/imlib/RongIMClient$120;->val$message:Lio/rong/imlib/model/Message;

    iput-object p3, p0, Lio/rong/imlib/RongIMClient$120;->val$recallCommandMessage:Lio/rong/message/RecallCommandMessage;

    iput p4, p0, Lio/rong/imlib/RongIMClient$120;->val$left:I

    iput p5, p0, Lio/rong/imlib/RongIMClient$120;->val$cmdLeft:I

    invoke-direct {p0}, Lio/rong/imlib/RongIMClient$ResultCallback;-><init>()V

    return-void
.end method


# virtual methods
.method public onError(Lio/rong/imlib/RongIMClient$ErrorCode;)V
    .locals 1

    const-string p1, "RongIMClient"

    const-string v0, "recall message received, but getMessageByUid failed"

    .line 6915
    invoke-static {p1, v0}, Lio/rong/common/RLog;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public onSuccess(Lio/rong/imlib/model/Message;)V
    .locals 5

    if-nez p1, :cond_0

    .line 6877
    new-instance p1, Lio/rong/message/RecallNotificationMessage;

    iget-object v0, p0, Lio/rong/imlib/RongIMClient$120;->val$message:Lio/rong/imlib/model/Message;

    invoke-virtual {v0}, Lio/rong/imlib/model/Message;->getSenderUserId()Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lio/rong/imlib/RongIMClient$120;->val$message:Lio/rong/imlib/model/Message;

    invoke-virtual {v1}, Lio/rong/imlib/model/Message;->getSentTime()J

    move-result-wide v1

    iget-object v3, p0, Lio/rong/imlib/RongIMClient$120;->val$message:Lio/rong/imlib/model/Message;

    invoke-virtual {v3}, Lio/rong/imlib/model/Message;->getObjectName()Ljava/lang/String;

    move-result-object v3

    invoke-direct {p1, v0, v1, v2, v3}, Lio/rong/message/RecallNotificationMessage;-><init>(Ljava/lang/String;JLjava/lang/String;)V

    .line 6878
    iget-object v0, p0, Lio/rong/imlib/RongIMClient$120;->val$recallCommandMessage:Lio/rong/message/RecallCommandMessage;

    invoke-virtual {v0}, Lio/rong/message/RecallCommandMessage;->getUserInfo()Lio/rong/imlib/model/UserInfo;

    move-result-object v0

    invoke-virtual {p1, v0}, Lio/rong/message/RecallNotificationMessage;->setUserInfo(Lio/rong/imlib/model/UserInfo;)V

    .line 6879
    iget-object v0, p0, Lio/rong/imlib/RongIMClient$120;->val$message:Lio/rong/imlib/model/Message;

    invoke-virtual {v0}, Lio/rong/imlib/model/Message;->getTargetId()Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lio/rong/imlib/RongIMClient$120;->val$message:Lio/rong/imlib/model/Message;

    invoke-virtual {v1}, Lio/rong/imlib/model/Message;->getConversationType()Lio/rong/imlib/model/Conversation$ConversationType;

    move-result-object v1

    invoke-static {v0, v1, p1}, Lio/rong/imlib/model/Message;->obtain(Ljava/lang/String;Lio/rong/imlib/model/Conversation$ConversationType;Lio/rong/imlib/model/MessageContent;)Lio/rong/imlib/model/Message;

    move-result-object p1

    .line 6880
    iget-object v0, p0, Lio/rong/imlib/RongIMClient$120;->val$message:Lio/rong/imlib/model/Message;

    invoke-virtual {v0}, Lio/rong/imlib/model/Message;->getSentTime()J

    move-result-wide v0

    invoke-virtual {p1, v0, v1}, Lio/rong/imlib/model/Message;->setSentTime(J)V

    .line 6881
    iget-object v0, p0, Lio/rong/imlib/RongIMClient$120;->val$message:Lio/rong/imlib/model/Message;

    invoke-virtual {v0}, Lio/rong/imlib/model/Message;->getSenderUserId()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lio/rong/imlib/model/Message;->setSenderUserId(Ljava/lang/String;)V

    .line 6883
    :try_start_0
    iget-object v0, p0, Lio/rong/imlib/RongIMClient$120;->this$0:Lio/rong/imlib/RongIMClient;

    invoke-static {v0}, Lio/rong/imlib/RongIMClient;->access$700(Lio/rong/imlib/RongIMClient;)Lio/rong/imlib/IHandler;

    move-result-object v0

    invoke-interface {v0, p1}, Lio/rong/imlib/IHandler;->insertMessage(Lio/rong/imlib/model/Message;)Lio/rong/imlib/model/Message;

    move-result-object p1
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    .line 6888
    invoke-static {}, Lio/rong/imlib/RongIMClient;->access$900()Lio/rong/imlib/RongIMClient$OnReceiveMessageListener;

    move-result-object v0

    if-eqz v0, :cond_2

    .line 6889
    invoke-static {}, Lio/rong/imlib/RongIMClient;->access$900()Lio/rong/imlib/RongIMClient$OnReceiveMessageListener;

    move-result-object v0

    iget v1, p0, Lio/rong/imlib/RongIMClient$120;->val$left:I

    iget v2, p0, Lio/rong/imlib/RongIMClient$120;->val$cmdLeft:I

    sub-int/2addr v1, v2

    invoke-interface {v0, p1, v1}, Lio/rong/imlib/RongIMClient$OnReceiveMessageListener;->onReceived(Lio/rong/imlib/model/Message;I)Z

    goto :goto_0

    :catch_0
    move-exception p1

    .line 6885
    invoke-virtual {p1}, Landroid/os/RemoteException;->printStackTrace()V

    return-void

    .line 6892
    :cond_0
    new-instance v0, Lio/rong/message/RecallNotificationMessage;

    iget-object v1, p0, Lio/rong/imlib/RongIMClient$120;->val$message:Lio/rong/imlib/model/Message;

    invoke-virtual {v1}, Lio/rong/imlib/model/Message;->getSenderUserId()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1}, Lio/rong/imlib/model/Message;->getSentTime()J

    move-result-wide v2

    invoke-virtual {p1}, Lio/rong/imlib/model/Message;->getObjectName()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v0, v1, v2, v3, v4}, Lio/rong/message/RecallNotificationMessage;-><init>(Ljava/lang/String;JLjava/lang/String;)V

    .line 6893
    invoke-virtual {p1}, Lio/rong/imlib/model/Message;->getReceivedStatus()Lio/rong/imlib/model/Message$ReceivedStatus;

    move-result-object v1

    invoke-virtual {v1}, Lio/rong/imlib/model/Message$ReceivedStatus;->setRead()V

    .line 6894
    iget-object v1, p0, Lio/rong/imlib/RongIMClient$120;->this$0:Lio/rong/imlib/RongIMClient;

    invoke-virtual {p1}, Lio/rong/imlib/model/Message;->getMessageId()I

    move-result v2

    invoke-virtual {p1}, Lio/rong/imlib/model/Message;->getReceivedStatus()Lio/rong/imlib/model/Message$ReceivedStatus;

    move-result-object v3

    const/4 v4, 0x0

    invoke-virtual {v1, v2, v3, v4}, Lio/rong/imlib/RongIMClient;->setMessageReceivedStatus(ILio/rong/imlib/model/Message$ReceivedStatus;Lio/rong/imlib/RongIMClient$ResultCallback;)V

    .line 6895
    invoke-virtual {v0}, Lio/rong/message/RecallNotificationMessage;->encode()[B

    move-result-object v1

    .line 6897
    :try_start_1
    const-class v2, Lio/rong/message/RecallNotificationMessage;

    const-class v3, Lio/rong/imlib/MessageTag;

    invoke-virtual {v2, v3}, Ljava/lang/Class;->getAnnotation(Ljava/lang/Class;)Ljava/lang/annotation/Annotation;

    move-result-object v2

    check-cast v2, Lio/rong/imlib/MessageTag;

    .line 6898
    iget-object v3, p0, Lio/rong/imlib/RongIMClient$120;->this$0:Lio/rong/imlib/RongIMClient;

    invoke-static {v3}, Lio/rong/imlib/RongIMClient;->access$700(Lio/rong/imlib/RongIMClient;)Lio/rong/imlib/IHandler;

    move-result-object v3

    invoke-virtual {p1}, Lio/rong/imlib/model/Message;->getMessageId()I

    move-result v4

    invoke-interface {v2}, Lio/rong/imlib/MessageTag;->value()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v3, v4, v1, v2}, Lio/rong/imlib/IHandler;->setMessageContent(I[BLjava/lang/String;)Z
    :try_end_1
    .catch Landroid/os/RemoteException; {:try_start_1 .. :try_end_1} :catch_1

    .line 6903
    invoke-static {}, Lio/rong/imlib/RongIMClient;->access$3600()Lio/rong/imlib/RongIMClient$RecallMessageListener;

    move-result-object v1

    if-eqz v1, :cond_1

    .line 6904
    invoke-static {}, Lio/rong/imlib/RongIMClient;->access$3600()Lio/rong/imlib/RongIMClient$RecallMessageListener;

    move-result-object v1

    invoke-virtual {p1}, Lio/rong/imlib/model/Message;->getMessageId()I

    move-result v2

    invoke-interface {v1, v2, v0}, Lio/rong/imlib/RongIMClient$RecallMessageListener;->onMessageRecalled(ILio/rong/message/RecallNotificationMessage;)V

    .line 6906
    :cond_1
    invoke-static {}, Lio/rong/imlib/RongIMClient;->access$3700()Lio/rong/imlib/RongIMClient$OnRecallMessageListener;

    move-result-object v1

    if-eqz v1, :cond_2

    .line 6907
    invoke-virtual {p1, v0}, Lio/rong/imlib/model/Message;->setContent(Lio/rong/imlib/model/MessageContent;)V

    .line 6908
    invoke-static {}, Lio/rong/imlib/RongIMClient;->access$3700()Lio/rong/imlib/RongIMClient$OnRecallMessageListener;

    move-result-object v1

    invoke-interface {v1, p1, v0}, Lio/rong/imlib/RongIMClient$OnRecallMessageListener;->onMessageRecalled(Lio/rong/imlib/model/Message;Lio/rong/message/RecallNotificationMessage;)Z

    :cond_2
    :goto_0
    return-void

    :catch_1
    move-exception p1

    .line 6900
    invoke-virtual {p1}, Landroid/os/RemoteException;->printStackTrace()V

    return-void
.end method

.method public bridge synthetic onSuccess(Ljava/lang/Object;)V
    .locals 0

    .line 6872
    check-cast p1, Lio/rong/imlib/model/Message;

    invoke-virtual {p0, p1}, Lio/rong/imlib/RongIMClient$120;->onSuccess(Lio/rong/imlib/model/Message;)V

    return-void
.end method
