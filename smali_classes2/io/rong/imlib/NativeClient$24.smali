.class Lio/rong/imlib/NativeClient$24;
.super Ljava/lang/Object;
.source "NativeClient.java"

# interfaces
.implements Lio/rong/message/IHandleMessageListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/rong/imlib/NativeClient;->sendLocationMessage(Lio/rong/imlib/model/Message;Ljava/lang/String;Ljava/lang/String;Lio/rong/imlib/NativeClient$ISendMessageCallback;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lio/rong/imlib/NativeClient;

.field final synthetic val$callback:Lio/rong/imlib/NativeClient$ISendMessageCallback;

.field final synthetic val$msgTag:Lio/rong/imlib/MessageTag;

.field final synthetic val$pushContent:Ljava/lang/String;

.field final synthetic val$pushData:Ljava/lang/String;


# direct methods
.method constructor <init>(Lio/rong/imlib/NativeClient;Lio/rong/imlib/MessageTag;Ljava/lang/String;Ljava/lang/String;Lio/rong/imlib/NativeClient$ISendMessageCallback;)V
    .locals 0

    .line 1823
    iput-object p1, p0, Lio/rong/imlib/NativeClient$24;->this$0:Lio/rong/imlib/NativeClient;

    iput-object p2, p0, Lio/rong/imlib/NativeClient$24;->val$msgTag:Lio/rong/imlib/MessageTag;

    iput-object p3, p0, Lio/rong/imlib/NativeClient$24;->val$pushContent:Ljava/lang/String;

    iput-object p4, p0, Lio/rong/imlib/NativeClient$24;->val$pushData:Ljava/lang/String;

    iput-object p5, p0, Lio/rong/imlib/NativeClient$24;->val$callback:Lio/rong/imlib/NativeClient$ISendMessageCallback;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onHandleResult(Lio/rong/imlib/model/Message;I)V
    .locals 12

    .line 1826
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "onHandleResult "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lio/rong/imlib/model/Message;->getContent()Lio/rong/imlib/model/MessageContent;

    move-result-object v1

    check-cast v1, Lio/rong/message/LocationMessage;

    invoke-virtual {v1}, Lio/rong/message/LocationMessage;->getImgUri()Landroid/net/Uri;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "NativeClient"

    invoke-static {v1, v0}, Lio/rong/common/RLog;->d(Ljava/lang/String;Ljava/lang/String;)I

    if-nez p2, :cond_2

    .line 1828
    iget-object p2, p0, Lio/rong/imlib/NativeClient$24;->this$0:Lio/rong/imlib/NativeClient;

    invoke-static {p2, p1}, Lio/rong/imlib/NativeClient;->access$900(Lio/rong/imlib/NativeClient;Lio/rong/imlib/model/Message;)Z

    move-result v11

    .line 1829
    invoke-virtual {p1}, Lio/rong/imlib/model/Message;->getContent()Lio/rong/imlib/model/MessageContent;

    move-result-object p2

    invoke-virtual {p2}, Lio/rong/imlib/model/MessageContent;->encode()[B

    move-result-object v5

    .line 1830
    iget-object p2, p0, Lio/rong/imlib/NativeClient$24;->this$0:Lio/rong/imlib/NativeClient;

    invoke-static {p2}, Lio/rong/imlib/NativeClient;->access$500(Lio/rong/imlib/NativeClient;)Lio/rong/imlib/NativeObject;

    move-result-object p2

    invoke-virtual {p1}, Lio/rong/imlib/model/Message;->getMessageId()I

    move-result v0

    const-string v1, ""

    invoke-virtual {p2, v0, v5, v1}, Lio/rong/imlib/NativeObject;->SetMessageContent(I[BLjava/lang/String;)Z

    .line 1831
    iget-object p2, p0, Lio/rong/imlib/NativeClient$24;->this$0:Lio/rong/imlib/NativeClient;

    invoke-static {p2}, Lio/rong/imlib/NativeClient;->access$500(Lio/rong/imlib/NativeClient;)Lio/rong/imlib/NativeObject;

    move-result-object v0

    invoke-virtual {p1}, Lio/rong/imlib/model/Message;->getTargetId()Ljava/lang/String;

    move-result-object v1

    .line 1832
    invoke-virtual {p1}, Lio/rong/imlib/model/Message;->getConversationType()Lio/rong/imlib/model/Conversation$ConversationType;

    move-result-object p2

    invoke-virtual {p2}, Lio/rong/imlib/model/Conversation$ConversationType;->getValue()I

    move-result v2

    const/4 v3, 0x3

    iget-object p2, p0, Lio/rong/imlib/NativeClient$24;->val$msgTag:Lio/rong/imlib/MessageTag;

    .line 1834
    invoke-interface {p2}, Lio/rong/imlib/MessageTag;->value()Ljava/lang/String;

    move-result-object v4

    iget-object p2, p0, Lio/rong/imlib/NativeClient$24;->val$pushContent:Ljava/lang/String;

    .line 1836
    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p2

    const/4 v6, 0x0

    if-eqz p2, :cond_0

    move-object p2, v6

    goto :goto_0

    :cond_0
    iget-object p2, p0, Lio/rong/imlib/NativeClient$24;->val$pushContent:Ljava/lang/String;

    invoke-virtual {p2}, Ljava/lang/String;->getBytes()[B

    move-result-object p2

    :goto_0
    iget-object v7, p0, Lio/rong/imlib/NativeClient$24;->val$pushData:Ljava/lang/String;

    .line 1837
    invoke-static {v7}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v7

    if-eqz v7, :cond_1

    goto :goto_1

    :cond_1
    iget-object v6, p0, Lio/rong/imlib/NativeClient$24;->val$pushData:Ljava/lang/String;

    invoke-virtual {v6}, Ljava/lang/String;->getBytes()[B

    move-result-object v6

    :goto_1
    move-object v7, v6

    .line 1838
    invoke-virtual {p1}, Lio/rong/imlib/model/Message;->getMessageId()I

    move-result v8

    const/4 v9, 0x0

    new-instance v10, Lio/rong/imlib/NativeClient$24$1;

    invoke-direct {v10, p0, p1}, Lio/rong/imlib/NativeClient$24$1;-><init>(Lio/rong/imlib/NativeClient$24;Lio/rong/imlib/model/Message;)V

    move-object v6, p2

    .line 1831
    invoke-virtual/range {v0 .. v11}, Lio/rong/imlib/NativeObject;->SendMessage(Ljava/lang/String;IILjava/lang/String;[B[B[BI[Ljava/lang/String;Lio/rong/imlib/NativeObject$PublishAckListener;Z)V

    goto :goto_2

    .line 1859
    :cond_2
    sget-object p2, Lio/rong/imlib/model/Message$SentStatus;->FAILED:Lio/rong/imlib/model/Message$SentStatus;

    invoke-virtual {p1, p2}, Lio/rong/imlib/model/Message;->setSentStatus(Lio/rong/imlib/model/Message$SentStatus;)V

    .line 1860
    iget-object p2, p0, Lio/rong/imlib/NativeClient$24;->this$0:Lio/rong/imlib/NativeClient;

    invoke-static {p2}, Lio/rong/imlib/NativeClient;->access$500(Lio/rong/imlib/NativeClient;)Lio/rong/imlib/NativeObject;

    move-result-object p2

    invoke-virtual {p1}, Lio/rong/imlib/model/Message;->getMessageId()I

    move-result v0

    sget-object v1, Lio/rong/imlib/model/Message$SentStatus;->FAILED:Lio/rong/imlib/model/Message$SentStatus;

    invoke-virtual {v1}, Lio/rong/imlib/model/Message$SentStatus;->getValue()I

    move-result v1

    invoke-virtual {p2, v0, v1}, Lio/rong/imlib/NativeObject;->SetSendStatus(II)Z

    .line 1861
    iget-object p2, p0, Lio/rong/imlib/NativeClient$24;->val$callback:Lio/rong/imlib/NativeClient$ISendMessageCallback;

    if-eqz p2, :cond_3

    const/16 v0, 0x753e

    .line 1862
    invoke-interface {p2, p1, v0}, Lio/rong/imlib/NativeClient$ISendMessageCallback;->onError(Ljava/lang/Object;I)V

    :cond_3
    :goto_2
    return-void
.end method
