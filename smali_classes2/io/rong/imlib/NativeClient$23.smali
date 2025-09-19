.class Lio/rong/imlib/NativeClient$23;
.super Ljava/lang/Object;
.source "NativeClient.java"

# interfaces
.implements Lio/rong/imlib/NativeObject$PublishAckListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/rong/imlib/NativeClient;->sendMessage(Lio/rong/imlib/model/Message;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Lio/rong/imlib/NativeClient$ISendMessageCallback;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lio/rong/imlib/NativeClient;

.field final synthetic val$callback:Lio/rong/imlib/NativeClient$ISendMessageCallback;

.field final synthetic val$message:Lio/rong/imlib/model/Message;

.field final synthetic val$msgTag:Lio/rong/imlib/MessageTag;


# direct methods
.method constructor <init>(Lio/rong/imlib/NativeClient;Lio/rong/imlib/model/Message;Lio/rong/imlib/NativeClient$ISendMessageCallback;Lio/rong/imlib/MessageTag;)V
    .locals 0

    .line 1750
    iput-object p1, p0, Lio/rong/imlib/NativeClient$23;->this$0:Lio/rong/imlib/NativeClient;

    iput-object p2, p0, Lio/rong/imlib/NativeClient$23;->val$message:Lio/rong/imlib/model/Message;

    iput-object p3, p0, Lio/rong/imlib/NativeClient$23;->val$callback:Lio/rong/imlib/NativeClient$ISendMessageCallback;

    iput-object p4, p0, Lio/rong/imlib/NativeClient$23;->val$msgTag:Lio/rong/imlib/MessageTag;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public operationComplete(ILjava/lang/String;J)V
    .locals 2

    .line 1753
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "sendMessage code = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", id = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lio/rong/imlib/NativeClient$23;->val$message:Lio/rong/imlib/model/Message;

    invoke-virtual {v1}, Lio/rong/imlib/model/Message;->getMessageId()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", uid = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lio/rong/imlib/NativeClient$23;->val$message:Lio/rong/imlib/model/Message;

    invoke-virtual {v1}, Lio/rong/imlib/model/Message;->getObjectName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "NativeClient"

    invoke-static {v1, v0}, Lio/rong/common/RLog;->d(Ljava/lang/String;Ljava/lang/String;)I

    if-eqz p1, :cond_2

    .line 1754
    sget-object v0, Lio/rong/imlib/RongIMClient$ErrorCode;->RC_MSG_REPLACED_SENSITIVE_WORD:Lio/rong/imlib/RongIMClient$ErrorCode;

    invoke-virtual {v0}, Lio/rong/imlib/RongIMClient$ErrorCode;->getValue()I

    move-result v0

    if-ne p1, v0, :cond_0

    goto :goto_0

    :cond_0
    const/16 p2, 0x80

    const/4 p3, 0x4

    new-array p3, p3, [Ljava/lang/Object;

    const/4 p4, 0x0

    .line 1761
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    aput-object v0, p3, p4

    const/4 p4, 0x1

    iget-object v0, p0, Lio/rong/imlib/NativeClient$23;->val$message:Lio/rong/imlib/model/Message;

    invoke-virtual {v0}, Lio/rong/imlib/model/Message;->getConversationType()Lio/rong/imlib/model/Conversation$ConversationType;

    move-result-object v0

    invoke-virtual {v0}, Lio/rong/imlib/model/Conversation$ConversationType;->getValue()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    aput-object v0, p3, p4

    iget-object p4, p0, Lio/rong/imlib/NativeClient$23;->val$message:Lio/rong/imlib/model/Message;

    invoke-virtual {p4}, Lio/rong/imlib/model/Message;->getTargetId()Ljava/lang/String;

    move-result-object p4

    const/4 v0, 0x2

    aput-object p4, p3, v0

    const/4 p4, 0x3

    iget-object v1, p0, Lio/rong/imlib/NativeClient$23;->val$msgTag:Lio/rong/imlib/MessageTag;

    invoke-interface {v1}, Lio/rong/imlib/MessageTag;->value()Ljava/lang/String;

    move-result-object v1

    aput-object v1, p3, p4

    const-string p4, "P-send_msg-S"

    const-string v1, "code|type|id|tag"

    invoke-static {v0, p2, p4, v1, p3}, Lio/rong/common/fwlog/FwLog;->write(IILjava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 1762
    sget-object p2, Lio/rong/imlib/RongIMClient$ErrorCode;->RC_MSG_BLOCKED_SENSITIVE_WORD:Lio/rong/imlib/RongIMClient$ErrorCode;

    invoke-virtual {p2}, Lio/rong/imlib/RongIMClient$ErrorCode;->getValue()I

    move-result p2

    if-ne p1, p2, :cond_1

    .line 1763
    iget-object p2, p0, Lio/rong/imlib/NativeClient$23;->this$0:Lio/rong/imlib/NativeClient;

    invoke-static {p2}, Lio/rong/imlib/NativeClient;->access$500(Lio/rong/imlib/NativeClient;)Lio/rong/imlib/NativeObject;

    move-result-object p2

    iget-object p3, p0, Lio/rong/imlib/NativeClient$23;->val$message:Lio/rong/imlib/model/Message;

    invoke-virtual {p3}, Lio/rong/imlib/model/Message;->getMessageId()I

    move-result p3

    sget-object p4, Lio/rong/imlib/model/Message$SentStatus;->FAILED:Lio/rong/imlib/model/Message$SentStatus;

    invoke-virtual {p4}, Lio/rong/imlib/model/Message$SentStatus;->getValue()I

    move-result p4

    invoke-virtual {p2, p3, p4}, Lio/rong/imlib/NativeObject;->SetSendStatus(II)Z

    .line 1765
    :cond_1
    iget-object p2, p0, Lio/rong/imlib/NativeClient$23;->val$message:Lio/rong/imlib/model/Message;

    sget-object p3, Lio/rong/imlib/model/Message$SentStatus;->FAILED:Lio/rong/imlib/model/Message$SentStatus;

    invoke-virtual {p2, p3}, Lio/rong/imlib/model/Message;->setSentStatus(Lio/rong/imlib/model/Message$SentStatus;)V

    .line 1766
    iget-object p2, p0, Lio/rong/imlib/NativeClient$23;->val$callback:Lio/rong/imlib/NativeClient$ISendMessageCallback;

    if-eqz p2, :cond_3

    .line 1767
    iget-object p3, p0, Lio/rong/imlib/NativeClient$23;->val$message:Lio/rong/imlib/model/Message;

    invoke-interface {p2, p3, p1}, Lio/rong/imlib/NativeClient$ISendMessageCallback;->onError(Ljava/lang/Object;I)V

    goto :goto_1

    .line 1755
    :cond_2
    :goto_0
    iget-object p1, p0, Lio/rong/imlib/NativeClient$23;->val$message:Lio/rong/imlib/model/Message;

    sget-object v0, Lio/rong/imlib/model/Message$SentStatus;->SENT:Lio/rong/imlib/model/Message$SentStatus;

    invoke-virtual {p1, v0}, Lio/rong/imlib/model/Message;->setSentStatus(Lio/rong/imlib/model/Message$SentStatus;)V

    .line 1756
    iget-object p1, p0, Lio/rong/imlib/NativeClient$23;->val$message:Lio/rong/imlib/model/Message;

    invoke-virtual {p1, p3, p4}, Lio/rong/imlib/model/Message;->setSentTime(J)V

    .line 1757
    iget-object p1, p0, Lio/rong/imlib/NativeClient$23;->val$message:Lio/rong/imlib/model/Message;

    invoke-virtual {p1, p2}, Lio/rong/imlib/model/Message;->setUId(Ljava/lang/String;)V

    .line 1758
    iget-object p1, p0, Lio/rong/imlib/NativeClient$23;->val$callback:Lio/rong/imlib/NativeClient$ISendMessageCallback;

    if-eqz p1, :cond_3

    .line 1759
    iget-object p2, p0, Lio/rong/imlib/NativeClient$23;->val$message:Lio/rong/imlib/model/Message;

    invoke-interface {p1, p2}, Lio/rong/imlib/NativeClient$ISendMessageCallback;->onSuccess(Ljava/lang/Object;)V

    :cond_3
    :goto_1
    return-void
.end method
