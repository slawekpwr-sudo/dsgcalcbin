.class Lio/rong/imlib/NativeClient$26;
.super Ljava/lang/Object;
.source "NativeClient.java"

# interfaces
.implements Lio/rong/imlib/NativeClient$IResultProgressCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/rong/imlib/NativeClient;->sendMediaMessage(Lio/rong/imlib/model/Message;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lio/rong/imlib/NativeClient$ISendMediaMessageCallback;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lio/rong/imlib/NativeClient$IResultProgressCallback<",
        "Ljava/lang/String;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lio/rong/imlib/NativeClient;

.field final synthetic val$handler:Lio/rong/message/MessageHandler;

.field final synthetic val$isMentioned:Z

.field final synthetic val$mediaMessageCallback:Lio/rong/imlib/NativeClient$ISendMediaMessageCallback;

.field final synthetic val$mediaMessageContent:Lio/rong/message/MediaMessageContent;

.field final synthetic val$message:Lio/rong/imlib/model/Message;

.field final synthetic val$msgTag:Lio/rong/imlib/MessageTag;

.field final synthetic val$pushContent:Ljava/lang/String;

.field final synthetic val$pushData:Ljava/lang/String;

.field final synthetic val$receiverIds:[Ljava/lang/String;


# direct methods
.method constructor <init>(Lio/rong/imlib/NativeClient;Lio/rong/message/MediaMessageContent;Lio/rong/message/MessageHandler;Lio/rong/imlib/model/Message;Lio/rong/imlib/MessageTag;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Lio/rong/imlib/NativeClient$ISendMediaMessageCallback;Z)V
    .locals 0

    .line 1981
    iput-object p1, p0, Lio/rong/imlib/NativeClient$26;->this$0:Lio/rong/imlib/NativeClient;

    iput-object p2, p0, Lio/rong/imlib/NativeClient$26;->val$mediaMessageContent:Lio/rong/message/MediaMessageContent;

    iput-object p3, p0, Lio/rong/imlib/NativeClient$26;->val$handler:Lio/rong/message/MessageHandler;

    iput-object p4, p0, Lio/rong/imlib/NativeClient$26;->val$message:Lio/rong/imlib/model/Message;

    iput-object p5, p0, Lio/rong/imlib/NativeClient$26;->val$msgTag:Lio/rong/imlib/MessageTag;

    iput-object p6, p0, Lio/rong/imlib/NativeClient$26;->val$pushContent:Ljava/lang/String;

    iput-object p7, p0, Lio/rong/imlib/NativeClient$26;->val$pushData:Ljava/lang/String;

    iput-object p8, p0, Lio/rong/imlib/NativeClient$26;->val$receiverIds:[Ljava/lang/String;

    iput-object p9, p0, Lio/rong/imlib/NativeClient$26;->val$mediaMessageCallback:Lio/rong/imlib/NativeClient$ISendMediaMessageCallback;

    iput-boolean p10, p0, Lio/rong/imlib/NativeClient$26;->val$isMentioned:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCanceled(I)V
    .locals 2

    .line 2033
    iget-object p1, p0, Lio/rong/imlib/NativeClient$26;->val$message:Lio/rong/imlib/model/Message;

    sget-object v0, Lio/rong/imlib/model/Message$SentStatus;->CANCELED:Lio/rong/imlib/model/Message$SentStatus;

    invoke-virtual {p1, v0}, Lio/rong/imlib/model/Message;->setSentStatus(Lio/rong/imlib/model/Message$SentStatus;)V

    .line 2034
    iget-object p1, p0, Lio/rong/imlib/NativeClient$26;->val$mediaMessageCallback:Lio/rong/imlib/NativeClient$ISendMediaMessageCallback;

    iget-object v0, p0, Lio/rong/imlib/NativeClient$26;->val$message:Lio/rong/imlib/model/Message;

    invoke-interface {p1, v0}, Lio/rong/imlib/NativeClient$ISendMediaMessageCallback;->onCanceled(Ljava/lang/Object;)V

    .line 2035
    iget-object p1, p0, Lio/rong/imlib/NativeClient$26;->this$0:Lio/rong/imlib/NativeClient;

    invoke-static {p1}, Lio/rong/imlib/NativeClient;->access$500(Lio/rong/imlib/NativeClient;)Lio/rong/imlib/NativeObject;

    move-result-object p1

    iget-object v0, p0, Lio/rong/imlib/NativeClient$26;->val$message:Lio/rong/imlib/model/Message;

    invoke-virtual {v0}, Lio/rong/imlib/model/Message;->getMessageId()I

    move-result v0

    sget-object v1, Lio/rong/imlib/model/Message$SentStatus;->CANCELED:Lio/rong/imlib/model/Message$SentStatus;

    invoke-virtual {v1}, Lio/rong/imlib/model/Message$SentStatus;->getValue()I

    move-result v1

    invoke-virtual {p1, v0, v1}, Lio/rong/imlib/NativeObject;->SetSendStatus(II)Z

    return-void
.end method

.method public onError(I)V
    .locals 2

    .line 2026
    iget-object v0, p0, Lio/rong/imlib/NativeClient$26;->val$message:Lio/rong/imlib/model/Message;

    sget-object v1, Lio/rong/imlib/model/Message$SentStatus;->FAILED:Lio/rong/imlib/model/Message$SentStatus;

    invoke-virtual {v0, v1}, Lio/rong/imlib/model/Message;->setSentStatus(Lio/rong/imlib/model/Message$SentStatus;)V

    .line 2027
    iget-object v0, p0, Lio/rong/imlib/NativeClient$26;->val$mediaMessageCallback:Lio/rong/imlib/NativeClient$ISendMediaMessageCallback;

    iget-object v1, p0, Lio/rong/imlib/NativeClient$26;->val$message:Lio/rong/imlib/model/Message;

    invoke-interface {v0, v1, p1}, Lio/rong/imlib/NativeClient$ISendMediaMessageCallback;->onError(Ljava/lang/Object;I)V

    .line 2028
    iget-object p1, p0, Lio/rong/imlib/NativeClient$26;->this$0:Lio/rong/imlib/NativeClient;

    invoke-static {p1}, Lio/rong/imlib/NativeClient;->access$500(Lio/rong/imlib/NativeClient;)Lio/rong/imlib/NativeObject;

    move-result-object p1

    iget-object v0, p0, Lio/rong/imlib/NativeClient$26;->val$message:Lio/rong/imlib/model/Message;

    invoke-virtual {v0}, Lio/rong/imlib/model/Message;->getMessageId()I

    move-result v0

    sget-object v1, Lio/rong/imlib/model/Message$SentStatus;->FAILED:Lio/rong/imlib/model/Message$SentStatus;

    invoke-virtual {v1}, Lio/rong/imlib/model/Message$SentStatus;->getValue()I

    move-result v1

    invoke-virtual {p1, v0, v1}, Lio/rong/imlib/NativeObject;->SetSendStatus(II)Z

    return-void
.end method

.method public onProgress(I)V
    .locals 2

    .line 2020
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "upload onProgress "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "NativeClient"

    invoke-static {v1, v0}, Lio/rong/common/RLog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 2021
    iget-object v0, p0, Lio/rong/imlib/NativeClient$26;->val$mediaMessageCallback:Lio/rong/imlib/NativeClient$ISendMediaMessageCallback;

    iget-object v1, p0, Lio/rong/imlib/NativeClient$26;->val$message:Lio/rong/imlib/model/Message;

    invoke-interface {v0, v1, p1}, Lio/rong/imlib/NativeClient$ISendMediaMessageCallback;->onProgress(Ljava/lang/Object;I)V

    return-void
.end method

.method public bridge synthetic onSuccess(Ljava/lang/Object;)V
    .locals 0

    .line 1981
    check-cast p1, Ljava/lang/String;

    invoke-virtual {p0, p1}, Lio/rong/imlib/NativeClient$26;->onSuccess(Ljava/lang/String;)V

    return-void
.end method

.method public onSuccess(Ljava/lang/String;)V
    .locals 14

    .line 1984
    iget-object v0, p0, Lio/rong/imlib/NativeClient$26;->val$mediaMessageContent:Lio/rong/message/MediaMessageContent;

    invoke-virtual {v0}, Lio/rong/message/MediaMessageContent;->getLocalPath()Landroid/net/Uri;

    move-result-object v0

    .line 1985
    iget-object v1, p0, Lio/rong/imlib/NativeClient$26;->val$mediaMessageContent:Lio/rong/message/MediaMessageContent;

    invoke-static {p1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p1

    invoke-virtual {v1, p1}, Lio/rong/message/MediaMessageContent;->setMediaUrl(Landroid/net/Uri;)V

    .line 1986
    iget-object p1, p0, Lio/rong/imlib/NativeClient$26;->val$handler:Lio/rong/message/MessageHandler;

    iget-object v1, p0, Lio/rong/imlib/NativeClient$26;->val$message:Lio/rong/imlib/model/Message;

    invoke-virtual {p1, v1}, Lio/rong/message/MessageHandler;->encodeMessage(Lio/rong/imlib/model/Message;)V

    .line 1987
    iget-object p1, p0, Lio/rong/imlib/NativeClient$26;->val$mediaMessageContent:Lio/rong/message/MediaMessageContent;

    const/4 v1, 0x0

    invoke-virtual {p1, v1}, Lio/rong/message/MediaMessageContent;->setLocalPath(Landroid/net/Uri;)V

    .line 1988
    iget-object p1, p0, Lio/rong/imlib/NativeClient$26;->val$mediaMessageContent:Lio/rong/message/MediaMessageContent;

    invoke-virtual {p1}, Lio/rong/message/MediaMessageContent;->encode()[B

    move-result-object v7

    .line 1989
    iget-object p1, p0, Lio/rong/imlib/NativeClient$26;->val$mediaMessageContent:Lio/rong/message/MediaMessageContent;

    invoke-virtual {p1, v0}, Lio/rong/message/MediaMessageContent;->setLocalPath(Landroid/net/Uri;)V

    .line 1991
    iget-object p1, p0, Lio/rong/imlib/NativeClient$26;->this$0:Lio/rong/imlib/NativeClient;

    invoke-static {p1}, Lio/rong/imlib/NativeClient;->access$500(Lio/rong/imlib/NativeClient;)Lio/rong/imlib/NativeObject;

    move-result-object v2

    iget-object p1, p0, Lio/rong/imlib/NativeClient$26;->val$message:Lio/rong/imlib/model/Message;

    invoke-virtual {p1}, Lio/rong/imlib/model/Message;->getTargetId()Ljava/lang/String;

    move-result-object v3

    iget-object p1, p0, Lio/rong/imlib/NativeClient$26;->val$message:Lio/rong/imlib/model/Message;

    .line 1992
    invoke-virtual {p1}, Lio/rong/imlib/model/Message;->getConversationType()Lio/rong/imlib/model/Conversation$ConversationType;

    move-result-object p1

    invoke-virtual {p1}, Lio/rong/imlib/model/Conversation$ConversationType;->getValue()I

    move-result v4

    iget-object p1, p0, Lio/rong/imlib/NativeClient$26;->val$msgTag:Lio/rong/imlib/MessageTag;

    .line 1993
    invoke-interface {p1}, Lio/rong/imlib/MessageTag;->value()Ljava/lang/String;

    move-result-object v6

    iget-object p1, p0, Lio/rong/imlib/NativeClient$26;->val$pushContent:Ljava/lang/String;

    .line 1994
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_0

    move-object v8, v1

    goto :goto_0

    :cond_0
    iget-object p1, p0, Lio/rong/imlib/NativeClient$26;->val$pushContent:Ljava/lang/String;

    invoke-virtual {p1}, Ljava/lang/String;->getBytes()[B

    move-result-object p1

    move-object v8, p1

    :goto_0
    iget-object p1, p0, Lio/rong/imlib/NativeClient$26;->val$pushData:Ljava/lang/String;

    .line 1995
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_1

    goto :goto_1

    :cond_1
    iget-object p1, p0, Lio/rong/imlib/NativeClient$26;->val$pushData:Ljava/lang/String;

    invoke-virtual {p1}, Ljava/lang/String;->getBytes()[B

    move-result-object v1

    :goto_1
    move-object v9, v1

    iget-object p1, p0, Lio/rong/imlib/NativeClient$26;->val$message:Lio/rong/imlib/model/Message;

    .line 1996
    invoke-virtual {p1}, Lio/rong/imlib/model/Message;->getMessageId()I

    move-result v10

    iget-object v11, p0, Lio/rong/imlib/NativeClient$26;->val$receiverIds:[Ljava/lang/String;

    new-instance v12, Lio/rong/imlib/NativeClient$26$1;

    invoke-direct {v12, p0}, Lio/rong/imlib/NativeClient$26$1;-><init>(Lio/rong/imlib/NativeClient$26;)V

    iget-boolean v13, p0, Lio/rong/imlib/NativeClient$26;->val$isMentioned:Z

    const/4 v5, 0x3

    .line 1991
    invoke-virtual/range {v2 .. v13}, Lio/rong/imlib/NativeObject;->SendMessage(Ljava/lang/String;IILjava/lang/String;[B[B[BI[Ljava/lang/String;Lio/rong/imlib/NativeObject$PublishAckListener;Z)V

    .line 2013
    iget-object p1, p0, Lio/rong/imlib/NativeClient$26;->val$handler:Lio/rong/message/MessageHandler;

    iget-object v0, p0, Lio/rong/imlib/NativeClient$26;->val$message:Lio/rong/imlib/model/Message;

    invoke-virtual {p1, v0}, Lio/rong/message/MessageHandler;->encodeMessage(Lio/rong/imlib/model/Message;)V

    .line 2014
    iget-object p1, p0, Lio/rong/imlib/NativeClient$26;->val$mediaMessageContent:Lio/rong/message/MediaMessageContent;

    invoke-virtual {p1}, Lio/rong/message/MediaMessageContent;->encode()[B

    move-result-object p1

    .line 2015
    iget-object v0, p0, Lio/rong/imlib/NativeClient$26;->this$0:Lio/rong/imlib/NativeClient;

    invoke-static {v0}, Lio/rong/imlib/NativeClient;->access$500(Lio/rong/imlib/NativeClient;)Lio/rong/imlib/NativeObject;

    move-result-object v0

    iget-object v1, p0, Lio/rong/imlib/NativeClient$26;->val$message:Lio/rong/imlib/model/Message;

    invoke-virtual {v1}, Lio/rong/imlib/model/Message;->getMessageId()I

    move-result v1

    const-string v2, ""

    invoke-virtual {v0, v1, p1, v2}, Lio/rong/imlib/NativeObject;->SetMessageContent(I[BLjava/lang/String;)Z

    return-void
.end method
